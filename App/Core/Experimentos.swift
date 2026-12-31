import Foundation

// Los ejercicios que se tocan, de Operaciones en adelante.

/// La letra de álgebra, en cursiva para que no se confunda con el signo ×.
let equis = "𝒙"

/// Una cuenta larga que se resuelve un signo a la vez: «2 + 3 × 4».
struct Expresion: Equatable {
    enum Ficha: Equatable { case numero(Int), signo(Character), abre, cierra }

    private(set) var fichas: [Ficha]

    init(_ texto: String) {
        var fichas: [Ficha] = [], cifras = ""
        func cerrar() {
            if let n = Int(cifras) { fichas.append(.numero(n)) }
            cifras = ""
        }
        for c in texto {
            if c.isNumber { cifras.append(c); continue }
            cerrar()
            switch c {
            case "(": fichas.append(.abre)
            case ")": fichas.append(.cierra)
            case "+", "−", "×", "÷": fichas.append(.signo(c))
            default: break
            }
        }
        cerrar()
        self.fichas = fichas
    }

    var texto: String {
        fichas.reduce(into: "") { t, f in
            switch f {
            case .numero(let n): t += num(n)
            case .signo(let s): t += " \(s) "
            case .abre: t += "("
            case .cierra: t += ")"
            }
        }
    }

    var resuelta: Bool { fichas.count == 1 }

    private static func fuerza(_ s: Character) -> Int { s == "×" || s == "÷" ? 2 : 1 }

    private func signo(_ i: Int) -> Character? {
        guard fichas.indices.contains(i), case .signo(let s) = fichas[i] else { return nil }
        return s
    }

    private func numero(_ i: Int) -> Int? {
        guard fichas.indices.contains(i), case .numero(let n) = fichas[i] else { return nil }
        return n
    }

    private func calcular(_ i: Int) -> Int? {
        guard let s = signo(i), let a = numero(i - 1), let b = numero(i + 1) else { return nil }
        switch s {
        case "+": return a + b
        case "−": return a >= b ? a - b : nil
        case "×": return a * b
        default: return b != 0 && a.isMultiple(of: b) ? a / b : nil
        }
    }

    /// Verdadero si ese signo se puede resolver ya sin cambiar el resultado.
    /// En 2 × 5 + 3 × 4 se puede empezar por cualquiera de los dos ×.
    func puede(_ i: Int) -> Bool {
        guard let s = signo(i), calcular(i) != nil else { return false }
        if let antes = signo(i - 2) {
            // Si empatan, después de una resta o una división hay que ir de izquierda a derecha.
            if Self.fuerza(antes) > Self.fuerza(s) { return false }
            if Self.fuerza(antes) == Self.fuerza(s), antes == "−" || antes == "÷" { return false }
        }
        if let despues = signo(i + 2), Self.fuerza(despues) > Self.fuerza(s) { return false }
        return true
    }

    func aplicar(_ i: Int) -> Expresion {
        guard puede(i), let r = calcular(i) else { return self }
        var nueva = self
        nueva.fichas.replaceSubrange(i - 1...i + 1, with: [.numero(r)])
        // Un número solo ya no necesita paréntesis.
        let k = i - 1
        if k > 0, k + 1 < nueva.fichas.count, nueva.fichas[k - 1] == .abre, nueva.fichas[k + 1] == .cierra {
            nueva.fichas.replaceSubrange(k - 1...k + 1, with: [.numero(r)])
        }
        return nueva
    }

    /// El signo que sigue si se va en orden.
    var siguiente: Int? { fichas.indices.first { puede($0) } }

    var valor: Int {
        var e = self
        while let i = e.siguiente { e = e.aplicar(i) }
        return e.numero(0) ?? 0
    }
}

struct Reduccion {
    let expresion: Expresion
    /// Muestra las conchas sueltas y las charolas de «2 + 3 × 4».
    let dibujo: Bool

    init(_ texto: String, dibujo: Bool = false) { (expresion, self.dibujo) = (Expresion(texto), dibujo) }

    /// Sueltas, charolas y conchas por charola.
    var panes: (sueltas: Int, charolas: Int, porCharola: Int)? {
        let n = expresion.fichas.compactMap { f -> Int? in if case .numero(let n) = f { n } else { nil } }
        return dibujo && n.count == 3 ? (n[0], n[1], n[2]) : nil
    }
}

/// Juntar mesas para una fiesta. Donde dos mesas se tocan ya no caben sillas.
struct Mesas {
    static let maximo = 6

    let mesas: Int
    /// Las mesas largas llevan 2 sillas arriba y 2 abajo.
    var larga = false

    static func sillas(_ mesas: Int, larga: Bool, separadas: Bool = false) -> Int {
        let porMesa = larga ? 4 : 2
        return separadas ? mesas * (porMesa + 2) : mesas * porMesa + 2
    }

    var personas: Int { Self.sillas(mesas, larga: larga) }
}

/// «Lugar × 2 + 2»: se arma con dos perillas hasta que da la lista.
struct Regla {
    let por: Int
    let mas: Int
    func valor(_ lugar: Int) -> Int { lugar * por + mas }
    var lista: [Int] { (1...4).map(valor) }
    /// «lugar × 3 − 1»
    var texto: String { "lugar × \(por)" + (mas == 0 ? "" : mas > 0 ? " + \(mas)" : " − \(-mas)") }
}

/// Buscar qué número va en la caja para que la cuenta dé lo que se pide.
struct Caja {
    let veces: Int
    let mas: Int
    let meta: Int
    var numero: Int { (meta - mas) / veces }
    var expresion: String { "\(veces == 1 ? "" : "\(veces)")\(equis)\(mas == 0 ? "" : " + \(mas)")" }
    func cuenta(_ x: Int) -> String { "\(veces == 1 ? "\(x)" : "\(veces)(\(x))")\(mas == 0 ? "" : " + \(mas)") = \(veces * x + mas)" }
}

/// Una frase partida en pedazos; cada uno se cambia por su símbolo.
struct Traduccion {
    let partes: [String]
    /// Los símbolos en el orden en que se escriben, y de qué pedazo sale cada uno.
    let simbolos: [(texto: String, parte: Int)]
    let fichas: [String]
    /// Un ejemplo con números, para comprobar que sirve.
    let prueba: String

    init(_ partes: [String], _ simbolos: [(String, Int)], otras: [String], prueba: String) {
        (self.partes, self.simbolos, self.prueba) = (partes, simbolos.map { (texto: $0.0, parte: $0.1) }, prueba)
        fichas = (simbolos.map(\.0) + otras).shuffled()
    }
}

/// Cajas y fichas en los dos lados de una balanza: «3𝒙 + 1 = 𝒙 + 7».
struct Balanza: Equatable {
    struct Lado: Equatable {
        var cajas: Int
        var fichas: Int

        var texto: String {
            let c = cajas == 0 ? "" : cajas == 1 ? equis : "\(cajas)\(equis)"
            if c.isEmpty { return "\(fichas)" }
            return fichas == 0 ? c : "\(c) + \(fichas)"
        }
    }

    enum Accion: Hashable { case soloIzquierda, ficha, caja, repartir(Int) }

    var izquierda: Lado
    var derecha: Lado

    init(cajas: Int, fichas: Int, igualA derecha: Int, cajasDerecha: Int = 0) {
        izquierda = Lado(cajas: cajas, fichas: fichas)
        self.derecha = Lado(cajas: cajasDerecha, fichas: derecha)
    }

    var texto: String { "\(izquierda.texto) = \(derecha.texto)" }
    var numero: Int { (derecha.fichas - izquierda.fichas) / (izquierda.cajas - derecha.cajas) }
    var resuelta: Bool { izquierda == Lado(cajas: 1, fichas: 0) && derecha.cajas == 0 }

    /// Los botones que se ofrecen. Quitar de un solo lado siempre desequilibra.
    var acciones: [Accion] {
        if izquierda.cajas == 1 { return [.soloIzquierda, .ficha] }
        return (derecha.cajas > 0 ? [.ficha, .caja] : [.ficha]) + [.repartir(izquierda.cajas - derecha.cajas)]
    }

    /// Hace lo mismo de los dos lados, o `nil` si no se puede.
    func hacer(_ a: Accion) -> Balanza? {
        var b = self
        switch a {
        case .soloIzquierda: return nil
        case .ficha:
            guard izquierda.fichas > 0, derecha.fichas > 0 else { return nil }
            b.izquierda.fichas -= 1
            b.derecha.fichas -= 1
        case .caja:
            guard izquierda.cajas > 1, derecha.cajas > 0 else { return nil }
            b.izquierda.cajas -= 1
            b.derecha.cajas -= 1
        case .repartir(let n):
            guard n > 1, izquierda.cajas > 1, [izquierda.cajas, izquierda.fichas, derecha.cajas, derecha.fichas].allSatisfy({ $0.isMultiple(of: n) }) else { return nil }
            b.izquierda = Lado(cajas: izquierda.cajas / n, fichas: izquierda.fichas / n)
            b.derecha = Lado(cajas: derecha.cajas / n, fichas: derecha.fichas / n)
        }
        return b
    }
}

/// Una barra partida en partes iguales que vale dos cosas a la vez: kilos y pesos, o porcentaje y pesos.
struct BarraDoble {
    enum Arriba { case kilos, piezas, porciento }

    var partes = 10
    let arriba: Arriba
    /// Cuánto vale cada parte en cada lado.
    let porArriba: Int
    let porAbajo: Int
    /// Partes que hay que pintar.
    let meta: Int

    func textoArriba(_ n: Int) -> String {
        switch arriba {
        case .kilos: "\(n * porArriba) kg"
        case .piezas: "\(n * porArriba)"
        case .porciento: "\(n * porArriba) %"
        }
    }

    func textoAbajo(_ n: Int) -> String { "$\(n * porAbajo)" }
}

struct Punto: Hashable {
    let x: Int
    let y: Int
    init(_ x: Int, _ y: Int) { (self.x, self.y) = (x, y) }
    /// «(−3, 2)»
    var texto: String { "(\(num(x)), \(num(y)))" }
}

/// Marcar puntos en una cuadrícula.
struct Plano {
    static let positivo = 0...8
    static let completo = -4...4

    var rango = positivo
    let puntos: [Punto]
    /// Muestra la tabla de los puntos y al final los une con una recta.
    var tabla = false
    /// Una gráfica ya dibujada, para leerla.
    var camino: [Punto] = []
    /// Lo que cuenta cada eje: el acostado y el parado.
    var ejes: [String] = []
}

/// «y = 2𝒙 + 3»: cuánto sube en cada paso y dónde empieza.
struct Recta: Equatable {
    static let anchos = 0...5
    static let altos = 0...10

    let sube: Int
    let empieza: Int

    func y(_ x: Int) -> Int { sube * x + empieza }

    /// «y = 2𝒙 + 3»
    var texto: String {
        let equises = sube == 0 ? "" : sube == 1 ? equis : sube == -1 ? "−\(equis)" : "\(num(sube))\(equis)"
        if equises.isEmpty { return "y = \(empieza)" }
        return "y = \(equises)\(empieza == 0 ? "" : " + \(empieza)")"
    }

    /// Los puntos que se ven en la cuadrícula.
    var puntos: [Punto] { Self.anchos.map { Punto($0, y($0)) }.filter { Self.altos.contains($0.y) } }
}

/// Varias barras iguales partidas en las mismas partes, para llenar más de un entero.
struct Barras {
    let partes: Int
    var cuantas = 2
    let meta: Int
}

/// Una división hecha paso a paso, como en la libreta: «3 ÷ 4 = 0.75».
struct Casita {
    struct Paso: Equatable {
        /// Lo que se está repartiendo.
        let queda: Int
        let cabe: Int
        let quita: Int
        let sobra: Int
    }

    /// Un número escrito debajo de la casita. `columna` es donde termina.
    struct Renglon: Equatable {
        let texto: String
        let columna: Int
        var raya = false
    }

    static let maximoDeCifras = 3

    let arriba: Int
    let abajo: Int

    init(_ arriba: Int, entre abajo: Int) { (self.arriba, self.abajo) = (arriba, abajo) }

    /// El primer paso es el de los enteros; los demás, los de cada cifra después del punto.
    var pasos: [Paso] {
        var lista: [Paso] = [], queda = arriba
        repeat {
            let cabe = queda / abajo
            lista.append(Paso(queda: queda, cabe: cabe, quita: cabe * abajo, sobra: queda - cabe * abajo))
            queda = lista.last!.sobra * 10
        } while queda > 0 && lista.count <= Self.maximoDeCifras
        return lista
    }

    /// Si no alcanza ni para uno, el 0 y el punto ya vienen puestos.
    var alcanza: Bool { arriba >= abajo }
    private var primero: Int { alcanza ? 0 : 1 }

    var preguntas: [(texto: String, respuesta: Int)] {
        pasos.dropFirst(primero).flatMap { p in
            [("¿Cuántas veces cabe el \(abajo) en \(p.queda)?", p.cabe), ("\(p.queda) − \(p.quita). ¿Cuánto sobra?", p.sobra)]
        }
    }

    // MARK: Cómo va quedando

    private var enteros: Int { "\(arriba)".count }
    /// Columnas que ocupa la división terminada.
    var columnas: Int { enteros + pasos.count - 1 }
    private func columna(_ paso: Int) -> Int { enteros - 1 + paso }
    /// El paso y la mitad del paso que toca después de contestar `hechas` preguntas.
    private func donde(_ hechas: Int) -> (paso: Int, sobra: Bool) { (primero + hechas / 2, hechas % 2 == 1) }

    /// Las cifras de arriba de la casita, por columna.
    func cociente(_ hechas: Int) -> [Int: String] {
        var cifras: [Int: String] = alcanza ? [:] : [columna(0): "0"]
        for k in pasos.indices where k >= primero && (k - primero) * 2 < hechas {
            for (i, c) in "\(pasos[k].cabe)".reversed().enumerated() { cifras[columna(k) - i] = String(c) }
        }
        return cifras
    }

    /// Ceros que ya se agregaron después del punto.
    func ceros(_ hechas: Int) -> Int { min(donde(hechas).paso, pasos.count - 1) }

    /// Lo que está escrito abajo: lo que se quita y lo que sobra de cada paso.
    func renglones(_ hechas: Int) -> [Renglon] {
        var r: [Renglon] = []
        for k in pasos.indices where k >= primero {
            let i = (k - primero) * 2
            if hechas > i { r.append(Renglon(texto: "− \(pasos[k].quita)", columna: columna(k), raya: true)) }
            // Al bajar el cero, lo que sobra se lee junto con él: 2 y 0 son 20.
            if hechas > i + 1 { r.append(k + 1 < pasos.count ? Renglon(texto: "\(pasos[k + 1].queda)", columna: columna(k + 1)) : Renglon(texto: "\(pasos[k].sobra)", columna: columna(k))) }
        }
        return r
    }

    /// Dónde se escribe la respuesta que falta: arriba de la casita o abajo.
    func hueco(_ hechas: Int) -> (columna: Int, arriba: Bool)? {
        guard hechas < preguntas.count else { return nil }
        let d = donde(hechas)
        return (columna(d.paso), !d.sobra)
    }

    var enterosDelNumero: Int { enteros }

    /// Lo que va del resultado, para leerlo en voz alta.
    func escrito(_ hechas: Int) -> String {
        let c = cociente(hechas), t = (0..<columnas).compactMap { i in c[i].map { (i == enteros ? "." : "") + $0 } }.joined()
        return t.isEmpty ? "nada todavía" : t
    }
}
