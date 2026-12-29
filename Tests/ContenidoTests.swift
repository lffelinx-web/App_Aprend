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
            XCTAssertGreaterThanOrEqual(tema.clases.count, 4, tema.nombre)
            XCTAssertEqual(tema.ajustar(tema.libre), tema.libre)
        }
    }

    func testDecimales() {
        let casos: [(Double, String)] = [(1.0 / 2, "0.5"), (1.0 / 3, "0.333…"), (2.0 / 3, "0.666…"), (1.0 / 8, "0.125"), (3.0 / 5, "0.6"),
                                         (7.0 / 10, "0.7"), (1, "1"), (0, "0"), (5.0 / 3, "1.666…"), (1.0 / 7, "0.142…"), (1.0 / 20, "0.05"), (-0.5, "−0.5"), (-0.75, "−0.75"), (-1.2, "−1.2"), (-3, "−3")]
        for (x, texto) in casos { XCTAssertEqual(decimal(x), texto) }
    }

    func testMilExamenesAlAzarSonCorrectos() {
        for tema in Temario.construidos {
            for i in 0..<1000 {
                for r in [tema.examen.arma(i % 2), tema.examen.corrige(i % 2, nil)] {
                    cabe(r.ejercicio.instruccion, 45, "instrucción")
                    cabe(r.porque, 130, "porqué")
                    XCTAssertTrue(tema.clases.indices.contains(r.repaso))
                    var partida = Partida(r.ejercicio)
                    if case let .corregir(c) = r.ejercicio.tipo {
                        revisar(c)
                        XCTAssertEqual(c.dibujo != nil, i % 2 == 0, "el primero lleva dibujo y el segundo no")
                    } else {
                        let paso: Bool
                        switch r.ejercicio.tipo { case .reducir, .traducir, .balanza, .plano: paso = true; default: paso = partida.necesitaComprobar }
                        XCTAssertTrue(paso, "en el examen no se debe revelar la respuesta antes de comprobar")
                    }
                    partida.resolver()
                    XCTAssertEqual(partida.estado, .listo, r.ejercicio.instruccion)
                    XCTAssertFalse(partida.fallo, r.ejercicio.instruccion)
                }
                let p = tema.examen.explica(nil)
                cabe(p.dice, 90, "duda")
                p.opciones.forEach { cabe($0, 85, "respuesta") }
                XCTAssertEqual(Set(p.opciones).count, 3)
                XCTAssertTrue(p.opciones.indices.contains(p.correcta))
                cabe(p.porque, 130, "porqué")
                if let muestra = p.muestra { XCTAssertEqual(tema.ajustar(muestra), muestra) }
                XCTAssertTrue(tema.clases.indices.contains(p.repaso))
            }
        }
    }

    private func revisar(_ c: Correccion) {
        cabe(c.dice, 60, "lo que dice Estela")
        cabe(c.instruccionArreglo, 45, "instrucción del arreglo")
        cabe(c.guiaArreglo, 75, "guía del arreglo")
        XCTAssertEqual(Set(c.opciones).count, 3)
        c.opciones.forEach { cabe($0, 36, "error") }
        guard let d = c.dibujo, let tema = Temario.tema(d.tema) else { return }
        XCTAssertEqual(tema.ajustar(d.valores), d.valores, "el dibujo de Estela no se puede hacer")
        // El dibujo muestra lo que ella dice, no la respuesta correcta.
        if ["signos", "jerarquia", "algebra"].contains(d.tema) { XCTAssertTrue(c.dice.hasSuffix("salió \(num(Int(tema.resultado(d.valores)))).")) }
        switch c.arreglo {
        case let .elevador(e): XCTAssertNotEqual(tema.resultado(d.valores), Double(e.meta))
        case let .jarra(j): XCTAssertFalse(igual(tema.resultado(d.valores), j.nivel))
        case let .reducir(r): XCTAssertNotEqual(tema.resultado(d.valores), Double(r.expresion.valor))
        case let .mesas(m): XCTAssertNotEqual(tema.resultado(d.valores), Double(m.personas))
        case let .balanza(b):
            // La balanza de Estela se ve chueca: su número no da lo que hay del otro lado.
            XCTAssertNotEqual(d.valores[.equis], b.numero)
            XCTAssertEqual(d.valores[.total], b.derecha.fichas)
            XCTAssertTrue(c.dice.hasSuffix("𝒙 = \(d.valores[.equis]!)."))
        case let .barra(b):
            XCTAssertNotEqual(d.valores[.pintadas], b.meta)
            XCTAssertTrue(c.dice.hasSuffix("$\(num(Int(tema.resultado(d.valores))))."))
        case let .recta(r): XCTAssertEqual([d.valores[.sube], d.valores[.empieza]], [r.empieza, r.sube])
        case let .plano(p): XCTAssertNotEqual(Punto(d.valores[.puntoX]!, d.valores[.puntoY]!), p.puntos[0])
        default: XCTFail("con dibujo se arregla tocando")
        }
    }

    func testCorregirPideElErrorYLuegoElArreglo() {
        for tema in Temario.construidos {
            let r = tema.examen.corrige(1, nil)
            guard case let .corregir(c) = r.ejercicio.tipo else { return XCTFail() }
            var p = Partida(r.ejercicio)
            p.elegir((c.correcta + 1) % 3)
            XCTAssertEqual(p.estado, .casi)
            XCTAssertTrue(p.fallo)
            p.elegir(c.correcta)
            XCTAssertEqual(p.estado, .jugando, "falta arreglarlo")
            XCTAssertEqual(p.instruccion, c.instruccionArreglo)
            XCTAssertTrue(p.necesitaComprobar)
        }
        XCTAssertTrue(Temario.construidos.allSatisfy { tema in
            tema.clases.last!.ejercicios.contains { if case .corregir(let c) = $0.tipo { revisar(c); return true } else { return false } }
        }, "se practica en clase antes del examen")
    }

    /// Con ciertos números, dos explicaciones distintas dan el mismo resultado y las dos serían ciertas.
    func testElErrorDeEstelaTieneUnaSolaExplicacion() {
        // Recibe los números de lo que dice Estela, en orden, y calcula lo que daría cada una de las otras opciones.
        let otras: [String: ([Int]) -> [Int]] = [
            "repartir": { n in [n[2] % n[0] == 0 ? n[2] / n[0] : -1, (n[2] + n[1]) / n[0]] },
            "sumo": { n in [n[2] - n[1]] },
            "division": { n in [n[1] - n[0], n[1]] },
            "negativa": { n in [n[0] + n[1], n[1]] },
            "alreves": { n in [n[0] + n[1], n[0] + 1] },
            "restar": { n in [n[0] + n[1] * n[2]] },
            "empate": { n in [n[0] - n[1] * n[2]] },
            "fijo": { n in [n[1] * (n[0] + 10) / 100] },
            "parte": { n in [n[1] % n[0] == 0 ? n[1] / n[0] : -1] },
            "signo": { n in [n[0] + n[1]] },
        ]
        var vistas: Set<String> = []
        for tema in Temario.construidos {
            for i in 0..<2000 {
                let r = tema.examen.corrige(i % 2, nil)
                guard let calcula = otras[r.clase], case let .corregir(c) = r.ejercicio.tipo, ["ecuaciones", "graficas", "jerarquia", "proporciones", "signos"].contains(tema.id) else { continue }
                let n = c.dice.split { !$0.isNumber }.compactMap { Int($0) }
                guard n.count > 2 else { XCTFail(c.dice); continue }
                vistas.insert(r.clase)
                XCTAssertFalse(calcula(n).contains(n.last!), "dos respuestas ciertas: \(c.dice)")
            }
        }
        XCTAssertEqual(vistas, Set(otras.keys))
    }

    func testDosEjerciciosSeguidosNoSonDeLaMismaClase() {
        for tema in Temario.construidos {
            var anterior: String?
            for _ in 0..<100 {
                let r = tema.examen.corrige(1, anterior)
                XCTAssertNotEqual(r.clase, anterior)
                anterior = r.clase
            }
        }
    }

    func testTrazos() {
        XCTAssertEqual(TrazoSVG.leer("M-7 0Q-9-26 0-44l.5.5h2V3z"),
                       [.mover(-7, 0), .cuadratica(-9, -26, 0, -44), .linea(0.5, -43.5), .linea(2.5, -43.5), .linea(2.5, 3), .cerrar])
    }
}
