import XCTest
@testable import Aprend

/// Comprueba que cada tema respeta la ficha de contenido (docs/ficha-de-contenido.md)
/// y que todas sus misiones y exámenes tienen solución.
final class ContenidoTests: XCTestCase {
    private func cabe(_ texto: String, _ maximo: Int, _ que: String, linea: UInt = #line) {
        XCTAssertTrue((1...maximo).contains(texto.count), "\(que): \(texto.count) de \(maximo) letras → «\(texto)»", line: linea)
    }

    /// Todas las posiciones posibles de los controles que no están fijos.
    private func combinaciones(_ tema: any Tema, _ inicio: Valores, _ fijos: Set<Clave>) -> [Valores] {
        var lista = [inicio]
        for control in tema.controles where !fijos.contains(control.clave) {
            lista = lista.flatMap { v in control.rango.map { v.merging([control.clave: $0]) { $1 } } }
        }
        return lista.filter { tema.ajustar($0) == $0 }
    }

    func testTemarioCompleto() {
        XCTAssertEqual(Temario.grados.map(\.count), [12, 12, 12])
        for tema in Temario.construidos { XCTAssertNotNil(Temario.parada(tema.id), "\(tema.nombre) no está en el camino") }
    }

    func testDecimales() {
        let casos: [(Double, String)] = [(1.0 / 2, "0.5"), (1.0 / 3, "0.333…"), (2.0 / 3, "0.666…"), (1.0 / 8, "0.125"), (3.0 / 5, "0.6"),
                                         (7.0 / 10, "0.7"), (1, "1"), (0, "0"), (5.0 / 3, "1.666…"), (1.0 / 7, "0.142…"), (1.0 / 20, "0.05")]
        for (x, texto) in casos { XCTAssertEqual(decimal(x), texto) }
    }

    func testCadaTemaRespetaLaFicha() {
        for tema in Temario.construidos {
            cabe(tema.nombre, 28, "nombre")
            cabe(tema.lema, 80, "lema")
            XCTAssertLessThanOrEqual(tema.controles.count, 3)
            XCTAssertEqual(tema.misiones.map(\.tipo), [.descubre, .descubre, .descubre, .practica, .practica, .practica, .reto])
            for m in tema.misiones {
                cabe(m.titulo, 25, "título")
                cabe(m.tarea, m.tipo == .reto ? 160 : 100, "tarea")
                cabe(m.porque, 130, "porqué")
                if let p = m.prediccion {
                    XCTAssertEqual(m.tipo, .descubre)
                    cabe(p.pregunta, 120, "pregunta")
                    cabe(p.idea, 50, "idea")
                    XCTAssertEqual(Set(p.opciones).count, 3)
                    XCTAssertTrue(p.opciones.indices.contains(p.correcta))
                    p.opciones.forEach { cabe($0, 30, "opción") }
                } else {
                    XCTAssertNotEqual(m.tipo, .descubre)
                    XCTAssertNotNil(m.meta)
                    cabe(m.pista, 75, "pista")
                    XCTAssertLessThanOrEqual(m.mitad.count, 75)
                    XCTAssertEqual(tema.misiones[m.repaso].tipo, .descubre)
                }
            }
        }
    }

    func testCadaMisionTieneSolucionYNoEmpiezaResuelta() {
        for tema in Temario.construidos {
            for m in tema.misiones {
                let todas = combinaciones(tema, m.inicio, m.fijos)
                let llegan = todas.filter { v in m.meta.map { igual(tema.resultado(v), $0) } ?? true }
                XCTAssertTrue(llegan.contains { m.listo($0, llegan) }, "\(m.titulo): sin solución")
                let resuelta = (m.meta.map { igual(tema.resultado(m.inicio), $0) } ?? true) && m.listo(m.inicio, [m.inicio])
                XCTAssertFalse(resuelta, "\(m.titulo): ya empieza resuelta")
            }
        }
    }

    func testMilExamenesAlAzarSonCorrectos() {
        for tema in Temario.construidos {
            for i in 0..<1000 {
                let a = tema.examen.arma(i % 2)
                cabe(a.titulo, 45, "título de Arma")
                cabe(a.porque, 130, "porqué")
                XCTAssertTrue(igual(tema.resultado(a.solucion), a.meta), a.titulo)
                XCTAssertFalse(igual(tema.resultado(a.inicio), a.meta), a.titulo)
                XCTAssertEqual(tema.ajustar(a.solucion), a.solucion, a.titulo)
                for clave in a.fijos { XCTAssertEqual(a.solucion[clave], a.inicio[clave]) }
                XCTAssertEqual(tema.misiones[a.repaso].tipo, .descubre)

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
                    XCTAssertEqual(tema.misiones[p.repaso].tipo, .descubre)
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
