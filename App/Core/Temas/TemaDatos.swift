import Foundation

extension Clave {
    static let rosas = Clave("rosas")
    static let amarillas = Clave("amarillas")
}

/// 1.º, tema 12. Experimento: una bolsa con canicas. Se saca una sin ver, se anota y se regresa.
struct TemaDatos: Tema {
    let id = "datos"
    let nombre = "Datos y azar"
    let lema = "Cuenta, grafica y descubre qué es más probable con una bolsa de canicas."
    let controles = [
        Control(clave: .rosas, nombre: "Rosas", rango: 1...6),
        Control(clave: .amarillas, nombre: "Amarillas", rango: 0...6),
    ]
    let libre = [Clave.rosas: 3, .amarillas: 2]

    /// Qué parte de la bolsa es rosa.
    func resultado(_ v: Valores) -> Double { Double(v[.rosas]!) / Double(v[.rosas]! + v[.amarillas]!) }
    func operacion(_ v: Valores, oculto: Bool) -> String { "Rosas" + (oculto ? "" : ": \(v[.rosas]!) de \(v[.rosas]! + v[.amarillas]!)") }

    let clases: [Leccion] = [Leccion.cuentaYAnota, Leccion.queParteEs, Leccion.graficasDeBarras, Leccion.graficasDePastel, Leccion.cualGrafica,
                              Leccion.laModa, Leccion.laMedia, Leccion.laMediana, Leccion.dosEnMedio, Leccion.elRango, Leccion.cualUso,
                              Leccion.seguroOImposible, Leccion.masProbable, Leccion.todoLoQuePuedeSalir, Leccion.cuentaSinLista, Leccion.pruebalo]
    var paginas: [Pagina] { Self.cuaderno }
    let misionesDeCadaClase: [Set<Int>] = []
    let claseDeCadaRepaso: [Int] = []
}
