import XCTest
@testable import Aprend

final class LeccionTests: XCTestCase {
    private var lecciones: [(tema: any Tema, mision: Int, leccion: Leccion)] {
        Temario.construidos.flatMap { tema in tema.lecciones.map { (tema, $0.key, $0.value) } }
    }

    private func cabe(_ texto: String, _ maximo: Int, _ que: String) {
        XCTAssertTrue((1...maximo).contains(texto.count), "\(que): \(texto.count) de \(maximo) letras → «\(texto)»")
    }

    func testCadaLeccionSustituyeUnaMisionDeDescubrir() {
        XCTAssertFalse(lecciones.isEmpty)
        for (tema, mision, leccion) in lecciones {
            XCTAssertEqual(tema.misiones[mision].tipo, .descubre)
            XCTAssertEqual(tema.misiones[mision].titulo, leccion.titulo)
        }
    }

    func testLosTextosCabenEnLaPantalla() {
        for (_, _, l) in lecciones {
            cabe(l.saludo, 70, "saludo")
            cabe(l.promesa, 80, "promesa")
            for p in l.pasos {
                cabe(p.subtitulo, 90, "subtítulo")
                XCTAssertFalse(p.descripcion.isEmpty)
                if let t = p.toque {
                    cabe(t.bien, 90, "toque bien")
                    cabe(t.casi, 90, "toque casi")
                }
            }
            for e in l.ejercicios {
                cabe(e.instruccion, 45, "instrucción")
                [e.guia, e.casi, e.bien].forEach { cabe($0, 75, "mensaje de Gis") }
            }
            l.apunte.ideas.forEach { cabe($0.titulo, 50, "idea") }
        }
    }

    func testElPizarronCabeYTerminaPronto() {
        for (_, _, l) in lecciones {
            for p in l.pasos {
                XCTAssertLessThanOrEqual(p.trazos.map(\.fin).max()!, 6.5, p.subtitulo)
                for t in p.trazos {
                    switch t.forma {
                    case let .texto(_, x, y, _, _):
                        XCTAssertTrue((0...342).contains(x) && (0...410).contains(y))
                    case let .linea(svg, _), let .puntos(svg), let .relleno(svg):
                        XCTAssertGreaterThan(TrazoSVG.leer(svg).count, 1, svg)
                    }
                }
                if let toque = p.toque {
                    XCTAssertTrue(toque.lugares.indices.contains(toque.correcto))
                    XCTAssertTrue(toque.lugares.allSatisfy { (26...316).contains($0.x) && (26...384).contains($0.y) })
                }
            }
        }
    }

    func testLosEjerciciosTienenSolucion() {
        for (_, _, l) in lecciones {
            XCTAssertEqual(l.ejercicios.count, 5)
            for e in l.ejercicios {
                switch e.tipo {
                case let .elevador(inicio, meta, rango, sube, _):
                    XCTAssertTrue(rango.contains(inicio) && rango.contains(meta) && rango.contains(-1) && rango.contains(0), e.instruccion)
                    XCTAssertEqual(meta > inicio, sube, e.instruccion)
                case let .ordenar(numeros):
                    XCTAssertEqual(Set(numeros).count, numeros.count)
                    XCTAssertNotEqual(numeros, numeros.sorted(), "ya viene ordenado")
                case let .comparar(pares):
                    XCTAssertFalse(pares.isEmpty)
                }
            }
        }
    }
}
