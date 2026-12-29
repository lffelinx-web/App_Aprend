import XCTest
@testable import Aprend

/// Las reglas de los ejercicios de Operaciones, Sucesiones y Álgebra.
final class ExperimentosTests: XCTestCase {
    private func jugar(_ tipo: Ejercicio.Tipo) -> Partida { Partida(Ejercicio(instruccion: "x", tipo: tipo, guia: "guia", casi: "casi", bien: "bien")) }

    func testValorDeLasExpresiones() {
        let casos = [("2 + 3 × 4", 14), ("(2 + 3) × 4", 20), ("20 − 2 × 6", 8), ("10 + 12 ÷ 3", 14), ("10 − 4 + 3", 9), ("12 ÷ 3 × 2", 8), ("12 − (1 + 2) × 3", 3),
                     ("20 ÷ (2 + 3) + 1", 5), ("2 × 5 + 3 × 4", 22), ("3 × (8 − 2)", 18), ("20 − (3 + 2) × 2", 10), ("7", 7)]
        for (texto, valor) in casos {
            XCTAssertEqual(Expresion(texto).texto, texto)
            XCTAssertEqual(Expresion(texto).valor, valor, texto)
        }
    }

    /// Cualquier signo que se acepte debe conservar el resultado.
    func testNingunSignoAceptadoCambiaElResultado() {
        for a in 1...6 { for b in 1...6 { for c in 1...6 {
            for texto in ["\(a) + \(b) × \(c)", "(\(a) + \(b)) × \(c)", "\(a + b) − \(b) + \(c)", "\(a) + \(b) + \(c)", "\(a * b) ÷ \(b) × \(c)", "\(a) × \(b) + \(c) × 2", "\(a) + \(b + c) − \(c)", "\(a) × (\(b + c) − \(c)) + 1"] {
                let e = Expresion(texto)
                for i in e.fichas.indices where e.puede(i) { XCTAssertEqual(e.aplicar(i).valor, e.valor, "\(texto) por el signo \(i)") }
            }
        } } }
    }

    func testElOrdenEquivocadoNoAvanza() {
        var p = jugar(.reducir(Reduccion("2 + 3 × 4")))
        p.operar(1)
        XCTAssertEqual(p.estado, .casi)
        XCTAssertEqual(p.expresion?.texto, "2 + 3 × 4")
        p.operar(3)
        XCTAssertEqual(p.expresion?.texto, "2 + 12")
        p.operar(1)
        XCTAssertEqual(p.estado, .listo)
        XCTAssertEqual(p.renglones.map(\.texto), ["2 + 3 × 4", "2 + 12"])
        XCTAssertFalse(Expresion("10 − 4 + 3").puede(3), "empatan: primero la resta")
        XCTAssertTrue(Expresion("2 × 5 + 3 × 4").puede(5), "se puede empezar por cualquiera de los dos paquetes")
    }

    func testMesasReglaYCaja() {
        XCTAssertEqual((1...4).map { Mesas.sillas($0, larga: false) }, [4, 6, 8, 10])
        XCTAssertEqual((1...3).map { Mesas.sillas($0, larga: true) }, [6, 10, 14])
        XCTAssertEqual(Mesas.sillas(3, larga: false, separadas: true), 12)
        var p = jugar(.mesas(Mesas(mesas: 3)))
        XCTAssertFalse(p.puedeComprobar)
        p.girar(0, 1)
        p.comprobar()
        XCTAssertEqual(p.estado, .casi)
        p.girar(0, 1)
        p.comprobar()
        XCTAssertEqual(p.estado, .listo)
        p.girar(0, 1)
        XCTAssertEqual(p.perillas, [3], "al terminar ya no se mueve")
        XCTAssertEqual(Regla(por: 3, mas: 2).lista, [5, 8, 11, 14])
        XCTAssertEqual(Regla(por: 3, mas: -1).lista, [2, 5, 8, 11])
        XCTAssertEqual(Regla(por: 3, mas: -1).texto, "lugar × 3 − 1")
        XCTAssertEqual(Regla(por: 7, mas: 0).texto, "lugar × 7")
        XCTAssertEqual(Recta(sube: -2, empieza: 8).texto, "y = −2𝒙 + 8")
        XCTAssertEqual(Recta(sube: -1, empieza: 6).texto, "y = −𝒙 + 6")
        XCTAssertEqual(Recta(sube: -2, empieza: 8).puntos.count, 5)
        XCTAssertEqual(Caja(veces: 2, mas: 3, meta: 13).numero, 5)
        XCTAssertEqual(Caja(veces: 2, mas: 3, meta: 13).cuenta(4), "2 × 4 + 3 = 11")
    }

    func testTraducirPideLosSimbolosEnOrden() {
        var p = jugar(.traducir(Traduccion(["El doble de", "un número"], [("2", 0), (equis, 1)], otras: ["3"], prueba: "")))
        p.ficha(equis)
        XCTAssertEqual(p.estado, .casi)
        p.ficha("2")
        p.ficha(equis)
        XCTAssertEqual(p.estado, .listo)
        XCTAssertTrue(p.fallo)
    }

    func testBalanza() {
        let b = Balanza(cajas: 3, fichas: 1, igualA: 7, cajasDerecha: 1)
        XCTAssertEqual(b.texto, "3𝒙 + 1 = 𝒙 + 7")
        XCTAssertEqual(b.numero, 3)
        XCTAssertNil(b.hacer(.repartir(2)), "3 cajas no se reparten entre 2")
        XCTAssertEqual(b.hacer(.caja)?.texto, "2𝒙 + 1 = 7")
        // Repartir antes de quitar también se vale si sale exacto.
        XCTAssertEqual(Balanza(cajas: 2, fichas: 4, igualA: 10).hacer(.repartir(2))?.texto, "𝒙 + 2 = 5")

        var p = jugar(.balanza(Balanza(cajas: 1, fichas: 2, igualA: 6)))
        p.pesar(.soloIzquierda)
        XCTAssertTrue(p.volcada)
        XCTAssertEqual(p.estado, .casi)
        XCTAssertEqual(p.balanza?.texto, "𝒙 + 2 = 6", "si se va de lado no avanza")
        p.pesar(.ficha)
        XCTAssertFalse(p.volcada)
        p.pesar(.ficha)
        XCTAssertEqual(p.estado, .listo)
        XCTAssertEqual(p.pasos.map(\.texto), ["𝒙 + 2 = 6"], "quitar 2 fichas es un solo paso")
    }

    /// Lo que se puede hacer nunca cambia el valor de la 𝒙.
    func testNingunPasoDeLaBalanzaCambiaLaRespuesta() {
        for x in 1...6 { for k in 1...3 { for b in 0...4 { for d in 0..<k {
            let inicio = Balanza(cajas: k, fichas: b, igualA: (k - d) * x + b, cajasDerecha: d)
            for a in [Balanza.Accion.ficha, .caja, .repartir(2), .repartir(3)] { if let otra = inicio.hacer(a) { XCTAssertEqual(otra.numero, x, inicio.texto) } }
        } } } }
    }

    func testBarraPlanoYRecta() {
        let barra = BarraDoble(partes: 5, arriba: .kilos, porArriba: 2, porAbajo: 30, meta: 3)
        XCTAssertEqual([barra.textoArriba(3), barra.textoAbajo(3)], ["6 kg", "$90"])
        var p = jugar(.barra(barra))
        XCTAssertFalse(p.puedeComprobar)
        p.tocarParte(5)
        p.comprobar()
        XCTAssertEqual(p.estado, .casi)
        p.tocarParte(3)
        p.comprobar()
        XCTAssertEqual(p.estado, .listo)

        p = jugar(.plano(Plano(puntos: [Punto(1, 2), Punto(2, 4)])))
        p.marcar(Punto(2, 1))
        XCTAssertEqual(p.desviado, Punto(2, 1))
        XCTAssertEqual(p.estado, .casi)
        p.marcar(Punto(2, 4))
        XCTAssertNil(p.desviado)
        p.marcar(Punto(1, 2))
        XCTAssertEqual(p.estado, .listo, "el orden no importa")

        XCTAssertEqual([Recta(sube: 2, empieza: 3), Recta(sube: 1, empieza: 0), Recta(sube: 0, empieza: 4)].map(\.texto), ["y = 2𝒙 + 3", "y = 𝒙", "y = 4"])
        XCTAssertEqual(Recta(sube: 3, empieza: 2).puntos, [Punto(0, 2), Punto(1, 5), Punto(2, 8)], "los que caben en la cuadrícula")
        XCTAssertEqual(Punto(-3, 2).texto, "(−3, 2)")
    }

    func testLaCasitaVaPasoAPaso() {
        let c = Casita(3, entre: 4)
        XCTAssertEqual(c.pasos.map(\.queda), [3, 30, 20])
        XCTAssertEqual(c.preguntas.map(\.respuesta), [7, 2, 5, 0])
        XCTAssertEqual(c.preguntas[0].texto, "¿Cuántas veces cabe el 4 en 30?")
        XCTAssertEqual(c.cociente(0), [0: "0"], "el 0 ya viene puesto")
        XCTAssertEqual(c.cociente(4), [0: "0", 1: "7", 2: "5"])
        XCTAssertEqual(c.ceros(0), 1)
        XCTAssertEqual(c.ceros(2), 2)
        XCTAssertEqual(c.renglones(2), [.init(texto: "− 28", columna: 1, raya: true), .init(texto: "20", columna: 2)])
        XCTAssertEqual(c.renglones(4).last, .init(texto: "0", columna: 2))
        XCTAssertEqual(c.hueco(0)?.columna, 1)
        XCTAssertEqual(c.hueco(1)?.arriba, false)
        XCTAssertNil(c.hueco(4))

        let mas = Casita(7, entre: 4)
        XCTAssertEqual(mas.preguntas.map(\.respuesta), [1, 3, 7, 2, 5, 0])
        XCTAssertEqual(mas.cociente(0), [:])
        XCTAssertEqual(Casita(1, entre: 3).pasos.count, 4, "si no termina, se detiene en 3 cifras")

        for a in 1...12 { for b in 2...10 {
            let c = Casita(a, entre: b), final = c.cociente(c.preguntas.count)
            let texto = (0..<c.columnas).map { ($0 == c.enterosDelNumero ? "." : "") + (final[$0] ?? "") }.joined()
            XCTAssertEqual(Double(texto)!, (Double(a) / Double(b) * 1000).rounded(.down) / 1000, accuracy: 1e-9, "\(a) ÷ \(b)")
        } }

        var p = jugar(.casita(c))
        p.tecla("8")
        p.comprobar()
        XCTAssertEqual(p.estado, .casi, "8 por 4 se pasa de 30")
        p.tecla(Partida.borrar)
        p.tecla("7")
        p.comprobar()
        XCTAssertEqual(p.hechos, 1)
        XCTAssertEqual(p.estado, .jugando)
    }

    func testBarrasDeMasDeUnEntero() {
        var p = jugar(.barras(Barras(partes: 4, meta: 7)))
        XCTAssertEqual(p.partes, 8)
        p.tocarParte(7)
        p.comprobar()
        XCTAssertEqual(p.estado, .listo)
    }
}
