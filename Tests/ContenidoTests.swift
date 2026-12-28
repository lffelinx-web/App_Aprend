import XCTest
@testable import Aprend

/// Comprueba que cada tema respeta la ficha de contenido (docs/ficha-de-contenido.md)
/// y que sus exámenes tienen solución. Las clases se revisan en LeccionTests.
final class ContenidoTests: XCTestCase {
    private func cabe(_ texto: String, _ maximo: Int, _ que: String, linea: UInt = #line) {
        XCTAssertTrue((1...maximo).contains(texto.count), "\(que): \(texto.count) de \(maximo) letras → «\(texto)»", line: linea)
    }

    func testTemarioCompleto() {
        XCTAssertEqual(Temario.grados.map(\.count), [12, 12, 12])
        for tema in Temario.construidos {
            XCTAssertNotNil(Temario.parada(tema.id), "\(tema.nombre) no está en el camino")
            cabe(tema.nombre, 28, "nombre")
            cabe(tema.lema, 80, "lema")
            XCTAssertEqual(tema.clases.count, 4, tema.nombre)
            XCTAssertEqual(tema.ajustar(tema.libre), tema.libre)
        }
    }

    func testDecimales() {
        let casos: [(Double, String)] = [(1.0 / 2, "0.5"), (1.0 / 3, "0.333…"), (2.0 / 3, "0.666…"), (1.0 / 8, "0.125"), (3.0 / 5, "0.6"),
                                         (7.0 / 10, "0.7"), (1, "1"), (0, "0"), (5.0 / 3, "1.666…"), (1.0 / 7, "0.142…"), (1.0 / 20, "0.05")]
        for (x, texto) in casos { XCTAssertEqual(decimal(x), texto) }
    }

    func testMilExamenesAlAzarSonCorrectos() {
        for tema in Temario.construidos {
            for i in 0..<1000 {
                let a = tema.examen.arma(i % 2)
                cabe(a.ejercicio.instruccion, 45, "instrucción de Arma")
                cabe(a.porque, 130, "porqué")
                XCTAssertTrue(tema.clases.indices.contains(a.repaso))
                var partida = Partida(a.ejercicio)
                XCTAssertTrue(partida.necesitaComprobar, "en el examen no se debe revelar la respuesta antes de comprobar")
                partida.resolver()
                XCTAssertEqual(partida.estado, .listo, a.ejercicio.instruccion)
                XCTAssertFalse(partida.fallo, a.ejercicio.instruccion)

                let detecta = tema.examen.detecta(nil), explica = tema.examen.explica(nil)
                detecta.opciones.forEach { cabe($0, 45, "paso") }
                explica.opciones.forEach { cabe($0, 85, "respuesta") }
                if case .duda(let dice) = explica.enunciado { cabe(dice, 90, "duda") } else { XCTFail("Explica debe ser una duda") }
                guard case .error = detecta.enunciado else { return XCTFail("Detecta debe ser un error") }
                for p in [detecta, explica] {
                    XCTAssertEqual(Set(p.opciones).count, 3)
                    XCTAssertTrue(p.opciones.indices.contains(p.correcta))
                    cabe(p.porque, 130, "porqué")
                    XCTAssertEqual(tema.ajustar(p.muestra), p.muestra)
                    XCTAssertTrue(tema.clases.indices.contains(p.repaso))
                }
            }
        }
    }

    func testDosEjerciciosSeguidosNoSonDeLaMismaClase() {
        for tema in Temario.construidos {
            var anterior: String?
            for _ in 0..<100 {
                let p = tema.examen.detecta(anterior)
                XCTAssertNotEqual(p.clase, anterior)
                anterior = p.clase
            }
        }
    }

    func testTrazos() {
        XCTAssertEqual(TrazoSVG.leer("M-7 0Q-9-26 0-44l.5.5h2V3z"),
                       [.mover(-7, 0), .cuadratica(-9, -26, 0, -44), .linea(0.5, -43.5), .linea(2.5, -43.5), .linea(2.5, 3), .cerrar])
    }
}
