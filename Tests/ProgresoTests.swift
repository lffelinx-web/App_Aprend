import XCTest
@testable import Aprend

final class ProgresoTests: XCTestCase {
    private let signos = Temario.parada("signos")!
    private let fracciones = Temario.parada("fracciones")!

    private func aprobar(_ id: String, en p: inout Progreso) {
        for pieza in 0..<3 { for _ in 0..<2 { p.responder(pieza: pieza, bien: true, repaso: 0, de: id) } }
    }

    func testCadaGradoEmpiezaPorSuPrimerTema() {
        let p = Progreso()
        XCTAssertEqual(p.estado(signos), .abierto)
        XCTAssertEqual(p.estado(fracciones), .cerrado)
        XCTAssertEqual(p.estado(Temario.grados[2][0]), .enPreparacion)
        XCTAssertEqual(p.estado(Temario.grados[2][1]), .cerrado)
    }

    func testTerminarLasMisionesNoAbreElSiguienteTema() {
        var p = Progreso()
        for i in 0..<7 { p.cumplir(i, de: "signos") }
        XCTAssertNil(p.siguienteMision(TemaSignos()))
        XCTAssertEqual(p.estado(fracciones), .cerrado)
    }

    func testAprobarElExamenAbreElSiguienteTema() {
        var p = Progreso()
        aprobar("signos", en: &p)
        XCTAssertEqual(p.estado(signos), .dominado)
        XCTAssertEqual(p.estado(fracciones), .abierto)
        XCTAssertEqual(p.actual(grado: 1)?.nombre, "Fracciones y decimales")
        aprobar("fracciones", en: &p)
        XCTAssertEqual(p.estado(Temario.grados[0][2]), .enPreparacion)
        XCTAssertEqual(p.dominados(grado: 1), 2)
    }

    func testFallarReiniciaSoloEsaPiezaYAnotaElRepaso() {
        var p = Progreso()
        p.responder(pieza: 0, bien: true, repaso: 0, de: "signos")
        p.responder(pieza: 1, bien: true, repaso: 0, de: "signos")
        p.responder(pieza: 1, bien: false, repaso: 2, de: "signos")
        XCTAssertEqual(p["signos"].aciertos, [1, 0, 0])
        XCTAssertEqual(p["signos"].repasar, [2])
        XCTAssertTrue(p.puedeJugar(2, de: TemaSignos()))
        XCTAssertFalse(p.puedeJugar(4, de: TemaSignos()))
        p.cumplir(2, de: "signos")
        XCTAssertEqual(p["signos"].repasar, [])
    }

    func testRepetirElExamenNoQuitaElTema() {
        var p = Progreso()
        aprobar("signos", en: &p)
        p.repetirExamen(de: "signos")
        p.responder(pieza: 0, bien: false, repaso: 1, de: "signos")
        XCTAssertEqual(p.estado(signos), .dominado)
        XCTAssertEqual(p.estado(fracciones), .abierto)
    }

    func testSeGuardaYSeRecupera() throws {
        var p = Progreso()
        p.grado = 3
        p.cumplir(1, de: "signos")
        aprobar("signos", en: &p)
        XCTAssertEqual(try JSONDecoder().decode(Progreso.self, from: JSONEncoder().encode(p)), p)
    }
}
