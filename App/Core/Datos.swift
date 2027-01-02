// Lo que se toca en Datos y azar: una bolsa de canicas, torres que se emparejan y barras que se suben.

/// Los colores de las canicas, siempre en este orden.
enum Canica: Int, CaseIterable {
    case rosa, amarilla, blanca
    /// «Rosas»
    var nombre: String { ["Rosas", "Amarillas", "Blancas"][rawValue] }
    /// «rosa»
    var una: String { ["rosa", "amarilla", "blanca"][rawValue] }
}

/// Sacar canicas sin ver, una por una y regresándolas. Cada una se anota en su columna.
struct Sorteo {
    /// Cuántas hay de cada color.
    let bolsa: [Int]
    let veces: Int
    /// Marca en cada columna lo que se esperaba.
    var conEsperado = false

    init(_ rosas: Int, _ amarillas: Int, _ blancas: Int, veces: Int, conEsperado: Bool = false) {
        (bolsa, self.veces, self.conEsperado) = ([rosas, amarillas, blancas], veces, conEsperado)
    }

    var total: Int { bolsa.reduce(0, +) }
    /// Lo que se espera de cada color si se sacan todas.
    var esperadas: [Int] { bolsa.map { $0 * veces / total } }

    /// El color que sale en el lugar `n` de la bolsa, contando desde cero.
    func color(_ n: Int) -> Int {
        var n = n
        for (i, c) in bolsa.enumerated() {
            if n < c { return i }
            n -= c
        }
        return bolsa.count - 1
    }
}

/// Armar una bolsa para que pase lo que se pide.
struct Mezcla {
    enum Meta { case segura(Canica), imposible(Canica), masProbable(Canica), iguales(Canica, Canica) }

    static let maximo = 6

    let inicio: [Int]
    let meta: Meta

    init(_ rosas: Int, _ amarillas: Int, _ blancas: Int, _ meta: Meta) { (inicio, self.meta) = ([rosas, amarillas, blancas], meta) }

    func sirve(_ b: [Int]) -> Bool {
        guard b.contains(where: { $0 > 0 }) else { return false }
        switch meta {
        case let .segura(c): return b.enumerated().allSatisfy { ($0.element > 0) == ($0.offset == c.rawValue) }
        case let .imposible(c): return b[c.rawValue] == 0
        case let .masProbable(c): return b.enumerated().allSatisfy { $0.offset == c.rawValue || $0.element < b[c.rawValue] }
        case let .iguales(c, d): return b[c.rawValue] > 0 && b[c.rawValue] == b[d.rawValue]
        }
    }

    /// Lo que dice Gis si todavía no.
    func pista(_ b: [Int]) -> String {
        guard b.contains(where: { $0 > 0 }) else { return "Casi. La bolsa está vacía: no saldría nada." }
        func hay(_ c: Canica) -> Int { b[c.rawValue] }
        switch meta {
        case let .segura(c):
            guard hay(c) > 0 else { return "Casi. Falta meter alguna \(c.una)." }
            return "Casi. Todavía puede salir una \(Canica.allCases.first { $0 != c && hay($0) > 0 }!.una)."
        case let .imposible(c): return "Casi. Quedan \(c.nombre.lowercased()): todavía puede salir una."
        case let .masProbable(c):
            let otra = Canica.allCases.filter { $0 != c }.max { hay($0) < hay($1) }!
            return "Casi. De \(c.nombre.lowercased()) hay \(hay(c)), y de \(otra.nombre.lowercased()), \(hay(otra))."
        case let .iguales(c, d): return hay(c) == 0 && hay(d) == 0 ? "Casi. Mete de las dos." : "Casi. Hay \(hay(c)) y \(hay(d)): no son las mismas."
        }
    }

    /// La bolsa más chica que cumple.
    var solucion: [Int] {
        var mejor: [Int] = []
        for r in 0...Self.maximo { for a in 0...Self.maximo { for b in 0...Self.maximo {
            let esta = [r, a, b]
            if sirve(esta), esta != inicio, mejor.isEmpty || esta.reduce(0, +) < mejor.reduce(0, +) { mejor = esta }
        } } }
        return mejor
    }
}

/// Pasar cubos de las torres altas a las bajas hasta que midan igual: esa altura es la media.
struct Torres {
    let alturas: [Int]
    init(_ alturas: [Int]) { self.alturas = alturas }

    var total: Int { alturas.reduce(0, +) }
    var media: Int { total / alturas.count }
    var seEmparejan: Bool { total.isMultiple(of: alturas.count) }
}

/// Subir cada barra hasta su frecuencia.
struct Columnas {
    let nombres: [String]
    let valores: [Int]
    let tope: Int

    init(_ datos: [(String, Int)], tope: Int = 8) { (nombres, valores, self.tope) = (datos.map(\.0), datos.map(\.1), tope) }
}
