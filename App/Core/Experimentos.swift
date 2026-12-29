import Foundation

// Los ejercicios que se tocan en Operaciones, Sucesiones y Álgebra.

/// La letra de álgebra, en cursiva para que no se confunda con el signo ×.
let equis = "𝑥"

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
}

/// Buscar qué número va en la caja para que la cuenta dé lo que se pide.
struct Caja {
    let veces: Int
    let mas: Int
    let meta: Int
    var numero: Int { (meta - mas) / veces }
    var expresion: String { "\(veces == 1 ? "" : "\(veces)")\(equis)\(mas == 0 ? "" : " + \(mas)")" }
    func cuenta(_ x: Int) -> String { "\(veces == 1 ? "" : "\(veces) × ")\(x)\(mas == 0 ? "" : " + \(mas)") = \(veces * x + mas)" }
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
