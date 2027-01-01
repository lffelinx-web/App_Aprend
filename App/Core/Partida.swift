import Foundation

/// Lo que va pasando mientras se resuelve un ejercicio. Toda la lógica vive aquí
/// para poder probarla sin pantalla.
struct Partida {
    enum Estado: Equatable { case jugando, casi, listo }

    let ejercicio: Ejercicio
    /// Lo que se está resolviendo. Al corregir a Estela cambia: primero el error y luego el arreglo.
    private(set) var tipo: Ejercicio.Tipo
    private(set) var estado = Estado.jugando
    /// Hubo al menos un error. En el examen solo cuenta el primer intento.
    private(set) var fallo = false
    /// Pisos que se han movido en el elevador.
    private(set) var piezas = 0
    /// Números colocados, pares resueltos o cuentas escritas.
    private(set) var hechos = 0
    private(set) var escrito = ""
    private(set) var partes = 1
    private(set) var llenas = 0
    private(set) var elegida: Int?
    /// Lo que se contestó a «¿Tiene razón?».
    private(set) var dijoSi: Bool?
    /// La cuenta larga como va, y los renglones que ya se resolvieron.
    private(set) var expresion: Expresion?
    private(set) var renglones: [Expresion] = []
    /// La balanza como va, y los renglones de cada paso.
    private(set) var balanza: Balanza?
    private(set) var pasos: [Balanza] = []
    /// Se quitó algo de un solo lado y la balanza se fue de lado.
    private(set) var volcada = false
    private var ultimaAccion: Balanza.Accion?
    /// Puntos que ya están en su lugar, y el último que se tocó mal.
    private(set) var marcados: [Punto] = []
    private(set) var desviado: Punto?
    /// Mesas juntas, números de la regla o la recta, o lo que hay en la caja.
    private(set) var perillas: [Int] = []
    /// El dibujo sobre el que se pregunta.
    private(set) var lamina: Lamina?
    /// Los trazos hechos con regla y compás, y el último si no era el que se busca.
    private(set) var trazos: [Construccion.Accion] = []
    private(set) var chueco = false
    /// Cuánto se abre cada palito desde la base.
    private(set) var palitos = (izquierdo: 30.0, derecho: 30.0)
    /// Lo que mide el patio, en losetas.
    private(set) var patio = (base: 2, altura: 1)
    /// Cuánto lleva la rueda: 0 es la salida y 1, una vuelta completa.
    private(set) var vuelta = 0.0
    /// Grados que lleva abierto el acordeón.
    private(set) var abierto = 0
    /// Las canicas que hay en la bolsa, las que han salido de cada color y la última.
    private(set) var bolsa = [0, 0, 0]
    private(set) var salidas = [0, 0, 0]
    private(set) var ultima: Int?
    /// Cómo van las torres o las barras, y la torre de la que se va a pasar un cubo.
    private(set) var torres: [Int] = []
    private(set) var tomada: Int?
    private var movio = false

    init(_ ejercicio: Ejercicio) {
        self.ejercicio = ejercicio
        tipo = ejercicio.tipo
        if case let .mira(l, t) = tipo { (lamina, tipo) = (l, t) }
        // Las opciones salen en otro orden cada vez: la respuesta no se adivina por su lugar.
        if case let .elegir(opciones, correcta) = tipo {
            let orden = opciones.indices.shuffled()
            tipo = .elegir(orden.map { opciones[$0] }, correcta: orden.firstIndex(of: correcta)!)
        }
        if case let .angulos(a) = tipo { tipo = .angulos(a.mezclados()) }
        preparar()
    }

    private mutating func preparar() {
        switch tipo {
        case let .jarra(j): partes = j.partes
        case let .barra(b): partes = b.partes
        case let .barras(b): partes = b.partes * b.cuantas
        case let .reducir(r): expresion = r.expresion
        case let .balanza(b): balanza = b
        case .mesas, .caja: perillas = [1]
        case .regla: perillas = [1, 0]
        case .recta: perillas = [0, 0]
        case let .abrir(a): abierto = a.inicio
        case let .sacar(s): bolsa = s.bolsa
        case let .mezclar(m): bolsa = m.inicio
        case let .emparejar(t): torres = t.alturas
        case let .levantar(c): torres = c.valores.map { _ in 0 }
        default: break
        }
    }

    private var correccion: Correccion? {
        switch ejercicio.tipo {
        case let .corregir(c), let .mira(_, .corregir(c)): c
        default: nil
        }
    }

    private var arreglando: Bool {
        if case .corregir = tipo { return false }
        return correccion != nil
    }

    /// Todavía hay que encontrar el error: se responde tocando, sin otro botón.
    var buscandoError: Bool { correccion != nil && !arreglando }

    var instruccion: String { arreglando ? correccion!.instruccionArreglo : ejercicio.instruccion }

    /// Verdadero si hay que tocar «Comprobar». Los demás ejercicios se revisan solos.
    var necesitaComprobar: Bool {
        switch tipo {
        case let .elevador(e): !e.marca
        case .jarra, .barra, .barras, .casita, .escribir, .mesas, .regla, .recta, .caja, .razon, .abrir, .patio, .mezclar, .levantar: true
        case .ordenar, .comparar, .elegir, .corregir, .reducir, .traducir, .balanza, .plano, .angulos, .construir, .cerrar, .rodar, .sacar, .emparejar, .mira: false
        }
    }

    var puedeComprobar: Bool {
        guard estado != .listo else { return false }
        switch tipo {
        case .elevador: return piezas > 0
        case .jarra, .barra, .barras: return llenas > 0
        case .escribir, .casita: return escrito.contains { $0.isNumber }
        case .mesas, .regla, .recta, .caja, .abrir, .patio, .mezclar: return movio
        case .levantar: return !torres.contains(0)
        case .razon: return dijoSi != nil && elegida != nil
        default: return false
        }
    }

    var mensaje: String {
        switch estado {
        case .jugando: guiaDelTrazo ?? (arreglando ? correccion!.guiaArreglo : ejercicio.guia)
        case .casi: pista ?? ejercicio.casi
        case .listo: ejercicio.bien
        }
    }

    /// En los trazos con compás, Gis va diciendo qué sigue.
    private var guiaDelTrazo: String? {
        guard case let .construir(c) = tipo, !c.guias.isEmpty else { return nil }
        return c.guias[min(trazos.count, c.guias.count - 1)]
    }

    /// Cuando el acordeón casi queda, Gis dice hacia dónde moverlo; en el patio, cuenta lo que lleva.
    private var pista: String? {
        if case let .patio(p) = tipo { return p.pista(patio.base, patio.altura) }
        if case let .mezclar(m) = tipo { return m.pista(bolsa) }
        if case let .levantar(c) = tipo, let i = torres.indices.first(where: { torres[$0] != c.valores[$0] }) { return "Casi. La barra de \(c.nombres[i]) llega a \(torres[i])." }
        guard case let .abrir(a) = tipo, a.cerca(abierto) else { return nil }
        return abierto > a.meta ? "Casi. Ciérralo un poquito." : "Casi. Ábrelo un poquito más."
    }

    private mutating func calificar(_ bien: Bool) {
        estado = bien ? .listo : .casi
        if !bien { fallo = true }
    }

    // MARK: Elevador

    func cabeOtra(_ e: Elevador) -> Bool { e.rango.contains(e.piso(piezas + 1)) }

    mutating func mover(_ cuantas: Int) {
        guard case let .elevador(e) = tipo, estado != .listo || e.marca else { return }
        let n = piezas + cuantas
        guard n >= 0, e.rango.contains(e.piso(n)) else { return }
        piezas = n
        estado = .jugando
        guard e.marca else { return }
        if e.piso(n) == e.meta { calificar(true) } else if (e.piso(n) > e.meta) == e.sube { calificar(false) }
    }

    // MARK: Jarra y barra

    /// Tocar una parte llena hasta ahí; tocar la última llena la vacía.
    mutating func tocarParte(_ i: Int) {
        guard estado != .listo, (1...partes).contains(i) else { return }
        switch tipo { case .jarra, .barra, .barras: break; default: return }
        llenas = i == llenas ? i - 1 : i
        estado = .jugando
    }

    mutating func partir(en p: Int) {
        guard case let .jarra(j) = tipo, j.libre, estado != .listo, (1...10).contains(p) else { return }
        partes = p
        llenas = min(llenas, p)
        estado = .jugando
    }

    // MARK: Ordenar, comparar y elegir

    mutating func colocar(_ n: Numero) {
        guard case let .ordenar(numeros) = tipo, hechos < numeros.count else { return }
        guard n == orden[hechos] else { return calificar(false) }
        hechos += 1
        estado = hechos == numeros.count ? .listo : .jugando
    }

    var orden: [Numero] {
        guard case let .ordenar(numeros) = tipo else { return [] }
        return numeros.sorted { $0.valor < $1.valor }
    }

    mutating func signo(_ s: String) {
        guard case let .comparar(pares) = tipo, hechos < pares.count else { return }
        guard s == pares[hechos].signo else { return calificar(false) }
        hechos += 1
        estado = hechos == pares.count ? .listo : .jugando
    }

    mutating func elegir(_ i: Int) {
        switch tipo {
        case let .elegir(_, correcta) where estado != .listo:
            elegida = i
            calificar(i == correcta)
        case let .corregir(c):
            elegida = i
            guard i == c.correcta else { return calificar(false) }
            elegida = nil
            tipo = c.arreglo
            estado = .jugando
            preparar()
        case .razon where estado != .listo:
            elegida = i
            estado = .jugando
        default: break
        }
    }

    // MARK: ¿Tiene razón?

    mutating func opinar(_ si: Bool) {
        guard case .razon = tipo, estado != .listo else { return }
        dijoSi = si
        estado = .jugando
    }

    /// Lo que se contestó, para mostrarlo junto a la respuesta correcta. Es nil si se contesta con el material de las clases.
    var contestado: String? {
        switch tipo {
        case let .elegir(opciones, _): elegida.map { opciones[$0] }
        case let .corregir(c): elegida.map { c.opciones[$0] }
        case let .razon(r): elegida.flatMap { i in dijoSi.map { "\($0 ? "Sí" : "No"). \(r.motivos[i])" } }
        case .escribir: escrito.isEmpty ? nil : escrito + (cuentaActual?.unidad ?? "")
        case .plano: desviado?.texto
        case .recta: Recta(sube: perillas[0], empieza: perillas[1]).texto
        default: nil
        }
    }

    var solucion: String? {
        switch tipo {
        case let .elegir(opciones, correcta): opciones[correcta]
        case let .corregir(c): c.opciones[c.correcta]
        case let .razon(r): "\(r.cierto ? "Sí" : "No"). \(r.motivos[r.correcto])"
        case let .escribir(cuentas): cuentas.last.map { $0.texto + $0.unidad }
        case let .plano(p): p.puntos.last?.texto
        case let .recta(r): r.texto
        default: nil
        }
    }

    // MARK: Cuentas largas

    mutating func operar(_ i: Int) {
        guard case .reducir = tipo, let actual = expresion, !actual.resuelta else { return }
        guard actual.puede(i) else { return calificar(false) }
        renglones.append(actual)
        let nueva = actual.aplicar(i)
        expresion = nueva
        estado = nueva.resuelta ? .listo : .jugando
    }

    // MARK: Balanza

    mutating func pesar(_ a: Balanza.Accion) {
        guard case .balanza = tipo, estado != .listo, let actual = balanza else { return }
        volcada = a == .soloIzquierda
        guard let nueva = actual.hacer(a) else { return calificar(false) }
        // Quitar varias fichas seguidas es un solo paso.
        if a != ultimaAccion { pasos.append(actual) }
        ultimaAccion = a
        balanza = nueva
        estado = nueva.resuelta ? .listo : .jugando
    }

    // MARK: Plano

    mutating func marcar(_ p: Punto) {
        guard case let .plano(plano) = tipo, estado != .listo, !marcados.contains(p) else { return }
        guard plano.puntos.contains(p) else {
            desviado = p
            return calificar(false)
        }
        desviado = nil
        marcados.append(p)
        estado = marcados.count == plano.puntos.count ? .listo : .jugando
    }

    // MARK: Ángulos

    mutating func abrir(a grados: Int) {
        guard case .abrir = tipo, estado != .listo else { return }
        let nuevo = min(max(grados, Abertura.rango.lowerBound), Abertura.rango.upperBound)
        guard nuevo != abierto else { return }
        abierto = nuevo
        movio = true
        estado = .jugando
    }

    /// En qué lugar se tocó cada ángulo, si ya se tocó.
    func turno(delAngulo i: Int) -> Int? {
        guard case let .angulos(a) = tipo, let lugar = a.toques.firstIndex(of: i), lugar < hechos else { return nil }
        return lugar + 1
    }

    mutating func tocarAngulo(_ i: Int) {
        guard case let .angulos(a) = tipo, estado != .listo, turno(delAngulo: i) == nil else { return }
        guard a.toques[hechos] == i else {
            elegida = i
            return calificar(false)
        }
        elegida = nil
        hechos += 1
        estado = hechos == a.toques.count ? .listo : .jugando
    }

    // MARK: Palitos

    mutating func girar(_ lado: Palitos.Lado, a grados: Double) {
        guard case let .cerrar(p) = tipo, estado != .listo else { return }
        let g = min(max(grados, 0), 180)
        if lado == .izquierdo { palitos.izquierdo = g } else { palitos.derecho = g }
        movio = true
        estado = .jugando
        guard p.seTocan(palitos.izquierdo, palitos.derecho), let c = p.cerrados else { return }
        palitos = c
        calificar(true)
    }

    /// Se intentó y no alcanza.
    mutating func noCierra() {
        guard case let .cerrar(p) = tipo, estado != .listo else { return }
        calificar(!p.cierra)
    }

    // MARK: Patio

    mutating func extender(_ base: Int, _ altura: Int) {
        guard case .patio = tipo, estado != .listo else { return }
        let nuevo = (base: min(max(base, Patio.bases.lowerBound), Patio.bases.upperBound), altura: min(max(altura, Patio.alturas.lowerBound), Patio.alturas.upperBound))
        guard nuevo != patio else { return }
        patio = nuevo
        movio = true
        estado = .jugando
    }

    // MARK: Rueda

    mutating func rodar(a parte: Double) {
        guard case .rodar = tipo, estado != .listo else { return }
        vuelta = min(max(parte, 0), 1)
        // Al final se acomoda sola, para que la marca quede justo abajo.
        if vuelta > 0.985 {
            vuelta = 1
            calificar(true)
        }
    }

    // MARK: Bolsa de canicas

    var sacadas: Int { salidas.reduce(0, +) }

    /// Saca una por una, regresándolas: la bolsa siempre trae lo mismo.
    mutating func sacar(_ cuantas: Int) {
        guard case let .sacar(s) = tipo, estado != .listo else { return }
        for _ in 0..<min(cuantas, s.veces - sacadas) {
            let color = s.color(Int.random(in: 0..<s.total))
            salidas[color] += 1
            ultima = color
        }
        if sacadas == s.veces { calificar(true) }
    }

    /// Ya terminado, se puede volver a empezar para ver que cada vez sale distinto.
    mutating func sacarOtraVez() {
        guard case let .sacar(s) = tipo, estado == .listo else { return }
        (salidas, estado) = ([0, 0, 0], .jugando)
        sacar(s.veces)
    }

    func caben(_ cuantas: Int, _ c: Canica) -> Bool { (0...Mezcla.maximo).contains(bolsa[c.rawValue] + cuantas) }

    mutating func meter(_ cuantas: Int, _ c: Canica) {
        guard case .mezclar = tipo, estado != .listo, caben(cuantas, c) else { return }
        bolsa[c.rawValue] += cuantas
        movio = true
        estado = .jugando
    }

    // MARK: Torres y barras

    /// El primer toque levanta un cubo de una torre; el segundo dice en cuál ponerlo.
    mutating func tocarTorre(_ i: Int) {
        guard case let .emparejar(t) = tipo, estado != .listo, torres.indices.contains(i) else { return }
        guard let de = tomada else {
            if torres[i] > 0 { tomada = i }
            return
        }
        tomada = nil
        guard de != i else { return }
        torres[de] -= 1
        torres[i] += 1
        if torres.allSatisfy({ $0 == t.media }) { calificar(true) }
    }

    mutating func levantar(_ i: Int, a altura: Int) {
        guard case let .levantar(c) = tipo, estado != .listo, torres.indices.contains(i) else { return }
        let nueva = min(max(altura, 0), c.tope)
        guard nueva != torres[i] else { return }
        torres[i] = nueva
        estado = .jugando
    }

    // MARK: Regla y compás

    var mesa: Mesa? {
        guard case let .construir(c) = tipo else { return nil }
        return c.mesa(trazos)
    }

    mutating func trazar(_ a: Construccion.Accion) {
        guard case let .construir(c) = tipo, estado != .listo else { return }
        // Una raya que no era se quita sola al hacer otro trazo.
        if chueco { trazos.removeLast() }
        chueco = false
        trazos.append(a)
        let m = c.mesa(trazos)
        if c.metas.allSatisfy(m.cumple) { return calificar(true) }
        estado = .jugando
        guard case .unir = a, !c.vaBien(m) else { return }
        chueco = true
        calificar(false)
    }

    mutating func deshacer() {
        guard case .construir = tipo, estado != .listo, !trazos.isEmpty else { return }
        trazos.removeLast()
        chueco = false
        estado = .jugando
    }

    // MARK: Mesas, regla, recta y caja

    func rango(perilla i: Int) -> ClosedRange<Int> {
        switch tipo {
        case .mesas: 1...Mesas.maximo
        case .regla: i == 0 ? 1...9 : -9...9
        case .recta: i == 0 ? -3...4 : 0...10
        default: 0...12
        }
    }

    mutating func girar(_ i: Int, _ cuanto: Int) {
        guard perillas.indices.contains(i), estado != .listo, rango(perilla: i).contains(perillas[i] + cuanto) else { return }
        perillas[i] += cuanto
        movio = true
        estado = .jugando
    }

    // MARK: Traducir

    /// Pone la ficha en el siguiente hueco si es la que va.
    mutating func ficha(_ t: String) {
        guard case let .traducir(f) = tipo, hechos < f.simbolos.count else { return }
        guard t == f.simbolos[hechos].texto else { return calificar(false) }
        hechos += 1
        estado = hechos == f.simbolos.count ? .listo : .jugando
    }

    // MARK: Escribir

    static let borrar = "⌫"

    var cuentaActual: Cuenta? {
        guard case let .escribir(cuentas) = tipo, hechos < cuentas.count else { return nil }
        return cuentas[hechos]
    }

    private var seEscribe: Bool {
        if case .casita = tipo { return estado != .listo }
        return cuentaActual != nil
    }

    mutating func tecla(_ t: String) {
        guard seEscribe else { return }
        estado = .jugando
        switch t {
        case Self.borrar: escrito = String(escrito.dropLast())
        // El signo se puede poner o quitar en cualquier momento.
        case "−": escrito = escrito.hasPrefix("−") ? String(escrito.dropFirst()) : "−" + escrito
        case "." where escrito.contains("."): break
        case ".": escrito += escrito.isEmpty ? "0." : "."
        default: if escrito.filter(\.isNumber).count < 5 { escrito += t }
        }
    }

    // MARK: Comprobar

    mutating func comprobar() {
        switch tipo {
        case let .elevador(e): calificar(e.piso(piezas) == e.meta)
        case let .jarra(j): calificar(j.acepta(partes: partes, llenas: llenas))
        case let .mesas(m): calificar(perillas == [m.mesas])
        case let .barra(b): calificar(llenas == b.meta)
        case let .barras(b): calificar(llenas == b.meta)
        case let .casita(c):
            guard hechos < c.preguntas.count, let valor = Int(escrito) else { return }
            guard valor == c.preguntas[hechos].respuesta else { return calificar(false) }
            hechos += 1
            escrito = ""
            estado = hechos == c.preguntas.count ? .listo : .jugando
        case let .regla(r): calificar(perillas == [r.por, r.mas])
        case let .recta(r): calificar(perillas == [r.sube, r.empieza])
        case let .caja(c): calificar(perillas == [c.numero])
        case let .abrir(a):
            calificar(a.acepta(abierto))
            // Al lograrlo, se acomoda en su lugar exacto.
            if estado == .listo { abierto = a.meta }
        case let .patio(p): calificar(p.sirve(patio.base, patio.altura))
        case let .mezclar(m): calificar(m.sirve(bolsa))
        case let .levantar(c): calificar(torres == c.valores)
        case let .razon(r): calificar(dijoSi == r.cierto && elegida == r.correcto)
        case let .escribir(cuentas):
            guard let cuenta = cuentaActual, let valor = Double(escrito.replacingOccurrences(of: "−", with: "-")) else { return }
            guard igual(valor, cuenta.respuesta) else { return calificar(false) }
            hechos += 1
            escrito = ""
            estado = hechos == cuentas.count ? .listo : .jugando
        default: break
        }
    }

    /// La resuelve con las mismas acciones que tendría que hacer una persona.
    mutating func resolver() {
        switch tipo {
        case let .elevador(e):
            while piezas < abs(e.meta - e.inicio), cabeOtra(e) { mover(1) }
            if !e.marca { comprobar() }
        case let .jarra(j):
            if j.libre {
                let sirve = j.exacta ? j.metaPartes! : (1...10).first { p in p != j.evita && igual((j.nivel * Double(p)).rounded(), j.nivel * Double(p)) }!
                partir(en: sirve)
            }
            tocarParte(Int((j.nivel * Double(partes)).rounded()))
            comprobar()
        case .ordenar: orden.forEach { colocar($0) }
        case let .comparar(pares): pares.forEach { signo($0.signo) }
        case let .elegir(_, correcta): elegir(correcta)
        case let .razon(r):
            opinar(r.cierto)
            elegir(r.correcto)
            comprobar()
        case .reducir: while let i = expresion?.siguiente { operar(i) }
        case let .mesas(m): llevar(a: [m.mesas])
        case let .regla(r): llevar(a: [r.por, r.mas])
        case let .recta(r): llevar(a: [r.sube, r.empieza])
        case let .barra(b):
            tocarParte(b.meta)
            comprobar()
        case let .barras(b):
            tocarParte(b.meta)
            comprobar()
        case let .casita(c):
            for p in c.preguntas {
                "\(p.respuesta)".forEach { tecla(String($0)) }
                comprobar()
            }
        case let .plano(p): p.puntos.forEach { marcar($0) }
        case .balanza:
            while let b = balanza, b.izquierda.fichas > 0 { pesar(.ficha) }
            while let b = balanza, b.derecha.cajas > 0 { pesar(.caja) }
            if let b = balanza, b.izquierda.cajas > 1 { pesar(.repartir(b.izquierda.cajas)) }
        case let .caja(c): llevar(a: [c.numero])
        case let .abrir(a):
            abrir(a: a.meta)
            comprobar()
        case let .angulos(a): a.toques.forEach { tocarAngulo($0) }
        case let .construir(c): c.solucion.forEach { trazar($0) }
        case .rodar: rodar(a: 1)
        case let .sacar(s): sacar(s.veces)
        case let .mezclar(m):
            for c in Canica.allCases { meter(m.solucion[c.rawValue] - bolsa[c.rawValue], c) }
            comprobar()
        case let .emparejar(t):
            while let de = torres.firstIndex(where: { $0 > t.media }), let a = torres.firstIndex(where: { $0 < t.media }) {
                tocarTorre(de)
                tocarTorre(a)
            }
        case let .levantar(c):
            for (i, v) in c.valores.enumerated() { levantar(i, a: v) }
            comprobar()
        case .mira: break
        case let .cerrar(p):
            if let c = p.cerrados {
                girar(.izquierdo, a: c.izquierdo)
                girar(.derecho, a: c.derecho)
            } else { noCierra() }
        case let .patio(p):
            let s = p.soluciones[0]
            extender(s.base, s.altura)
            comprobar()
        case let .traducir(f): f.simbolos.forEach { ficha($0.texto) }
        case let .corregir(c):
            elegir(c.correcta)
            resolver()
        case .escribir: while cuentaActual != nil { resolverCuenta() }
        }
    }

    /// Solo la cuenta que sigue.
    mutating func resolverCuenta() {
        guard let c = cuentaActual else { return }
        escrito = ""
        (c.teclas == .decimales ? decimal(c.respuesta) : num(Int(c.respuesta))).forEach { tecla(String($0)) }
        comprobar()
    }

    private mutating func llevar(a metas: [Int]) {
        for (i, meta) in metas.enumerated() { while perillas[i] != meta { girar(i, meta > perillas[i] ? 1 : -1) } }
        comprobar()
    }
}
