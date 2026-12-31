import Foundation

extension Clave {
    static let mesas = Clave("mesas")
    static let tamano = Clave("tamano")
    static let juntas = Clave("juntas")
}

/// 1.º, tema 4. Experimento: mesas de una fiesta que se juntan en fila.
struct TemaSucesiones: Tema {
    let id = "sucesiones"
    let nombre = "Sucesiones"
    let lema = "Junta mesas, cuenta sillas y descubre la regla."
    let controles = [
        Control(clave: .mesas, nombre: "Mesas", rango: 1...Mesas.maximo),
        Control(clave: .tamano, nombre: "Tamaño", rango: 0...1, opciones: ["Mesa chica", "Mesa larga"]),
        Control(clave: .juntas, nombre: "Cómo están", rango: 0...1, opciones: ["Juntas", "Separadas"]),
    ]
    let libre = v(3)

    static func v(_ mesas: Int, larga: Bool = false, separadas: Bool = false) -> Valores { [.mesas: mesas, .tamano: larga ? 1 : 0, .juntas: separadas ? 1 : 0] }
    static func sillas(_ v: Valores) -> Int { Mesas.sillas(v[.mesas]!, larga: v[.tamano] == 1, separadas: v[.juntas] == 1) }

    func resultado(_ v: Valores) -> Double { Double(Self.sillas(v)) }
    func operacion(_ v: Valores, oculto: Bool) -> String {
        let n = v[.mesas]!, porMesa = v[.tamano] == 1 ? 4 : 2
        return "\(v[.juntas] == 1 ? "\(n) × \(porMesa + 2)" : "\(n) × \(porMesa) + 2") = \(oculto ? "?" : num(Self.sillas(v)))"
    }

    let clases: [Leccion] = [Leccion.deCuantoEnCuanto, Leccion.laTabla, Leccion.delMasAlPor, Leccion.elLugarCero, Leccion.laRegla, Leccion.conPalitos, Leccion.reglasQueRestan, Leccion.listasQueBajan, Leccion.laReglaConN, Leccion.estaEnLaLista]
    var paginas: [Pagina] { Self.cuaderno }
    let crecimientos = [5: [0, 1, 3, 7], 12: [0, 1, 2, 4, 5, 6, 7, 8, 9]]
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []
}
