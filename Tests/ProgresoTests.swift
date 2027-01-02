import XCTest
@testable import Aprend

final class ProgresoTests: XCTestCase {
    private let signos = Temario.parada("signos")!
    private let fracciones = Temario.parada("fracciones")!

    private func aprobar(_ id: String, en p: inout Progreso) {
        p.empezarExamen(de: id, cola: Array(0..<Evaluacion.cuantas))
        for _ in 0..<Evaluacion.cuantas { p.contestar(bien: true, clase: 0, de: id) }
    }

    func testCadaGradoEmpiezaPorSuPrimerTema() {
        let p = Progreso()
        XCTAssertEqual(p.estado(signos), .abierto)
        XCTAssertEqual(p.estado(fracciones), .cerrado)
        XCTAssertEqual(p.estado(Temario.grados[2][0]), .enPreparacion)
        XCTAssertEqual(p.estado(Temario.grados[2][1]), .cerrado)
    }

    func testTerminarLasClasesNoAbreElSiguienteTema() {
        var p = Progreso()
        for i in TemaSignos().clases.indices { p.terminar(i, de: "signos") }
        XCTAssertNil(p.siguienteClase(TemaSignos()))
        XCTAssertEqual(p.estado(fracciones), .cerrado)
    }

    func testAprobarElExamenAbreElSiguienteTema() {
        var p = Progreso()
        aprobar("signos", en: &p)
        XCTAssertEqual(p.estado(signos), .dominado)
        XCTAssertEqual(p.estado(fracciones), .abierto)
        XCTAssertEqual(p.actual(grado: 1)?.nombre, "Fracciones y decimales")
        // 1.º ya está completo: al aprobar sus 12 temas no queda ninguno. En 2.º todavía se están preparando.
        let listos = Temario.grados[0].compactMap(\.tema)
        XCTAssertEqual(listos.count, 12)
        listos.dropFirst().forEach { aprobar($0.id, en: &p) }
        XCTAssertEqual(p.dominados(grado: 1), 12)
        XCTAssertNil(p.actual(grado: 1))
        XCTAssertEqual(p.estado(Temario.grados[1][0]), .enPreparacion)
    }

    private func fallar(_ clase: Int, de id: String, en p: inout Progreso) {
        p.empezarExamen(de: id, cola: Array(0..<Evaluacion.cuantas))
        p.contestar(bien: false, clase: clase, de: id)
    }

    func testFallarAnotaElRepaso() {
        var p = Progreso()
        fallar(2, de: "signos", en: &p)
        XCTAssertEqual(p["signos"].repasar, [2])
        XCTAssertTrue(p.puedeAbrir(2, de: TemaSignos()))
        XCTAssertFalse(p.puedeAbrir(3, de: TemaSignos()))
        p.terminar(2, de: "signos")
        XCTAssertEqual(p["signos"].repasar, [])
    }

    func testRepetirElExamenNoQuitaElTema() {
        var p = Progreso()
        aprobar("signos", en: &p)
        fallar(1, de: "signos", en: &p)
        XCTAssertEqual(p.estado(signos), .dominado)
        XCTAssertEqual(p.estado(fracciones), .abierto)
    }

    func testSeGuardaYSeRecupera() throws {
        var p = Progreso()
        p.grado = 3
        p.terminar(1, de: "signos")
        aprobar("signos", en: &p)
        XCTAssertEqual(try JSONDecoder().decode(Progreso.self, from: JSONEncoder().encode(p)), p)
    }

    /// Lo que guardaban las versiones 0.1 y 0.2, con temas de 7 misiones.
    func testConservaElAvanceDeLasVersionesAnteriores() throws {
        let anterior = #"{"grado":1,"temas":{"signos":{"hechas":[0,1,2,3,4,5,6],"aciertos":[2,2,2],"aprobado":true,"repasar":[]},"fracciones":{"hechas":[0,1,2],"aciertos":[1,0,0],"aprobado":false,"repasar":[0,1]}}}"#
        let p = try JSONDecoder().decode(Progreso.self, from: Data(anterior.utf8))
        XCTAssertEqual(p["signos"].hechas, [0, 3, 5, 10])
        XCTAssertEqual(p.estado(signos), .dominado)
        XCTAssertEqual(p.estado(fracciones), .abierto)
        XCTAssertEqual(p["fracciones"].hechas, [0])
        XCTAssertEqual(p["fracciones"].repasar, [1, 13])
        XCTAssertEqual(try JSONDecoder().decode(Progreso.self, from: JSONEncoder().encode(p)), p, "no se convierte dos veces")
    }

    /// Fracciones pasó de 4 a 9 clases en la 0.5.
    func testAlCrecerUnTemaSeConservaElAvance() throws {
        let anterior = #"{"grado":1,"temas":{"fracciones":{"hechas":[0,1,2,3],"aciertos":[2,2,2],"aprobado":true,"repasar":[3],"formato":2},"algebra":{"hechas":[0,1],"aciertos":[0,0,0],"aprobado":false,"repasar":[1],"formato":2}}}"#
        let p = try JSONDecoder().decode(Progreso.self, from: Data(anterior.utf8))
        XCTAssertTrue(p["fracciones"].aprobado, "no hay que repetir el examen")
        XCTAssertEqual(p["fracciones"].hechas, [0, 1, 13, 15])
        XCTAssertEqual(p["fracciones"].repasar, [15])
        XCTAssertTrue((0..<13).allSatisfy { p.puedeAbrir($0, de: TemaFracciones()) }, "las clases nuevas quedan abiertas")
        XCTAssertEqual(p["algebra"].hechas, [0, 2])
        XCTAssertEqual(p["algebra"].repasar, [2])
    }

    /// Números con signo pasó de 4 a 10 clases en la 0.6. Lo de Fracciones ya venía convertido.
    func testLosDemasTemasTambienCrecen() throws {
        let anterior = #"{"grado":1,"temas":{"signos":{"hechas":[0,1,2,3],"aciertos":[2,2,2],"aprobado":true,"repasar":[2],"formato":3},"fracciones":{"hechas":[0,1,2,8],"aciertos":[0,0,0],"aprobado":false,"repasar":[8],"formato":3},"jerarquia":{"hechas":[0,1,2,3],"aciertos":[2,2,2],"aprobado":true,"repasar":[2],"formato":4},"sucesiones":{"hechas":[0,1,2],"aciertos":[0,0,0],"aprobado":false,"repasar":[3],"formato":5}}}"#
        let p = try JSONDecoder().decode(Progreso.self, from: Data(anterior.utf8))
        XCTAssertEqual(p["signos"].hechas, [0, 3, 5, 10])
        XCTAssertEqual(p["signos"].repasar, [5])
        XCTAssertTrue((0..<10).allSatisfy { p.puedeAbrir($0, de: TemaSignos()) }, "las clases nuevas quedan abiertas")
        XCTAssertEqual(p["fracciones"].hechas, [0, 1, 5, 15])
        XCTAssertEqual(p["jerarquia"].hechas, [0, 2, 4, 7])
        XCTAssertEqual(p["jerarquia"].repasar, [4])
        XCTAssertTrue(p["jerarquia"].aprobado)
        XCTAssertEqual(p["sucesiones"].hechas, [0, 1, 4])
        XCTAssertEqual(p["sucesiones"].repasar, [8])
        XCTAssertEqual(p.siguienteClase(TemaSucesiones()), 2, "sigue la clase nueva")
        XCTAssertEqual(p["fracciones"].repasar, [15])
        XCTAssertEqual(try JSONDecoder().decode(Progreso.self, from: JSONEncoder().encode(p)), p)
    }

    /// «Más de un entero» se partió en tres en la 0.9: lo hecho en la 0.8 sigue hecho y lo nuevo queda por tomar.
    func testPartirUnaClaseConservaElAvance() throws {
        func leer(_ hechas: String, repasar: String = "") throws -> Progreso {
            try JSONDecoder().decode(Progreso.self, from: Data("{\"grado\":1,\"temas\":{\"fracciones\":{\"hechas\":[\(hechas)],\"aprobado\":false,\"repasar\":[\(repasar)],\"formato\":11}}}".utf8))
        }
        let aMedias = try leer("0,1,2,3")
        XCTAssertEqual(aMedias["fracciones"].hechas, [0, 1, 4, 5])
        XCTAssertEqual(aMedias.siguienteClase(TemaFracciones()), 2, "sigue la clase nueva")
        let todas = try leer("0,1,2,3,4,5,6,7,8,9,10", repasar: "4")
        XCTAssertEqual(todas["fracciones"].hechas, Set(0...16).subtracting([2, 3, 6, 7, 9, 12]))
        XCTAssertEqual(todas["fracciones"].repasar, [8], "«Hazla más simple» cambió de lugar")
    }

    /// Cuatro clases de Fracciones se partieron en la 0.11: quien ya pasó el examen no lo repite, y las clases nuevas quedan por tomar.
    func testFraccionesMasCortasConservanElAvance() throws {
        let p = try JSONDecoder().decode(Progreso.self, from: Data(#"{"grado":1,"temas":{"fracciones":{"hechas":[0,1,2,3,4,5,6,7,8,9,10,11,12],"aprobado":true,"repasar":[2,8],"formato":13}}}"#.utf8))
        XCTAssertTrue(p["fracciones"].aprobado)
        XCTAssertEqual(Set(TemaFracciones().clases.indices).subtracting(p["fracciones"].hechas).map { TemaFracciones().clases[$0].titulo }.sorted(), ["Iguala los pedazos", "Recorre el punto", "Valen lo mismo", "¿Entre qué divido?"])
        XCTAssertEqual(Set(p["fracciones"].repasar.map { TemaFracciones().clases[$0].titulo }), ["Compara cualquier par", "A decimal, con 10 o 100"])
    }

    /// «Repartir el ×» se partió en dos en la 0.10: la primera mitad queda por tomar y nadie repite la segunda.
    func testRepartirElPorConservaSuAvance() throws {
        let p = try JSONDecoder().decode(Progreso.self, from: Data(#"{"grado":1,"temas":{"jerarquia":{"hechas":[0,1,2,3,4,5,6,7,8,9],"aprobado":true,"repasar":[9],"formato":12},"fracciones":{"hechas":[4,12],"aprobado":false,"repasar":[],"formato":12}}}"#.utf8))
        XCTAssertEqual(p["jerarquia"].hechas, Set(0...10).subtracting([9]))
        XCTAssertEqual(p["jerarquia"].repasar, [10])
        XCTAssertTrue(p["jerarquia"].aprobado)
        XCTAssertEqual(p["fracciones"].hechas, [6, 16], "los demás temas siguen su propio camino")
    }

    /// Quien tenía todo dominado en la 0.5 no pierde nada: ni exámenes ni clases.
    func testTodosLosTemasCrecenSinPerderNada() throws {
        let ids = Temario.construidos.map(\.id)
        let temas = ids.map { "\"\($0)\":{\"hechas\":[0,1,2,3],\"aciertos\":[2,2,2],\"aprobado\":true,\"repasar\":[3],\"formato\":3}" }.joined(separator: ",")
        let p = try JSONDecoder().decode(Progreso.self, from: Data("{\"grado\":1,\"temas\":{\(temas)}}".utf8))
        for tema in Temario.construidos {
            XCTAssertTrue(p[tema.id].aprobado, tema.id)
            XCTAssertEqual(p[tema.id].hechas.count, 4, "\(tema.id): se perdió una clase")
            XCTAssertTrue(p[tema.id].hechas.union(p[tema.id].repasar).allSatisfy(tema.clases.indices.contains), tema.id)
            for lugares in tema.crecimientos.values { XCTAssertEqual(Set(lugares).count, lugares.count, "dos clases no pueden caer en el mismo lugar") }
        }
    }

    func testElInicioCuentaClasesYRecomiendaElPrimerRepaso() {
        var p = Progreso()
        XCTAssertEqual(p.clasesHechas(grado: 1), 0)
        XCTAssertTrue(p.repasos.isEmpty)
        (0..<3).forEach { p.terminar($0, de: "signos") }
        p.terminar(0, de: "fracciones")
        XCTAssertEqual(p.clasesHechas(grado: 1), 4)
        XCTAssertEqual(p.clasesHechas(grado: 2), 0)
        fallar(1, de: "fracciones", en: &p)
        fallar(2, de: "signos", en: &p)
        XCTAssertEqual(p.repasos.map(\.tema.id), ["signos", "fracciones"])
        XCTAssertEqual(p.repasos.first?.clase, 2)
    }

    // MARK: Práctica

    func testSinClasesNoHayPractica() {
        XCTAssertTrue(Practica.retos(Progreso()).isEmpty)
    }

    /// Solo salen ejercicios de clases terminadas, completos y sin repetirse.
    func testLaPracticaSoloUsaClasesTerminadas() {
        for hechas in [1, 2, 7] {
            var p = Progreso()
            (0..<hechas).forEach { p.terminar($0, de: "signos") }
            for _ in 0..<50 {
                let retos = Practica.retos(p)
                XCTAssertEqual(retos.count, Practica.cuantos)
                XCTAssertTrue(retos.allSatisfy { $0.tema.id == "signos" && $0.clase < hechas && $0.leccion.ejercicios.indices.contains($0.ejercicio) })
                XCTAssertEqual(Set(retos.map { [$0.clase, $0.ejercicio] }).count, retos.count, "no se repite un ejercicio")
                if hechas == 7 { XCTAssertEqual(Set(retos.map(\.clase)).count, retos.count, "cada uno de una clase distinta") }
            }
        }
    }

    /// Con varias clases para escoger, nadie empieza con un «Ahora con…».
    func testLaPracticaPrefiereEjerciciosQueSeEntiendenSolos() {
        var p = Progreso()
        for tema in Temario.construidos { tema.clases.indices.forEach { p.terminar($0, de: tema.id) } }
        for _ in 0..<50 { XCTAssertFalse(Practica.retos(p).contains { $0.leccion.ejercicios[$0.ejercicio].continua }) }
        for l in Temario.construidos.flatMap(\.clases) { XCTAssertTrue(l.ejercicios.contains { !$0.continua }, l.titulo) }
    }

    func testLaPracticaIncluyeLoQueCostoTrabajo() {
        var p = Progreso()
        for tema in Temario.construidos { tema.clases.indices.forEach { p.terminar($0, de: tema.id) } }
        [1, 3, 5].forEach { fallar($0, de: "fracciones", en: &p) }
        for _ in 0..<50 {
            let deRepaso = Practica.retos(p).filter { $0.tema.id == "fracciones" && [1, 3, 5].contains($0.clase) }
            XCTAssertEqual(deRepaso.count, Practica.deRepaso)
        }
    }
}
