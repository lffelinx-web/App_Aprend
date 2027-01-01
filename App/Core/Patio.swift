/// Un patio que se cubre con losetas de 1 metro y se rodea con listón. Se agranda jalando su esquina.
struct Patio {
    static let bases = 1...8
    static let alturas = 1...6

    /// Losetas que debe llevar: su área.
    let losetas: Int
    /// Metros de listón que debe llevar: su perímetro. Sin esto, sirve cualquier patio con esas losetas.
    var liston: Int?

    static func area(_ base: Int, _ altura: Int) -> Int { base * altura }
    static func perimetro(_ base: Int, _ altura: Int) -> Int { 2 * (base + altura) }

    func sirve(_ base: Int, _ altura: Int) -> Bool { Self.area(base, altura) == losetas && (liston.map { $0 == Self.perimetro(base, altura) } ?? true) }

    /// Todos los patios que cumplen.
    var soluciones: [(base: Int, altura: Int)] { Self.bases.flatMap { b in Self.alturas.filter { sirve(b, $0) }.map { (b, $0) } } }

    /// Lo que dice Gis si no es: cuenta lo que lleva, fila por fila.
    func pista(_ base: Int, _ altura: Int) -> String {
        let area = Self.area(base, altura)
        guard area == losetas else { return "Casi. Llevas \(altura) \(altura == 1 ? "fila" : "filas") de \(base): \(area) \(area == 1 ? "loseta" : "losetas")." }
        return "Casi. Las losetas están bien, pero el listón mide \(Self.perimetro(base, altura)) m."
    }
}
