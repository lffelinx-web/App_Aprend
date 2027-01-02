import XCTest
@testable import Aprend

/// El examen de 10 preguntas: que cubra el tema, que tenga solución y que no use el material de las clases.
final class ExamenTests: XCTestCase {
    private var examenes: [(tema: any Tema, evaluacion: Evaluacion)] { (Temario.construidos + Temario.enObra).map { ($0, $0.evaluacion) }.filter { !$0.1.lugares.isEmpty } }

    /// Palabras de los dibujos con los que se enseña. En el examen ya no ayudan a contestar.
    private let material = ["globo", "pesa ", "pesas", "elevador", "piso", "jarra", "charola", "concha", "mesa", "ficha", "caja", "balanza", "acordeón", "abanico", "canica", "Gis"]

    private func cabe(_ t: String, _ maximo: Int, _ que: String, linea: UInt = #line) {
        XCTAssertTrue((1...maximo).contains(t.count), "\(que): \(t.count) de \(maximo) letras → «\(t)»", line: linea)
    }

    func testCadaExamenCubreSuTema() {
        for (tema, e) in examenes {
            XCTAssertEqual(e.lugares.count, Evaluacion.cuantas, tema.nombre)
            for p in Parte.allCases { XCTAssertEqual(e.lugares.filter { $0.parte == p }.count, Evaluacion.orden.filter { $0 == p }.count, "\(tema.nombre): \(p.nombre)") }
            XCTAssertEqual(e.cola().sorted(), Array(0..<Evaluacion.cuantas))
            XCTAssertEqual(e.cola().map { e.lugares[$0].parte }, Evaluacion.orden)
            // Todas las clases tienen su pregunta, menos la bienvenida y las que se usan en las demás.
            XCTAssertLessThanOrEqual(e.sinPregunta.count, 2, tema.nombre)
            let clases = Set(e.lugares.flatMap(\.variantes).map { $0().clase })
            XCTAssertEqual(clases.union(e.sinPregunta), Set(tema.clases.indices), "\(tema.nombre): hay clases sin pregunta")
            for l in e.lugares where l.parte != .resuelve { XCTAssertGreaterThanOrEqual(l.variantes.count, 3, "\(tema.nombre): cada situación necesita varias versiones") }
            let razones = e.lugares.flatMap(\.variantes).compactMap { v -> Bool? in if case let .razon(r) = v().ejercicio.tipo { r.cierto } else { nil } }
            XCTAssertLessThanOrEqual(abs(razones.filter { $0 }.count * 2 - razones.count), 2, "\(tema.nombre): Estela acierta más o menos la mitad de las veces")
        }
    }

    func testTodasLasPreguntasTienenSolucion() {
        for (tema, e) in examenes {
            for (i, lugar) in e.lugares.enumerated() {
                XCTAssertEqual(Set(lugar.variantes.map { $0().tipo }).count, lugar.variantes.count, "\(tema.nombre) \(i + 1): dos versiones con el mismo nombre")
                for variante in lugar.variantes { for _ in 0..<120 { revisar(variante(), tema) } }
            }
        }
    }

    private func revisar(_ p: Planteo, _ tema: any Tema) {
        cabe(p.ejercicio.instruccion, 45, "pregunta")
        cabe(p.porque, 130, "porqué")
        XCTAssertLessThanOrEqual(p.situacion.count, 110, "situación: \(p.situacion)")
        XCTAssertTrue(tema.clases.indices.contains(p.clase))
        if let m = p.muestra { XCTAssertEqual(tema.ajustar(m), m, "el dibujo no se puede hacer") }
        for (cuenta, valor) in igualdades(p.porque) { XCTAssertEqual(evaluar(cuenta), valor, accuracy: 1e-9, "\(cuenta) en «\(p.porque)»") }

        var partida = Partida(p.ejercicio), textos = [p.ejercicio.instruccion, p.situacion]
        var tipo = p.ejercicio.tipo
        if case let .mira(l, t) = tipo {
            // Solo donde el dibujo es lo que se pregunta.
            XCTAssertTrue(["angulos", "triangulos", "circulo", "datos"].contains(tema.id))
            XCTAssertFalse(l.ve.isEmpty)
            tipo = t
        }
        switch tipo {
        case let .corregir(c):
            textos += [c.dice] + c.opciones
            cabe(c.dice, 60, "lo que dice Estela")
            c.opciones.forEach { cabe($0, 36, "error") }
            XCTAssertNil(c.dibujo, "sin dibujo")
            partida.elegir((c.correcta + 1) % 3)
            XCTAssertEqual(partida.contestado, c.opciones[(c.correcta + 1) % 3])
            XCTAssertEqual(partida.solucion, c.opciones[c.correcta])
            partida = Partida(p.ejercicio)
        case let .razon(r):
            textos += [r.dice] + r.motivos
            cabe(r.dice, 70, "lo que dice Estela")
            r.motivos.forEach { cabe($0, 36, "motivo") }
            XCTAssertEqual(Set(r.motivos).count, 3)
            // Acertar solo el sí o el no, no basta.
            partida.opinar(r.cierto)
            XCTAssertFalse(partida.puedeComprobar)
            partida.elegir((r.correcto + 1) % 3)
            partida.comprobar()
            XCTAssertEqual(partida.estado, .casi)
            partida = Partida(p.ejercicio)
        case let .elegir(opciones, _):
            textos += opciones
            XCTAssertEqual(Set(opciones).count, 3, "\(opciones)")
            opciones.forEach { cabe($0, 40, "opción") }
        case let .escribir(cuentas):
            XCTAssertEqual(cuentas.count, 1, "una respuesta por pregunta")
            // Lo que se pide es a lo que llega el porqué.
            XCTAssertTrue(p.porque.contains(cuentas[0].texto), "«\(p.porque)» no dice \(cuentas[0].texto)")
            "7".forEach { partida.tecla(String($0)) }
            XCTAssertEqual(partida.contestado, "7" + cuentas[0].unidad)
            partida = Partida(p.ejercicio)
        case let .plano(plano):
            // Solo en Gráficas, donde el plano es el tema.
            XCTAssertEqual(tema.id, "graficas")
            XCTAssertEqual(plano.puntos.count, 1)
            XCTAssertTrue(([plano.puntos[0]] + plano.camino).allSatisfy { plano.rango.contains($0.x) && plano.rango.contains($0.y) }, "se sale del plano")
            partida.marcar(Punto(plano.puntos[0].x, plano.puntos[0].y == 0 ? 1 : 0))
            XCTAssertNotNil(partida.contestado)
            partida = Partida(p.ejercicio)
        case .recta: XCTAssertEqual(tema.id, "graficas")
        default: XCTFail("tipo sin revisar")
        }
        for m in material { XCTAssertFalse(textos.contains { $0.contains(m) }, "\(tema.nombre): el examen menciona «\(m)»: \(textos)") }
        partida.resolver()
        XCTAssertEqual(partida.estado, .listo, p.ejercicio.instruccion)
        XCTAssertFalse(partida.fallo, p.ejercicio.instruccion)
        XCTAssertNotNil(partida.solucion)
    }

    /// Las cuentas del porqué: «−4 + 9 = 5».
    private func igualdades(_ t: String) -> [(String, Double)] {
        let trozo = #/((?:\(?−?\d+(?:\.\d+)?\)?)(?: [+−×÷] \(?−?\d+(?:\.\d+)?\)?)+) = (−?\d+(?:\.\d+)?)(?!\d|\.\d| [+−×÷])/#
        // Pegado también multiplica: «2(5) + 3» es «2 × (5) + 3».
        let t = t.replacing(#/(\d)(\(−?\d+(?:\.\d+)?\))/#) { "\($0.1) × \($0.2)" }
        return t.matches(of: trozo).map { (String($0.1), Double($0.2.replacingOccurrences(of: "−", with: "-"))!) }
    }

    private func evaluar(_ cuenta: String) -> Double {
        let p = cuenta.split(separator: " ").map { String($0).replacingOccurrences(of: "(", with: "").replacingOccurrences(of: ")", with: "").replacingOccurrences(of: "−", with: "-") }
        var suma = 0.0, producto = Double(p[0])!
        for i in stride(from: 1, to: p.count, by: 2) {
            let n = Double(p[i + 1])!
            switch p[i] {
            case "×": producto *= n
            case "÷": producto /= n
            default:
                suma += producto
                producto = p[i] == "+" ? n : -n
            }
        }
        return suma + producto
    }

    /// En cada examen salen todas las clases, sin insistir con la misma situación.
    func testCadaExamenEsVariado() {
        for (tema, e) in examenes {
            for _ in 0..<120 {
                var baraja = Baraja(e)
                let cola = e.cola(), planteos = cola.map { baraja.sacar($0) }
                let salieron = Set(planteos.map(\.clase))
                XCTAssertEqual(salieron.union(e.sinPregunta).union(e.seTurnan), Set(tema.clases.indices), "\(tema.nombre): faltó una clase")
                XCTAssertTrue(e.seTurnan.isEmpty || !salieron.isDisjoint(with: e.seTurnan), "\(tema.nombre): no salió ninguna de las que se turnan")
                XCTAssertLessThanOrEqual(Dictionary(grouping: planteos, by: \.clase).values.map(\.count).max()!, 2, "dos preguntas por clase, a lo más")
                let contextos = planteos.map(\.contexto).filter { !$0.isEmpty }
                XCTAssertLessThanOrEqual(Dictionary(grouping: contextos) { $0 }.values.map(\.count).max() ?? 0, 2, "\(contextos)")
                let ayudas = zip(cola, planteos).filter { par in e.lugares[par.0].parte == .ayuda }.map(\.1.clase)
                XCTAssertEqual(ayudas.count, Set(ayudas).count, "\(tema.nombre): las dos preguntas de Estela tratan la misma idea")
                // Lo que se falla vuelve de otra forma, si la hay.
                for (i, l) in e.lugares.enumerated() where l.variantes.count > 1 { let a = baraja.sacar(i).tipo; XCTAssertNotEqual(baraja.sacar(i).tipo, a) }
            }
        }
    }

    /// Salir a la mitad no hace que se repitan las ideas que ya salieron.
    func testLaPausaRecuerdaLoQueSalio() {
        for (tema, e) in examenes {
            for _ in 0..<200 {
                var baraja = Baraja(e), intento = Intento(cola: e.cola()), ayudas: [Int] = []
                while let lugar = intento.actual {
                    // Se sale y se vuelve a entrar antes de cada pregunta.
                    baraja = Baraja(e, salieron: intento.salieron)
                    let p = baraja.sacar(lugar)
                    if e.lugares[lugar].parte == .ayuda { ayudas.append(p.clase) }
                    intento.responder(bien: true, tipo: p.tipo)
                }
                XCTAssertEqual(ayudas.count, Set(ayudas).count, tema.nombre)
            }
        }
    }

    /// Con ciertos números, dos explicaciones distintas dan el mismo resultado y las dos serían ciertas.
    func testElErrorDeEstelaTieneUnaSolaExplicacion() {
        // Recibe los números de lo que dice Estela, en orden, y calcula lo que daría cada una de las otras opciones.
        func entre(_ a: Int, _ b: Int) -> Int { a.isMultiple(of: b) ? a / b : -1 }
        let otras: [String: ([Int]) -> [Int]] = [
            "ecuaciones no dividio": { n in [entre(n[2], n[0]), entre(n[2] + n[1], n[0])] },
            "ecuaciones volvio a dividir": { n in [n[1] - n[0], n[1]] },
            "ecuaciones volvio a restar": { n in [n[1] + n[0], n[1]] },
            "ecuaciones resto": { n in [n[1] * n[0], entre(entre(n[1], n[0]), n[0])] },
            "ecuaciones al reves": { n in [n[0] + n[1], n[1]] },
            "graficas solo": { n in [n[1] * n[2] + n[0], n[0] * n[2] + 2 * n[1]] },
            "graficas empezar": { n in [n[0] + n[1]] },
            "graficas al reves": { n in [n[0] + n[1], n[0] + 1] },
            "graficas bajar": { n in [n[1] - n[0] * n[2], -n[1] * n[2]] },
            "jerarquia resto": { n in [n[0] + n[1] * n[2], n[1] * n[2]] },
            "jerarquia empate suma": { n in [n[0] - n[1] * n[2], n[0] + n[2]] },
            "jerarquia empate por": { n in [n[0] * n[2], n[0] / n[1] + n[2]] },
            "jerarquia adentro": { n in [n[0] * (n[1] + n[2]), n[0] * n[1]] },
            "jerarquia sumo": { n in [n[1] * n[2], n[0] - n[1] * n[2]] },
            "jerarquia sin parentesis": { n in [n[1] * n[2], (n[0] - n[1]) * n[2]] },
            "sucesiones primero": { n in [(n[1] - n[0]) * 10, n[2] + (n[1] - n[0]) * 6, n[2] + (n[1] - n[0]) * 8] },
            "sucesiones olvido": { n in [n[0] * 10, 10] },
            "sucesiones lugar": { n in [(n[1] - n[0]) * n[3], n[0] * n[3]] },
            "sucesiones bajar": { n in [n[3], n[0] * n[3]] },
            "proporciones fijo": { n in [n[1] * (n[0] + 10) / 100, n[1] * n[0] / 1000] },
            "proporciones parte mal": { n in [entre(n[1], n[0])] },
            "proporciones sumo": { n in [n[1] * (n[2] / n[0]), n[1] - n[2] + n[0]] },
            "algebra pegar": { n in [n[0] + n[1]] },
            "angulos copia": { n in [2 * n[0], n[0] * n[0]] },
            "angulos dos copias": { n in [n[0] / 2, 3 * n[0]] },
            "angulos doble": { n in [n[0] / 2, n[0] + 1] },
            "signos signo": { n in [n[0] + n[1], abs(n[1] - n[0])] },
        ]
        var vistas: Set<String> = []
        for (tema, e) in examenes {
            for lugar in e.lugares where lugar.parte == .ayuda {
                for variante in lugar.variantes { for _ in 0..<400 {
                    let p = variante()
                    guard case let .corregir(c) = p.ejercicio.tipo, let calcula = otras["\(tema.id) \(p.tipo)"] else { break }
                    vistas.insert("\(tema.id) \(p.tipo)")
                    let n = c.dice.split { !$0.isNumber }.compactMap { Int($0) }
                    XCTAssertFalse(calcula(n).contains(n.last!), "\(tema.nombre), dos respuestas ciertas: \(c.dice)")
                } }
            }
        }
        XCTAssertEqual(vistas, Set(otras.keys))
    }

    /// El dibujo del porqué dice la misma cuenta que se preguntó.
    func testElDibujoEsDeLaMismaCuenta() {
        for (tema, e) in examenes {
            for l in e.lugares where l.parte == .resuelve {
                for _ in 0..<60 { for v in l.variantes {
                    let p = v()
                    guard let m = p.muestra, p.situacion.isEmpty, case .escribir(let c) = p.ejercicio.tipo else { continue }
                    XCTAssertTrue(tema.operacion(m, oculto: true).replacingOccurrences(of: "$", with: "").hasPrefix(c[0].antes), "\(tema.nombre): \(c[0].antes) y se dibuja \(tema.operacion(m, oculto: true))")
                } }
            }
        }
    }

    // MARK: Cómo se aprueba

    private func empezado() -> Progreso {
        var p = Progreso()
        p.empezarExamen(de: "signos", cola: TemaSignos().evaluacion.cola())
        return p
    }

    func testConDiezAciertosQuedaDominado() {
        var p = empezado()
        for i in 0..<10 {
            XCTAssertFalse(p["signos"].aprobado, "\(i)")
            p.contestar(bien: true, clase: 1, de: "signos")
        }
        XCTAssertTrue(p["signos"].aprobado)
        XCTAssertEqual(p["signos"].intento?.aLaPrimera, 10)
        XCTAssertEqual(p.estado(Temario.parada("fracciones")!), .abierto)
    }

    /// Fallar no apaga ninguna luz: esa pregunta vuelve al final.
    func testLoQueSeFallaVuelveAlFinal() {
        var p = empezado()
        p.contestar(bien: true, clase: 1, de: "signos")
        let fallado = p["signos"].intento!.actual!
        p.contestar(bien: false, clase: 5, de: "signos")
        XCTAssertEqual(p["signos"].intento?.luces, 1)
        XCTAssertEqual(p["signos"].intento?.cola.last, fallado)
        XCTAssertEqual(p["signos"].repasar, [5])
        XCTAssertFalse(p["signos"].intento!.convieneRepasar(fallado))
        for _ in 0..<8 { p.contestar(bien: true, clase: 1, de: "signos") }
        XCTAssertEqual(p["signos"].intento?.actual, fallado)
        XCTAssertTrue(p["signos"].intento!.enRepaso)
        p.contestar(bien: false, clase: 5, de: "signos")
        XCTAssertTrue(p["signos"].intento!.convieneRepasar(fallado), "al segundo fallo se propone la clase")
        XCTAssertFalse(p["signos"].aprobado)
        p.contestar(bien: true, clase: 5, de: "signos")
        XCTAssertTrue(p["signos"].aprobado)
        XCTAssertEqual(p["signos"].intento?.aLaPrimera, 9)
    }

    func testElExamenAMediasSeGuarda() throws {
        var p = empezado()
        p.contestar(bien: true, clase: 1, de: "signos")
        p.contestar(bien: false, clase: 3, de: "signos")
        XCTAssertEqual(try JSONDecoder().decode(Progreso.self, from: JSONEncoder().encode(p)), p)
    }

    /// Quien ya aprobó con el examen anterior no tiene que repetirlo.
    func testLoAprobadoSeQuedaAprobado() throws {
        let anterior = #"{"grado":1,"temas":{"signos":{"hechas":[0,1,2,3,4,5,6,7,8,9],"aciertos":[2,2,2],"aprobado":true,"repasar":[],"formato":11},"fracciones":{"hechas":[],"aciertos":[1,0,0],"aprobado":false,"repasar":[],"formato":11}}}"#
        var p = try JSONDecoder().decode(Progreso.self, from: Data(anterior.utf8))
        XCTAssertTrue(p["signos"].aprobado)
        XCTAssertNil(p["signos"].intento)
        p.empezarExamen(de: "signos", cola: TemaSignos().evaluacion.cola())
        p.contestar(bien: false, clase: 1, de: "signos")
        XCTAssertTrue(p["signos"].aprobado, "volver a presentarlo no lo quita")
    }
}
