import XCTest
@testable import Aprend

/// Comprueba que cada tema respeta la ficha de contenido (docs/ficha-de-contenido.md)
/// con lo que comparten sus clases. Las lecciones se revisan en LeccionTests y los exámenes, en ExamenTests.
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
            for case let (e, .corregir(c)) in tema.clases.flatMap(\.ejercicios).map({ e in if case let .mira(_, t) = e.tipo { (e, t) } else { (e, e.tipo) } }) {
                revisar(c)
                var p = Partida(e)
                XCTAssertTrue(p.buscandoError, "primero se busca el error")
                p.elegir((c.correcta + 1) % 3)
                XCTAssertEqual(p.estado, .casi)
                XCTAssertTrue(p.fallo)
                p.elegir(c.correcta)
                XCTAssertEqual(p.estado, .jugando, "falta arreglarlo")
                XCTAssertFalse(p.buscandoError)
                XCTAssertEqual(p.instruccion, c.instruccionArreglo)
            }
            XCTAssertTrue(tema.clases.last!.ejercicios.contains { if case .corregir = $0.tipo { true } else { false } }, "se practica en clase antes del examen")
        }
    }

    func testEscrituraDeFracciones() {
        XCTAssertTrue("Lleva 3/4.".llevaFraccion)
        XCTAssertFalse("6 ÷ 2 = 3".llevaFraccion)
        XCTAssertTrue("6/8 = ▢/4".llevaFraccion)
        XCTAssertEqual("Lleva 2 1/4 tazas".enPalabras, ["Lleva", "2\u{A0}1/4", "tazas"])
        XCTAssertEqual("6/8 = ▢/4".enPalabras, ["6/8", "=", "▢/4"])
        XCTAssertEqual("El 20 % de 50.".enPalabras, ["El", "20\u{A0}%", "de", "50."])
        XCTAssertEqual("Son: 12 ÷ 6 = 2 y queda 2/3.".enPalabras, ["Son:", "12\u{A0}÷\u{A0}6\u{A0}=\u{A0}2", "y", "queda", "2/3."])
        XCTAssertEqual(Cuenta("7 − 9 =", -2).sinResolver, "7 − 9")
        XCTAssertEqual(Cuenta("6/8 =", 3, "/4").sinResolver, "6/8 = ▢/4")
        XCTAssertEqual(Cuenta("2(𝒙 + 3) = 2𝒙 +", 6).sinResolver, "2(𝒙 + 3) = 2𝒙 + ▢")
    }

    /// Junto a la 𝒙, multiplicar se escribe 2(5): el × se confunde con la letra.
    func testElPorNoSeMezclaConLaEquis() {
        for tema in Temario.construidos where ["algebra", "ecuaciones", "graficas"].contains(tema.id) {
            var textos: [String] = []
            for l in tema.clases {
                textos += [l.idea, l.saludo, l.promesa, l.sigue, l.apunte.descripcion, l.apunte.errorComun] + l.apunte.ideas.flatMap { [$0.titulo, $0.detalle] }
                let frases = l.pasos.flatMap(\.frases)
                textos += frases.flatMap { [$0.texto, $0.ve] }
                for t in frases.flatMap(\.trazos) + l.apunte.trazos { if case let .texto(s, _, _, _, _) = t.forma { textos.append(s) } }
                for e in l.ejercicios {
                    textos += [e.instruccion, e.guia, e.casi, e.bien]
                    if case let .elegir(o, _) = e.tipo { textos += o }
                    if case let .traducir(f) = e.tipo { textos.append(f.prueba) }
                    if case let .caja(c) = e.tipo { textos.append(c.cuenta(4)) }
                }
            }
            for p in tema.paginas { textos += [p.porque] + (p.ejemplo.pasos + p.otro.pasos).flatMap { [$0.texto, $0.cuenta ?? ""] } }
            for v in tema.evaluacion.lugares.flatMap(\.variantes) { let p = v(); textos += [p.situacion, p.porque, p.ejercicio.instruccion] }
            // Solo se queda donde Gis explica por qué ya no se escribe.
            for t in textos where !t.contains("n × ") && !t.contains("sin ×") && !t.contains("el ×") && !t.contains("El ×") {
                XCTAssertFalse(t.contains("×"), "\(tema.nombre): «\(t)»")
            }
        }
    }

    func testTrazos() {
        XCTAssertEqual(TrazoSVG.leer("M-7 0Q-9-26 0-44l.5.5h2V3z"),
                       [.mover(-7, 0), .cuadratica(-9, -26, 0, -44), .linea(0.5, -43.5), .linea(2.5, -43.5), .linea(2.5, 3), .cerrar])
    }
}
