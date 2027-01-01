import XCTest
@testable import Aprend

final class LeccionTests: XCTestCase {
    private var clases: [Leccion] { (Temario.construidos + Temario.enObra).flatMap(\.clases) }

    private func cabe(_ texto: String, _ maximo: Int, _ que: String) {
        XCTAssertTrue((1...maximo).contains(texto.count), "\(que): \(texto.count) de \(maximo) letras → «\(texto)»")
    }

    func testLosTextosCabenEnLaPantalla() {
        for l in clases {
            cabe(l.titulo, 25, "título")
            cabe(l.saludo, 70, "saludo")
            cabe(l.promesa, 80, "promesa")
            cabe(l.idea, 50, "idea")
            cabe(l.sigue, 60, "sigue")
            XCTAssertTrue((6...9).contains(l.pasos.count), l.titulo)
            XCTAssertEqual(l.pasos.filter { $0.toque != nil }.count, 1, "\(l.titulo): cada clase tiene un «te toca»")
            XCTAssertEqual(l.pasos.filter { $0.voz == .estela }.count, 1, "\(l.titulo): Estela participa una vez")
            for p in l.pasos {
                XCTAssertTrue((1...3).contains(p.frases.count), l.titulo)
                if p.toque != nil { XCTAssertEqual(p.frases.count, 1, "\(l.titulo): el «te toca» va en una sola frase") }
                for f in p.frases {
                    cabe(Frase.limpio(f.texto), 70, "frase")
                    XCTAssertFalse(f.trazos.isEmpty, "cada frase tiene su dibujo: \(f.texto)")
                    XCTAssertFalse(f.ve.isEmpty)
                    let partes = Frase.partes(f.texto)
                    XCTAssertEqual(partes.map(\.texto).joined(), Frase.limpio(f.texto))
                    XCTAssertTrue(f.texto.filter { $0 == "*" }.count % 2 == 0 && f.texto.filter { $0 == "~" }.count % 2 == 0, "marca sin cerrar: \(f.texto)")
                }
                cabe(p.boton, 16, "botón")
                if let t = p.toque {
                    cabe(t.bien, 70, "toque bien")
                    cabe(t.casi, 70, "toque casi")
                    cabe(t.marca, 4, "marca")
                }
            }
            for e in l.ejercicios {
                cabe(e.instruccion, 45, "instrucción")
                [e.guia, e.casi, e.bien].forEach { cabe($0, 75, "mensaje de Gis") }
            }
            XCTAssertEqual(l.apunte.ideas.count, 2)
            l.apunte.ideas.forEach { cabe($0.titulo, 50, "idea"); cabe($0.detalle, 45, "detalle") }
            cabe(l.apunte.errorComun, 60, "error común")
        }
    }

    /// Ancho aproximado de la letra del pizarrón, para que ninguna palabra se salga del pizarrón.
    private func ancho(_ t: String, _ tam: Double) -> Double {
        t.reduce(0) { $0 + (" .,:¡!ijl".contains($1) ? 0.3 : "()¿?-1".contains($1) ? 0.42 : 0.52) } * tam
    }

    func testElPizarronCabeYTerminaPronto() {
        for l in clases {
            for (trazos, w, h) in l.pasos.flatMap(\.frases).map({ ($0.trazos, 342.0, 410.0) }) + [(l.apunte.trazos, 334, 138)]
                + l.ejercicios.compactMap({ e in if case let .mira(m, _) = e.tipo { (m.trazos, Lamina.ancho, Lamina.alto) } else { nil } }) {
                XCTAssertLessThanOrEqual(trazos.map(\.fin).max()!, 3.6, "\(l.titulo): Gis no debe esperar tanto")
                for t in trazos {
                    switch t.forma {
                    case let .texto(s, x, y, tam, ancla):
                        let a = ancho(s, tam), x0 = ancla == .inicio ? x : ancla == .centro ? x - a / 2 : x - a
                        XCTAssertTrue(x0 >= -2 && x0 + a <= w + 2, "\(l.titulo): «\(s)» va de \(Int(x0)) a \(Int(x0 + a)) de \(Int(w))")
                        XCTAssertTrue(y - tam * 0.6 >= 0 && y <= h, "\(l.titulo): «\(s)» se sale en vertical")
                    case let .linea(svg, _), let .puntos(svg), let .relleno(svg):
                        XCTAssertGreaterThan(TrazoSVG.leer(svg).count, 1, svg)
                        XCTAssertNil(svg.rangeOfCharacter(from: CharacterSet(charactersIn: "TtSsAa")), "curva que la app no sabe dibujar: \(svg)")
                    }
                }
            }
            for toque in l.pasos.compactMap(\.toque) {
                XCTAssertGreaterThanOrEqual(toque.separacion, 52, "\(l.titulo): los círculos se enciman")
                XCTAssertTrue(toque.lugares.indices.contains(toque.correcto))
                XCTAssertTrue(toque.lugares.allSatisfy { (26...316).contains($0.x) && (26...384).contains($0.y) }, l.titulo)
                for (a, b) in zip(toque.lugares, toque.lugares.dropFirst()) { XCTAssertGreaterThanOrEqual(hypot(a.x - b.x, a.y - b.y), 50, "lugares encimados") }
            }
        }
    }

    func testLasFrasesSePartenPorColor() {
        let partes = Frase.partes("El de ~abajo~ y el de *arriba*.")
        XCTAssertEqual(partes.map(\.texto), ["El de ", "abajo", " y el de ", "arriba", "."])
        XCTAssertEqual(partes.map(\.tinta), [nil, .rosa, nil, .amarillo, nil])
    }

    func testTodosLosEjerciciosSeResuelvenSinFallar() {
        for l in clases {
            XCTAssertEqual(l.ejercicios.count, 5)
            for e in l.ejercicios {
                var p = Partida(e)
                XCTAssertEqual(p.estado, .jugando)
                p.resolver()
                XCTAssertEqual(p.estado, .listo, "\(l.titulo): \(e.instruccion)")
                XCTAssertFalse(p.fallo, e.instruccion)
                if case let .ordenar(numeros) = e.tipo {
                    XCTAssertEqual(Set(numeros.map(\.valor)).count, numeros.count)
                    XCTAssertNotEqual(numeros, p.orden, "ya viene ordenado")
                }
                if case let .elevador(el) = e.tipo { XCTAssertTrue(el.rango.contains(-1) && el.rango.contains(0) && el.rango.contains(el.inicio)) }
                if case let .traducir(f) = e.tipo {
                    XCTAssertEqual(Set(f.fichas).count, f.fichas.count, "fichas repetidas: \(f.fichas)")
                    XCTAssertEqual(Set(f.simbolos.map(\.parte)).count, f.partes.count, "cada parte de la frase se traduce una vez")
                    let lados = f.prueba.components(separatedBy: " = ")
                    XCTAssertEqual(Expresion(lados[0].replacing(#/(\d)\((\d+)\)/#) { "\($0.1) × \($0.2)" }.replacing(#/(\d)\(/#) { "\($0.1) × (" }).valor, Int(lados[1]), f.prueba)
                }
                if case let .plano(plano) = e.tipo {
                    XCTAssertTrue(plano.puntos.allSatisfy { plano.rango.contains($0.x) && plano.rango.contains($0.y) }, "un punto no cabe en la cuadrícula")
                    XCTAssertEqual(Set(plano.puntos).count, plano.puntos.count)
                    XCTAssertTrue(plano.camino.allSatisfy { plano.rango.contains($0.x) && plano.rango.contains($0.y) }, "la gráfica no cabe en la cuadrícula")
                    if !plano.camino.isEmpty { XCTAssertTrue(plano.puntos.allSatisfy(plano.camino.contains), "el punto no está en la gráfica") }
                }
                if case let .recta(r) = e.tipo { XCTAssertGreaterThanOrEqual(r.puntos.count, 3, "se necesitan puntos para ver la recta") }
                if case let .patio(q) = e.tipo { XCTAssertFalse(q.soluciones.isEmpty, "no hay un patio así") }
                if case let .barra(b) = e.tipo { XCTAssertTrue((1...b.partes).contains(b.meta)) }
                if case let .angulos(a) = e.tipo {
                    XCTAssertEqual(a.figuras.count, 3)
                    XCTAssertEqual(Set(a.toques).count, a.toques.count)
                    // Al ordenar o buscar el más abierto, la diferencia se nota a simple vista.
                    let abiertos = a.figuras.filter { $0.aspecto == .lineas || $0.aspecto == .acordeon }.map(\.grados).sorted()
                    for (x, y) in zip(abiertos, abiertos.dropFirst()) { XCTAssertGreaterThanOrEqual(y - x, 20, e.instruccion) }
                }
                if case let .construir(c) = e.tipo { seAlcanza(c, "\(l.titulo): \(e.instruccion)") }
                if case let .corregir(k) = e.tipo, case let .construir(c) = k.arreglo { seAlcanza(c, k.instruccionArreglo) }
                if case let .mira(m, t) = e.tipo {
                    XCTAssertFalse(m.ve.isEmpty)
                    if case let .elegir(opciones, _) = t { XCTAssertEqual(Set(opciones).count, 3) }
                }
                if case let .abrir(a) = e.tipo {
                    XCTAssertTrue(Abertura.rango.contains(a.meta) && Abertura.rango.contains(a.inicio))
                    XCTAssertGreaterThan(abs(a.inicio - a.meta), 30, "ya viene casi abierto")
                }
                if case let .elegir(opciones, _) = e.tipo { XCTAssertEqual(Set(opciones).count, 3) }
            }
        }
    }

    func testLosPalitosCierranSoloSiAlcanzan() {
        for (p, cierra) in [(Palitos(6, 5, 4), true), (Palitos(7, 3, 2), false), (Palitos(5, 3, 2), false), (Palitos(3, 7, 2), false), (Palitos(5, 5, 5), true)] {
            XCTAssertEqual(p.cierra, cierra, "\(p)")
            var partida = ejercicio(.cerrar(p))
            partida.noCierra()
            XCTAssertEqual(partida.estado, cierra ? .casi : .listo)
            // Moviéndolos por todos lados, las puntas solo se juntan si alcanzan.
            partida = ejercicio(.cerrar(p))
            for i in stride(from: 0.0, through: 180, by: 2) { for d in stride(from: 0.0, through: 180, by: 2) where partida.estado != .listo {
                partida.girar(.izquierdo, a: i)
                partida.girar(.derecho, a: d)
            } }
            XCTAssertEqual(partida.estado == .listo, cierra, "\(p)")
            if let c = p.cerrados {
                let a = p.punta(.izquierdo, c.izquierdo), b = p.punta(.derecho, c.derecho)
                XCTAssertEqual(a.x, b.x, accuracy: 1e-6)
                XCTAssertEqual(a.y, b.y, accuracy: 1e-6)
            }
        }
    }

    func testElPatioSoloAceptaSusLosetas() {
        var p = ejercicio(.patio(Patio(losetas: 12)))
        XCTAssertFalse(p.puedeComprobar, "todavía no se mueve")
        p.extender(5, 2)
        p.comprobar()
        XCTAssertEqual(p.estado, .casi)
        XCTAssertEqual(p.mensaje, "Casi. Llevas 2 filas de 5: 10 losetas.")
        for (b, a) in [(2, 6), (3, 4), (4, 3), (6, 2)] { XCTAssertTrue(Patio(losetas: 12).sirve(b, a)) }
        p.extender(4, 3)
        p.comprobar()
        XCTAssertEqual(p.estado, .listo)
        // Con el listón ya no sirve cualquiera.
        p = ejercicio(.patio(Patio(losetas: 12, liston: 16)))
        p.extender(4, 3)
        p.comprobar()
        XCTAssertEqual(p.mensaje, "Casi. Las losetas están bien, pero el listón mide 14 m.")
        p.extender(99, 0)
        XCTAssertTrue(p.patio == (8, 1), "no se sale de la cuadrícula")
        XCTAssertTrue(Patio(losetas: 12, liston: 16).soluciones.allSatisfy { $0.base * $0.altura == 12 && $0.base + $0.altura == 8 })
    }

    func testLaBolsaSiempreTraeLoMismo() {
        let s = Sorteo(5, 3, 2, veces: 50)
        XCTAssertEqual(s.esperadas, [25, 15, 10])
        XCTAssertEqual((0..<10).map(s.color), [0, 0, 0, 0, 0, 1, 1, 1, 2, 2])
        var p = ejercicio(.sacar(s))
        p.sacar(1)
        XCTAssertEqual(p.sacadas, 1)
        XCTAssertNotNil(p.ultima)
        for _ in 0..<4 { p.sacar(10) }
        XCTAssertEqual(p.estado, .jugando)
        p.sacar(10)
        XCTAssertEqual(p.sacadas, 50, "no se pasa")
        XCTAssertEqual(p.estado, .listo)
        XCTAssertFalse(p.fallo)
        p.sacar(1)
        XCTAssertEqual(p.sacadas, 50)
        p.sacarOtraVez()
        XCTAssertEqual(p.sacadas, 50)
        XCTAssertEqual(p.estado, .listo, "se puede seguir sin volver a hacerlo")
        // Con muchas sacadas se acerca a lo esperado, y nunca sale lo que no hay.
        var mil = ejercicio(.sacar(Sorteo(5, 5, 0, veces: 20000)))
        mil.sacar(20000)
        XCTAssertEqual(Double(mil.salidas[0]) / 20000, 0.5, accuracy: 0.03)
        XCTAssertEqual(mil.salidas[2], 0)
        // Lo esperado se dice con números enteros.
        for case let .sacar(s) in TemaDatos().clases.flatMap(\.ejercicios).map(\.tipo) where s.conEsperado { XCTAssertTrue(s.bolsa.allSatisfy { ($0 * s.veces).isMultiple(of: s.total) }) }
    }

    func testLaBolsaCumpleLoQueSePide() {
        for (m, si, no) in [(Mezcla.Meta.segura(.rosa), [3, 0, 0], [3, 1, 0]), (.segura(.rosa), [1, 0, 0], [0, 2, 0]), (.imposible(.blanca), [1, 2, 0], [1, 2, 1]), (.masProbable(.amarilla), [1, 3, 2], [3, 3, 0]),
                            (.iguales(.rosa, .amarilla), [2, 2, 5], [2, 1, 0]), (.iguales(.rosa, .amarilla), [1, 1, 0], [0, 0, 3]), (.imposible(.blanca), [0, 1, 0], [0, 0, 0])] {
            let mezcla = Mezcla(1, 1, 1, m)
            XCTAssertTrue(mezcla.sirve(si), "\(m) \(si)")
            XCTAssertFalse(mezcla.sirve(no), "\(m) \(no)")
            XCTAssertTrue(mezcla.pista(no).hasPrefix("Casi. "))
            cabe(mezcla.pista(no), 75, "pista")
        }
        for case let .mezclar(m) in TemaDatos().clases.flatMap(\.ejercicios).map(\.tipo) { XCTAssertFalse(m.sirve(m.inicio), "ya viene resuelta") }
        var p = ejercicio(.mezclar(Mezcla(2, 1, 0, .segura(.rosa))))
        XCTAssertFalse(p.puedeComprobar)
        p.meter(-1, .blanca)
        XCTAssertEqual(p.bolsa, [2, 1, 0], "no se quitan las que no hay")
        p.meter(1, .rosa)
        p.comprobar()
        XCTAssertEqual(p.mensaje, "Casi. Todavía puede salir una amarilla.")
        p.meter(-1, .amarilla)
        p.comprobar()
        XCTAssertEqual(p.estado, .listo)
    }

    func testLasTorresSeEmparejan() {
        var p = ejercicio(.emparejar(Torres([2, 4, 0])))
        p.tocarTorre(2)
        XCTAssertNil(p.tomada, "de una torre vacía no se quita nada")
        p.tocarTorre(1)
        p.tocarTorre(1)
        XCTAssertEqual(p.torres, [2, 4, 0], "se arrepintió")
        for _ in 0..<2 { p.tocarTorre(1); p.tocarTorre(2) }
        XCTAssertEqual(p.torres, [2, 2, 2])
        XCTAssertEqual(p.estado, .listo)
        XCTAssertFalse(p.fallo)
        for case let .emparejar(t) in TemaDatos().clases.flatMap(\.ejercicios).map(\.tipo) { XCTAssertTrue(t.seEmparejan) }
    }

    func testLasBarrasSubenHastaSuFrecuencia() {
        var p = ejercicio(.levantar(Columnas([("perro", 6), ("gato", 3)])))
        p.levantar(0, a: 99)
        XCTAssertEqual(p.torres, [8, 0], "no se sale de la gráfica")
        XCTAssertFalse(p.puedeComprobar)
        p.levantar(5, a: 2)
        p.levantar(1, a: 3)
        p.comprobar()
        XCTAssertEqual(p.mensaje, "Casi. La barra de perro llega a 8.")
        p.levantar(0, a: 6)
        p.comprobar()
        XCTAssertEqual(p.estado, .listo)
        for case let .levantar(c) in TemaDatos().clases.flatMap(\.ejercicios).map(\.tipo) { XCTAssertTrue(c.valores.allSatisfy { (1...c.tope).contains($0) }) }
    }

    func testLaRuedaTerminaAlDarUnaVuelta() {
        var p = ejercicio(.rodar)
        p.rodar(a: -0.4)
        XCTAssertEqual(p.vuelta, 0)
        p.rodar(a: 0.7)
        XCTAssertEqual(p.estado, .jugando)
        p.rodar(a: 0.3)
        XCTAssertEqual(p.vuelta, 0.3, "se puede regresar")
        p.rodar(a: 0.99)
        XCTAssertEqual(p.vuelta, 1, "la marca queda justo abajo")
        XCTAssertEqual(p.estado, .listo)
        XCTAssertFalse(p.fallo)
        p.rodar(a: 0.2)
        XCTAssertEqual(p.vuelta, 1, "ya no se mueve")
    }

    /// Cada trazo se puede hacer tocando puntos que ya existen, y nada se sale de la hoja.
    private func seAlcanza(_ c: Construccion, _ que: String) {
        XCTAssertTrue(c.puntos.allSatisfy { $0.lugar.enLaHoja }, que)
        c.guias.forEach { cabe($0, 75, "guía del trazo") }
        if !c.guias.isEmpty { XCTAssertEqual(c.guias.count, c.solucion.count, "\(que): una guía por trazo") }
        for (i, a) in c.solucion.enumerated() {
            let m = c.mesa(Array(c.solucion.prefix(i)))
            let tocados: [Lugar] = switch a {
            case let .abrir(centro, _): [centro]
            case let .clavar(p): [p]
            case let .unir(p, q): [p, q]
            }
            for p in tocados { XCTAssertNotNil(m.punto(cerca: p, a: 1.5), "\(que): en el trazo \(i + 1) falta el punto (\(Int(p.x)), \(Int(p.y)))") }
            if case let .abrir(_, hasta) = a { XCTAssertTrue(hasta.enLaHoja, "\(que): el dedo se sale de la hoja") }
            // Los puntos que se van a tocar no están encimados con otros.
            for p in tocados { XCTAssertGreaterThan(m.puntos.map { $0.distancia(a: p) }.filter { $0 > 1.5 }.min() ?? 99, 14, "\(que): el punto del trazo \(i + 1) está encimado") }
            if i > 0 { XCTAssertFalse(c.metas.allSatisfy(m.cumple), "\(que): termina antes de tiempo") }
        }
        XCTAssertTrue(c.metas.allSatisfy(c.mesa(c.solucion).cumple), que)
    }

    func testUnaMediatrizConAberturasDistintasNoSale() {
        let a = Lugar(95, 150), b = Lugar(255, 150)
        var p = ejercicio(.construir(.mediatriz(a, b, guias: ["uno", "dos", "tres"])))
        XCTAssertEqual(p.mensaje, "uno")
        p.trazar(.abrir(a, hasta: Lugar(205, 150)))
        XCTAssertEqual(p.mensaje, "dos")
        p.trazar(.abrir(b, hasta: Lugar(115, 150)))
        let cruces = p.mesa!.puntos.filter { abs($0.y - 150) > 5 }
        XCTAssertEqual(cruces.count, 2)
        p.trazar(.unir(cruces[0], cruces[1]))
        XCTAssertEqual(p.mensaje, "casi")
        // La raya que no era se quita sola; deshacer regresa un trazo.
        p.deshacer()
        p.deshacer()
        XCTAssertEqual(p.trazos.count, 1)
        p.trazar(.clavar(b))
        let bien = p.mesa!.puntos.filter { abs($0.y - 150) > 5 }
        p.trazar(.unir(bien[1], bien[0]))
        XCTAssertEqual(p.estado, .listo)
    }

    /// Un triángulo se cierra con dos rayas: la primera va bien aunque todavía no termine.
    func testUnTrianguloSeCierraConDosRayas() {
        let (b, c) = (Lugar(95, 200), Lugar(255, 200))
        let cierre = Construccion.triangulo(b, c, Lugar(20, 20), Lugar(140, 20), Lugar(200, 20), Lugar(300, 20), guias: [])
        guard case let .triangulo(_, _, cimas) = cierre.metas[0], case let .unir(_, a) = cierre.solucion[4] else { return XCTFail() }
        XCTAssertGreaterThanOrEqual(cimas.count, 2, "también vale volteado")
        var p = ejercicio(.construir(cierre))
        cierre.solucion.prefix(5).forEach { p.trazar($0) }
        XCTAssertEqual(p.estado, .jugando)
        XCTAssertFalse(p.chueco)
        // Los dos lados llegan a la misma cima.
        p.trazar(.unir(c, cimas.first { $0.distancia(a: a) > 5 }!))
        XCTAssertEqual(p.estado, .casi)
        XCTAssertTrue(p.chueco)
        p.trazar(.unir(a, c))
        XCTAssertEqual(p.estado, .listo)
    }

    func testCualquierAberturaSirveParaLaBisectriz() {
        let v = Lugar(60, 250)
        for r in [60.0, 75, 110] {
            var p = ejercicio(.construir(.bisectriz(v, grados: 60, guias: [])))
            p.trazar(.abrir(v, hasta: v.a(r, 200)))
            p.trazar(.clavar(v.a(r, 0)))
            p.trazar(.clavar(v.a(r, 60)))
            let cruce = p.mesa!.punto(cerca: v.a(2 * r * cos(.pi / 6), 30), a: 2)
            XCTAssertNotNil(cruce)
            p.trazar(.unir(cruce!, v))
            XCTAssertEqual(p.estado, .listo, "abertura \(r)")
        }
    }

    /// Si todas las reglas sumaran lo mismo, parecería que siempre es así.
    func testLasReglasDeSucesionesSonDistintas() {
        let sumas = TemaSucesiones().clases.flatMap(\.ejercicios).compactMap { e -> Int? in if case .regla(let r) = e.tipo { r.mas } else { nil } }
        XCTAssertGreaterThan(sumas.count, 1)
        XCTAssertEqual(Set(sumas).count, sumas.count)
    }

    // MARK: Motor

    private func ejercicio(_ tipo: Ejercicio.Tipo) -> Partida { Partida(Ejercicio(instruccion: "x", tipo: tipo, guia: "guia", casi: "casi", bien: "bien")) }

    func testElevadorMarcadoAvisaSiTePasas() {
        var p = ejercicio(.elevador(Elevador(inicio: -5, meta: -2, rango: -6...2, pieza: .globo, marca: true)))
        p.mover(1)
        p.mover(1)
        XCTAssertEqual(p.estado, .jugando)
        p.mover(1)
        XCTAssertEqual(p.estado, .listo)
        p.mover(1)
        XCTAssertEqual(p.mensaje, "casi")
        p.mover(-1)
        XCTAssertEqual(p.estado, .listo)
    }

    func testLasCuatroFormasDeMoverElElevador() {
        func e(_ pieza: Elevador.Pieza, _ accion: Elevador.Accion) -> Elevador { Elevador(inicio: 1, meta: 0, rango: -6...6, pieza: pieza, accion: accion, marca: false) }
        XCTAssertEqual(e(.globo, .poner).operacion(3), "1 + 3 = 4")
        XCTAssertEqual(e(.pesa, .poner).operacion(3), "1 + (−3) = −2")
        XCTAssertEqual(e(.globo, .quitar).operacion(3), "1 − 3 = −2")
        XCTAssertEqual(e(.pesa, .quitar).operacion(3), "1 − (−3) = 4")
    }

    func testLaJarraAceptaCualquierMitadMenosLaEvitada() {
        var p = ejercicio(.jarra(Jarra(libreDesde: 3, meta: 1, de: 2, exacta: false, evita: 2)))
        p.partir(en: 2)
        p.tocarParte(1)
        p.comprobar()
        XCTAssertEqual(p.estado, .casi)
        p.partir(en: 8)
        p.tocarParte(4)
        p.comprobar()
        XCTAssertEqual(p.estado, .listo)
    }

    func testElAcordeonDiceHaciaDondeMoverlo() {
        var p = ejercicio(.abrir(Abertura(inicio: 10, modelo: FiguraAngulo(grados: 60))))
        XCTAssertFalse(p.puedeComprobar)
        p.abrir(a: 170)
        p.comprobar()
        XCTAssertEqual(p.mensaje, "casi")
        p.abrir(a: 75)
        p.comprobar()
        XCTAssertEqual(p.mensaje, "Casi. Ciérralo un poquito.")
        p.abrir(a: 45)
        p.comprobar()
        XCTAssertEqual(p.mensaje, "Casi. Ábrelo un poquito más.")
        p.abrir(a: 300)
        XCTAssertEqual(p.abierto, 180)
        p.abrir(a: 63)
        p.comprobar()
        XCTAssertEqual(p.estado, .listo)
        XCTAssertEqual(p.abierto, 60, "se acomoda en su lugar")
        p.abrir(a: 90)
        XCTAssertEqual(p.abierto, 60, "ya no se mueve")
    }

    func testLosAngulosSeTocanEnOrden() {
        var p = ejercicio(.angulos(Angulos(figuras: [90, 20, 150].map { FiguraAngulo(grados: $0) }, toques: [1, 0, 2])))
        guard case let .angulos(a) = p.tipo else { return XCTFail() }
        let i = { (g: Int) in a.figuras.firstIndex { $0.grados == g }! }
        p.tocarAngulo(i(150))
        XCTAssertEqual(p.estado, .casi)
        XCTAssertEqual(p.elegida, i(150))
        [20, 20, 90].forEach { p.tocarAngulo(i($0)) }
        XCTAssertEqual(p.turno(delAngulo: i(90)), 2)
        XCTAssertNil(p.turno(delAngulo: i(150)))
        XCTAssertEqual(p.estado, .jugando)
        p.tocarAngulo(i(150))
        XCTAssertEqual(p.estado, .listo)
    }

    func testTocarLaUltimaParteLlenaLaVacia() {
        var p = ejercicio(.jarra(Jarra(partes: 4, meta: 3)))
        p.tocarParte(3)
        XCTAssertEqual(p.llenas, 3)
        p.tocarParte(3)
        XCTAssertEqual(p.llenas, 2)
    }

    func testTecladoConSignoYPunto() {
        var p = ejercicio(.escribir([Cuenta("5 + (−8) =", -3), Cuenta("1/4 =", decimal: 0.25)]))
        XCTAssertFalse(p.puedeComprobar)
        ["3", "−"].forEach { p.tecla($0) }
        XCTAssertEqual(p.escrito, "−3")
        p.comprobar()
        XCTAssertEqual(p.hechos, 1)
        [".", "2", ".", "5", "9", Partida.borrar].forEach { p.tecla($0) }
        XCTAssertEqual(p.escrito, "0.25")
        p.comprobar()
        XCTAssertEqual(p.estado, .listo)
        XCTAssertFalse(p.fallo)
    }

    /// La respuesta no puede estar siempre en el mismo lugar: se contestaría sin pensar.
    func testLaRespuestaCambiaDeLugar() {
        var total = [0, 0, 0]
        for tema in Temario.construidos + Temario.enObra {
            let puestos = tema.clases.flatMap { $0.pasos.compactMap(\.toque) }.filter { $0.lugares.count == 3 }.map(\.puesto)
            for p in 0..<3 {
                let veces = puestos.filter { $0 == p }.count
                total[p] += veces
                XCTAssertLessThanOrEqual(veces * 2, puestos.count + 1, "\(tema.nombre): la respuesta está \(veces) veces en el lugar \(p + 1): \(puestos)")
            }
            for i in puestos.indices.dropFirst(2) { XCTAssertFalse(puestos[i] == puestos[i - 1] && puestos[i] == puestos[i - 2], "\(tema.nombre): tres seguidas en el mismo lugar: \(puestos)") }
        }
        XCTAssertTrue(total.allSatisfy { $0 * 4 > total.reduce(0, +) }, "mal repartidas: \(total)")
    }

    func testLasOpcionesSeMezclan() {
        let e = Ejercicio(instruccion: "", tipo: .elegir(["a", "b", "c"], correcta: 1), guia: "", casi: "", bien: "")
        var lugares: Set<Int> = []
        for _ in 0..<100 {
            guard case let .elegir(opciones, correcta) = Partida(e).tipo else { return XCTFail() }
            XCTAssertEqual(opciones[correcta], "b")
            XCTAssertEqual(opciones.sorted(), ["a", "b", "c"])
            lugares.insert(correcta)
        }
        XCTAssertEqual(lugares, [0, 1, 2])
    }
}
