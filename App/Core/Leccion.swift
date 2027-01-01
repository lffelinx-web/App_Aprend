import Foundation

/// Una clase con Gis: primero enseña en el pizarrón, después vienen ejercicios
/// con cada vez menos ayuda, y al final queda un apunte en el cuaderno.
struct Leccion {
    let titulo: String
    /// Lo primero que dice Gis.
    let saludo: String
    let promesa: String
    /// La idea central, para señalarla cuando el examen muestra que falta.
    let idea: String
    let pasos: [Paso]
    let ejercicios: [Ejercicio]
    let apunte: Apunte
    /// Adelanto de lo que sigue.
    let sigue: String
}

enum Cara { case feliz, risa, piensa, sorpresa, anima }
enum Pose { case gis, baja, saluda, barbilla, arriba }

/// Una idea corta. Primero se dibuja en el pizarrón y, cuando termina, alguien la dice.
struct Frase {
    /// Lo que se dice. `*así*` se marca en amarillo y `~así~` en rosa, como el dibujo del que habla.
    let texto: String
    let trazos: [Trazo]
    /// Lo que se ve en el pizarrón, para VoiceOver.
    let ve: String

    init(_ texto: String, _ trazos: [Trazo], ve: String) {
        self.texto = texto
        self.trazos = trazos
        self.ve = ve
    }

    /// El texto sin las marcas de color.
    static func limpio(_ texto: String) -> String { texto.filter { $0 != "*" && $0 != "~" } }

    /// El texto en pedazos, cada uno con su color.
    static func partes(_ texto: String) -> [(texto: String, tinta: Trazo.Tinta?)] {
        var partes: [(texto: String, tinta: Trazo.Tinta?)] = [], actual = "", tinta: Trazo.Tinta?
        for c in texto {
            guard c == "*" || c == "~" else { actual.append(c); continue }
            if !actual.isEmpty { partes.append((actual, tinta)) }
            actual = ""
            tinta = tinta == nil ? (c == "*" ? .amarillo : .rosa) : nil
        }
        if !actual.isEmpty { partes.append((actual, tinta)) }
        return partes
    }
}

/// Un momento de la clase, dicho en una o más frases sobre el mismo pizarrón.
struct Paso {
    enum Voz { case gis, estela }

    /// Quien aprende toca un lugar del pizarrón.
    struct Toque {
        let lugares: [(x: Double, y: Double)]
        let correcto: Int
        let marca: String
        let bien: String
        let casi: String

        /// Distancia entre los dos lugares más cercanos.
        var separacion: Double {
            var menor = Double.infinity
            for i in lugares.indices { for j in lugares.indices where j > i { menor = min(menor, hypot(lugares[i].x - lugares[j].x, lugares[i].y - lugares[j].y)) } }
            return menor
        }

        /// En qué lugar se ve la respuesta, leyendo de arriba abajo y de izquierda a derecha.
        var puesto: Int {
            lugares.indices.filter { i in
                let a = lugares[i], b = lugares[correcto]
                return abs(a.y - b.y) > 1 ? a.y < b.y : a.x < b.x
            }.count
        }
    }

    var voz = Voz.gis
    let frases: [Frase]
    var cara = Cara.feliz
    var pose = Pose.gis
    var toque: Toque?
    var boton = "Seguir"
    /// Estela sonríe cuando acierta o propone una buena idea.
    var estelaSonrie = false

    /// Lo que ya estaba en el pizarrón antes de esta frase.
    func previos(_ frase: Int) -> [Trazo] { frases[..<frase].flatMap(\.trazos) }
}

/// Algo dibujado con gis. El pizarrón mide 342 × 410 y cada trazo aparece a su tiempo.
struct Trazo {
    /// `tenue` es para lo que todavía no toca explicar.
    enum Tinta { case gis, amarillo, rosa, tenue }
    enum Ancla { case inicio, centro, fin }
    enum Forma {
        case linea(String, grosor: Double)
        case puntos(String)
        case relleno(String)
        /// `y` es la línea base del texto.
        case texto(String, x: Double, y: Double, tam: Double, ancla: Ancla)
    }

    let forma: Forma
    var tinta = Tinta.gis
    /// Segundos desde que empieza el paso.
    var inicio = 0.0
    var duracion = 0.4
    /// Lo de frases anteriores se atenúa, menos lo que se marca como fijo.
    var fijo = false

    var fin: Double { inicio + duracion }
    var comoFijo: Trazo {
        var t = self
        t.fijo = true
        return t
    }

    static func linea(_ svg: String, _ tinta: Tinta = .gis, grosor: Double = 4, en inicio: Double = 0, dura: Double = 0.7) -> Trazo {
        Trazo(forma: .linea(svg, grosor: grosor), tinta: tinta, inicio: inicio, duracion: dura)
    }

    /// Fracción escrita con su raya. `y` es la altura de la raya.
    static func fraccion(_ arriba: Int, _ abajo: Int, x: Double, y: Double, _ tam: Double = 48, _ tinta: Tinta = .gis, en inicio: Double = 0) -> [Trazo] {
        let ancho = tam * (max(arriba, abajo) > 9 ? 0.72 : 0.42)
        return [texto("\(arriba)", x, y - tam * 0.2, tam, tinta, en: inicio), linea("M\(x - ancho) \(y)H\(x + ancho)", tinta, en: inicio + 0.2, dura: 0.2),
                texto("\(abajo)", x, y + tam * 0.82, tam, tinta, en: inicio + 0.4)]
    }

    /// Barra partida en partes iguales, con algunas pintadas.
    static func barra(x: Double, y: Double, ancho: Double, alto: Double, partes: Int, llenas: Int, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        let p = ancho / Double(partes)
        var r: [Trazo] = []
        if llenas > 0 { r.append(Trazo(forma: .relleno("M\(x) \(y)h\(p * Double(llenas))v\(alto)h-\(p * Double(llenas))z"), tinta: tinta, inicio: inicio + 0.6)) }
        r.append(linea("M\(x) \(y)h\(ancho)v\(alto)h-\(ancho)z", en: inicio, dura: 0.5))
        for i in 1..<max(partes, 2) where i < partes { r.append(linea("M\(x + p * Double(i)) \(y)v\(alto)", grosor: partes > 9 ? 2.5 : 4, en: inicio + 0.4, dura: 0.2)) }
        return r
    }

    /// Flecha recta entre dos puntos en horizontal o vertical.
    static func flecha(_ x1: Double, _ y1: Double, _ x2: Double, _ y2: Double, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> Trazo {
        let punta = x1 == x2 ? (y2 > y1 ? "M\(x2 - 11) \(y2 - 14)L\(x2) \(y2)L\(x2 + 11) \(y2 - 14)" : "M\(x2 - 11) \(y2 + 14)L\(x2) \(y2)L\(x2 + 11) \(y2 + 14)")
            : (x2 > x1 ? "M\(x2 - 14) \(y2 - 11)L\(x2) \(y2)L\(x2 - 14) \(y2 + 11)" : "M\(x2 + 14) \(y2 - 11)L\(x2) \(y2)L\(x2 + 14) \(y2 + 11)")
        return linea("M\(x1) \(y1)L\(x2) \(y2)" + punta, tinta, grosor: 5, en: inicio, dura: 0.5)
    }

    static func texto(_ t: String, _ x: Double, _ y: Double, _ tam: Double = 34, _ tinta: Tinta = .gis, ancla: Ancla = .centro, en inicio: Double = 0) -> Trazo {
        Trazo(forma: .texto(t, x: x, y: y, tam: tam, ancla: ancla), tinta: tinta, inicio: inicio)
    }

    /// Recta vertical con sus números; el cero va en amarillo. `sin` deja marcas sin número.
    static func recta(x: Double, cero: Double, paso: Double, _ numeros: ClosedRange<Int>, sin: Set<Int> = []) -> [Trazo] {
        func y(_ k: Int) -> Double { cero - Double(k) * paso }
        var r = [linea("M\(x) \(y(numeros.upperBound) - 16)V\(y(numeros.lowerBound) + 16)")]
        for (i, k) in numeros.reversed().enumerated() {
            let cuando = 0.2 + Double(i) * 0.12
            r.append(linea("M\(x - 9) \(y(k))h18", grosor: k == 0 ? 6 : 4, en: cuando, dura: 0.15))
            if !sin.contains(k) { r.append(texto("\(k)", x - 20, y(k) + 11, k == 0 ? .amarillo : .gis, en: cuando)) }
        }
        return r
    }

    private static func texto(_ t: String, _ x: Double, _ y: Double, _ tinta: Tinta, en inicio: Double) -> Trazo {
        texto(t, x, y, 34, tinta, ancla: .fin, en: inicio)
    }

    /// Un salto de un número al de abajo, contado.
    static func salto(x: Double, de y1: Double, a y2: Double, _ cuenta: Int, en inicio: Double) -> [Trazo] {
        [linea("M\(x) \(y1)Q\(x + 34) \((y1 + y2) / 2) \(x + 4) \(y2)", .amarillo, en: inicio, dura: 0.4),
         texto("\(cuenta)", x + 36, (y1 + y2) / 2 + 9, 26, .amarillo, en: inicio + 0.2)]
    }

    /// Varios saltos iguales, uno detrás de otro. `paso` negativo va hacia arriba.
    static func saltos(_ cuantos: Int, x: Double, desde y: Double, paso: Double, cuenta: Int = 1, en inicio: Double = 0, cada: Double) -> [Trazo] {
        var r: [Trazo] = []
        for i in 0..<cuantos {
            let de = y + Double(i) * paso
            r += salto(x: x, de: de, a: de + paso, i + cuenta, en: inicio + Double(i) * cada)
        }
        return r
    }

    /// Encierra un número con un óvalo a mano.
    static func encerrar(x: Double, y: Double, _ tinta: Tinta, en inicio: Double) -> Trazo {
        linea("M\(x - 32) \(y)Q\(x - 34) \(y - 28) \(x) \(y - 26)Q\(x + 34) \(y - 24) \(x + 30) \(y + 2)Q\(x + 24) \(y + 28) \(x - 4) \(y + 26)Q\(x - 30) \(y + 24) \(x - 32) \(y)",
              tinta, en: inicio, dura: 0.6)
    }
}

struct Ejercicio {
    enum Tipo {
        case elevador(Elevador)
        case jarra(Jarra)
        /// Tocar los números de menor a mayor.
        case ordenar([Numero])
        /// Elegir <, > o = entre cada par.
        case comparar([Par])
        case elegir([String], correcta: Int)
        /// Escribir el resultado con un teclado, sin dibujo.
        case escribir([Cuenta])
        /// Tocar los signos en el orden correcto.
        case reducir(Reduccion)
        case mesas(Mesas)
        case regla(Regla)
        case caja(Caja)
        case traducir(Traduccion)
        case balanza(Balanza)
        case barra(BarraDoble)
        case plano(Plano)
        case recta(Recta)
        case barras(Barras)
        case casita(Casita)
        case abrir(Abertura)
        case angulos(Angulos)
        case construir(Construccion)
        case cerrar(Palitos)
        /// Jalar la esquina hasta que el patio lleve las losetas que se piden.
        case patio(Patio)
        /// Rodar una rueda una vuelta completa para ver cuántos diámetros avanza.
        case rodar
        /// Sacar canicas de una bolsa y ver cómo crecen sus columnas.
        case sacar(Sorteo)
        /// Meter y quitar canicas hasta que la bolsa cumpla lo que se pide.
        case mezclar(Mezcla)
        /// Pasar cubos de una torre a otra hasta que midan igual.
        case emparejar(Torres)
        /// Subir cada barra de una gráfica hasta su frecuencia.
        case levantar(Columnas)
        /// Una pregunta sobre un dibujo.
        indirect case mira(Lamina, Ejercicio.Tipo)
        /// Decir si Estela tiene razón y elegir el motivo.
        case razon(Razon)
        /// Encontrar en qué se equivocó Estela y después arreglarlo.
        indirect case corregir(Correccion)
    }

    let instruccion: String
    let tipo: Tipo
    /// Lo que dice Gis al empezar, al equivocarse y al lograrlo.
    let guia: String
    let casi: String
    let bien: String

    /// La instrucción da por hecho que se acaba de hacer el ejercicio anterior.
    var continua: Bool {
        ["Ahora", "Otra", "Otro", "Y", "También", "Estas", "Aquí", "Todo"].contains(instruccion.prefix { $0.isLetter })
    }
}

/// Algo que Estela hizo mal. Tiene un solo error, y al encontrarlo toca arreglarlo.
struct Correccion {
    /// «Hice 1 + (−3) y me salió 4.»
    let dice: String
    /// Cómo quedó su experimento. Sin dibujo, solo se ven los números.
    var dibujo: (tema: String, valores: Valores)?
    let opciones: [String]
    let correcta: Int
    let instruccionArreglo: String
    let arreglo: Ejercicio.Tipo
    let guiaArreglo: String

    /// Mezcla las opciones y recuerda dónde quedó la correcta.
    init(dice: String, dibujo: (tema: String, valores: Valores)? = nil, error: String, otras: [String], arregla instruccion: String, _ arreglo: Ejercicio.Tipo, guia: String) {
        opciones = ([error] + otras).shuffled()
        correcta = opciones.firstIndex(of: error)!
        (self.dice, self.dibujo, instruccionArreglo, self.arreglo, guiaArreglo) = (dice, dibujo, instruccion, arreglo, guia)
    }
}

/// Un número y cómo se escribe: −3, 3/4 o 0.25.
struct Numero: Hashable, ExpressibleByIntegerLiteral {
    let texto: String
    let valor: Double

    init(integerLiteral n: Int) { self.init(n) }
    init(_ n: Int) { (texto, valor) = (num(n), Double(n)) }
    init(_ arriba: Int, entre abajo: Int) { (texto, valor) = ("\(arriba)/\(abajo)", Double(arriba) / Double(abajo)) }
    init(decimal: Double) { (texto, valor) = (Aprend.decimal(decimal), decimal) }
}

struct Par {
    let a: Numero
    let b: Numero
    init(_ a: Numero, _ b: Numero) { (self.a, self.b) = (a, b) }
    var signo: String { igual(a.valor, b.valor) ? "=" : a.valor < b.valor ? "<" : ">" }
}

/// Tocar globos o pesas para mover el elevador.
struct Elevador {
    enum Pieza { case globo, pesa }
    enum Accion { case poner, quitar }

    let inicio: Int
    let meta: Int
    let rango: ClosedRange<Int>
    let pieza: Pieza
    var accion = Accion.poner
    /// Marca la llegada. Sin marca hay que comprobar.
    let marca: Bool
    /// Muestra la operación mientras se mueve.
    var escribe = true

    var sube: Bool { (pieza == .globo) == (accion == .poner) }
    func piso(_ piezas: Int) -> Int { inicio + (sube ? piezas : -piezas) }

    /// «2 + (−3) = −1»
    func operacion(_ piezas: Int) -> String {
        let n = pieza == .globo ? "\(piezas)" : "(−\(piezas))"
        return "\(num(inicio)) \(accion == .poner ? "+" : "−") \(n) = \(num(piso(piezas)))"
    }
}

/// Partir una jarra de 1 litro y tocar las partes para llenarla.
struct Jarra {
    /// Partes al empezar. Si es libre, se pueden cambiar.
    let partes: Int
    var libre = false
    /// Partes que hay que llenar, contadas sobre `metaPartes`.
    let meta: Int
    /// Si es nil, sirve cualquier fracción con el mismo nivel.
    var metaPartes: Int?
    /// Una respuesta con estas partes no cuenta.
    var evita: Int?
    /// Muestra la regla con decimales.
    var regla = false

    var nivel: Double { Double(meta) / Double(metaPartes ?? partes) }

    init(partes: Int, meta: Int, regla: Bool = false) {
        (self.partes, self.meta, self.regla) = (partes, meta, regla)
    }

    /// Jarra que se puede partir como se quiera.
    init(libreDesde partes: Int, meta: Int, de metaPartes: Int, exacta: Bool = true, evita: Int? = nil, regla: Bool = false) {
        (self.partes, self.meta, self.metaPartes, self.evita, self.regla) = (partes, meta, metaPartes, evita, regla)
        libre = true
        self.exacta = exacta
    }

    /// Exige esas partes y no solo el mismo nivel.
    private(set) var exacta = false

    func acepta(partes p: Int, llenas: Int) -> Bool {
        if p == evita { return false }
        if exacta { return p == metaPartes && llenas == meta }
        return igual(Double(llenas) / Double(p), nivel)
    }
}

/// Una operación con un hueco: «−2 + (−4) = ▢» o «1/2 = ▢/8».
struct Cuenta {
    enum Teclas { case naturales, enteros, decimales }

    let antes: String
    let despues: String
    let respuesta: Double
    let teclas: Teclas

    init(_ antes: String, _ respuesta: Int, _ despues: String = "") {
        (self.antes, self.despues, self.respuesta) = (antes, despues, Double(respuesta))
        // El hueco de una fracción nunca lleva signo.
        teclas = antes.hasSuffix("/") || despues.hasPrefix("/") ? .naturales : .enteros
    }

    /// La respuesta escrita.
    var texto: String { teclas == .decimales ? decimal(respuesta) : num(Int(respuesta)) }
    /// La cuenta como se preguntó: «−7 + 4», o «6/8 = ▢/4» si después del hueco sigue algo.
    var sinResolver: String { despues.isEmpty && antes.hasSuffix(" =") ? String(antes.dropLast(2)) : antes + (antes.hasSuffix("/") ? "▢" : " ▢") + despues }
    /// Lo que va después del número: « metros», « °C», «/4», «𝒙».
    var unidad: String { despues }

    init(_ antes: String, decimal: Double, _ despues: String = "") {
        (self.antes, self.despues, respuesta, teclas) = (antes, despues, decimal, .decimales)
    }
}

struct Apunte {
    struct Idea {
        let titulo: String
        let detalle: String
    }

    /// Dibujo de 334 × 138.
    let trazos: [Trazo]
    let descripcion: String
    let ideas: [Idea]
    let errorComun: String
}

extension [Trazo] {
    var fijos: [Trazo] { map(\.comoFijo) }
    /// El mismo dibujo, pero empezando de inmediato.
    var desdeCero: [Trazo] {
        let primero = map(\.inicio).min() ?? 0
        return map { t in
            var t = t
            t.inicio -= primero
            return t
        }
    }
}

/// Une varios dibujos en uno. Es más rápido de compilar que sumar arreglos.
func juntar(_ dibujos: [Trazo]...) -> [Trazo] { dibujos.flatMap { $0 } }
