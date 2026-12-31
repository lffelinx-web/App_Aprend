import Foundation

extension Clave {
    static let partes = Clave("partes")
    static let llenas = Clave("llenas")
}

/// 1.º, tema 2. Experimento: una jarra de 1 litro que se parte en trozos iguales y se llena.
struct TemaFracciones: Tema {
    let id = "fracciones"
    let nombre = "Fracciones y decimales"
    let lema = "El mismo pedazo, escrito de dos formas."
    let controles = [
        Control(clave: .partes, nombre: "Partes iguales", rango: 1...10),
        Control(clave: .llenas, nombre: "Partes llenas", rango: 0...10),
    ]
    let libre = v(3, 4)

    /// v(3, 4) es 3/4
    static func v(_ llenas: Int, _ partes: Int) -> Valores { [.llenas: llenas, .partes: partes] }
    static func nivel(_ v: Valores) -> Double { Double(v[.llenas]!) / Double(v[.partes]!) }

    /// No se pueden llenar más partes de las que hay.
    func ajustar(_ v: Valores) -> Valores { Self.v(min(v[.llenas]!, v[.partes]!), v[.partes]!) }
    func rango(_ control: Control, _ v: Valores) -> ClosedRange<Int> { control.clave == .llenas ? 0...v[.partes]! : control.rango }

    func resultado(_ v: Valores) -> Double { Self.nivel(v) }
    func operacion(_ v: Valores, oculto: Bool) -> String { "\(v[.llenas]!)/\(v[.partes]!) = \(oculto ? "?" : decimal(Self.nivel(v)))" }

    let clases: [Leccion] = [Leccion.queEsUnaFraccion, Leccion.cualEsMasGrande, Leccion.valenLoMismo, Leccion.igualaLosPedazos, Leccion.comparaCualquiera,
                             Leccion.masDeUnEntero, Leccion.deMixtoAImpropia, Leccion.deImpropiaAMixto, Leccion.hazlaMasSimple, Leccion.entreQueDivido, Leccion.loQueDiceElPunto,
                             Leccion.diezOCien, Leccion.recorreElPunto, Leccion.aDecimalDividiendo, Leccion.lasQueNoTerminan, Leccion.deDecimalAFraccion, Leccion.siempreHayOtro]
    var paginas: [Pagina] { Self.cuaderno }
    let crecimientos = [2: [0, 1, 6, 8], 10: [0, 1, 3, 4, 5, 6, 7, 8, 9], 11: [0, 1, 2, 3, 6, 7, 8, 9, 10, 11, 12],
                         13: [0, 1, 4, 5, 6, 7, 8, 10, 11, 13, 14, 15, 16]]
    let misionesDeCadaClase: [Set<Int>] = [[0], [4, 5], [1, 2, 3], [6]]
    let claseDeCadaRepaso = [1, 2, 2]
}
