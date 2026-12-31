import XCTest
@testable import Aprend

/// Las páginas del cuaderno: caben, dicen la verdad y se encuentran.
final class CuadernoTests: XCTestCase {
    private func avance(_ clases: [String: Range<Int>]) -> Progreso {
        var p = Progreso()
        for (id, cuales) in clases { cuales.forEach { p.terminar($0, de: id) } }
        return p
    }

    private func con(_ clases: [String: Range<Int>]) -> Cuaderno { Cuaderno(avance(clases)) }

    private var fracciones: Cuaderno { con(["fracciones": 0..<TemaFracciones().clases.count]) }

    private func cabe(_ texto: String, _ maximo: Int, _ que: String) {
        XCTAssertTrue((1...maximo).contains(texto.count), "\(que): \(texto.count) de \(maximo) letras → «\(texto)»")
    }

    func testCadaPaginaEsDeUnaClaseYCabe() {
        for tema in Temario.construidos where !tema.paginas.isEmpty {
            XCTAssertEqual(tema.paginas.map(\.clase), tema.clases.map(\.titulo), "las páginas de \(tema.nombre) no van con sus clases")
            for p in tema.paginas {
                cabe(p.porque, 200, p.clase)
                for e in [p.ejemplo, p.otro] {
                    cabe(e.titulo, 45, p.clase)
                    XCTAssertTrue((2...5).contains(e.pasos.count), p.clase)
                    XCTAssertTrue(e.pasos.contains { $0.cuenta != nil }, p.clase)
                    for r in e.pasos {
                        cabe(r.texto, 85, p.clase)
                        if let c = r.cuenta { cabe(c, 24, p.clase) }
                    }
                }
                XCTAssertFalse(p.palabras.isEmpty, p.clase)
            }
        }
    }

    /// Una palabra que «ya conoces» tiene que haber salido en su clase.
    func testLasPalabrasSeEnsenanEnSuClase() {
        for tema in Temario.construidos {
            for (p, l) in zip(tema.paginas, tema.clases) {
                var dicho = [l.titulo, l.idea] + l.pasos.flatMap(\.frases).flatMap { [$0.texto, $0.ve] }
                for t in l.pasos.flatMap(\.frases).flatMap(\.trazos) { if case let .texto(s, _, _, _, _) = t.forma { dicho.append(s) } }
                dicho += l.ejercicios.flatMap { [$0.instruccion, $0.guia, $0.bien] }
                let fichas = dicho.flatMap { $0.replacingOccurrences(of: "*", with: "").replacingOccurrences(of: "~", with: "").fichas }
                for palabra in p.palabras {
                    for ficha in palabra.fichas {
                        // «recorrer» se dijo como «recorre».
                        XCTAssertTrue(fichas.contains { $0.coincide(con: ficha) || $0.coincide(con: String(ficha.dropLast())) }, "«\(palabra)» no sale en \(p.clase)")
                    }
                }
            }
        }
    }

    // MARK: Cuentas

    private func numero(_ t: String) -> Double? {
        let s = t.replacingOccurrences(of: "−", with: "-")
        if s.hasSuffix("…") { return Double(s.dropLast()) }
        let partes = s.split(separator: "/").compactMap { Double($0) }
        if s.contains("/") { return partes.count == 2 ? partes[0] / partes[1] : nil }
        return Double(s)
    }

    /// Resuelve de izquierda a derecha, con × y ÷ primero. Dos números juntos son un mixto: «2 1/3».
    private func valor(_ texto: String) -> Double? {
        // Pegado también multiplica: 2(5) es 2 × (5).
        let texto = texto.replacingOccurrences(of: #"(\d)(?=\()"#, with: "$1 × ", options: .regularExpression)
        // «(−5)» es un número con su signo, no una cuenta aparte.
        let lado = texto.replacingOccurrences(of: #"\((−?\d+(?:\.\d+)?)\)"#, with: "$1", options: .regularExpression)
            .replacingOccurrences(of: "°", with: "").replacingOccurrences(of: " %", with: " ÷ 100")
        if lado.contains("(") { return Double(Expresion(lado.trimmingCharacters(in: .whitespaces)).valor) }
        var suma = 0.0, producto: Double?, signo = "+", previoEsNumero = false
        for t in lado.split(separator: " ").map(String.init) {
            if "+−×÷".contains(t), t.count == 1 {
                if t == "+" || t == "−" { suma += producto ?? 0; producto = nil }
                (signo, previoEsNumero) = (t, false)
                continue
            }
            guard let n = numero(t) else { return nil }
            if previoEsNumero { producto! += n; continue }
            switch signo {
            case "×": producto! *= n
            case "÷": producto! /= n
            case "−": producto = -n
            default: producto = n
            }
            previoEsNumero = true
        }
        return producto.map { suma + $0 }
    }

    /// Cambia la 𝒙 por un número: 2(𝒙 + 3) → 2 × (5 + 3)
    private func cambiar(_ lado: String, _ x: Int) -> String {
        lado.replacingOccurrences(of: #"(\d)(?=[𝒙(])"#, with: "$1 × ", options: .regularExpression).replacingOccurrences(of: "𝒙", with: "\(x)")
    }

    func testLasCuentasEstanBien() {
        XCTAssertEqual(valor("2 + (−5)"), -3)
        XCTAssertEqual(valor("−4 × (−3)"), 12)
        XCTAssertEqual(valor("−5 − (−3)"), -2)
        XCTAssertEqual(valor(cambiar("2(𝒙 + 3)", 5)), 16)
        XCTAssertEqual(valor(cambiar("7𝒙 + 2", 5)), 37)
        XCTAssertEqual(valor("2 × 3 + 1"), 7)
        XCTAssertEqual(valor("2(5) + 3"), 13)
        XCTAssertEqual(valor("2(−4)"), -8)
        XCTAssertEqual(valor("2(2.5)"), 5)
        XCTAssertEqual(valor("3(2 + 4)"), 18)
        XCTAssertEqual(valor("7 − 6"), 1)
        XCTAssertEqual(valor("3 × (2 + 4)"), 18)
        XCTAssertEqual(valor("2 1/3")!, 7.0 / 3, accuracy: 1e-9)
        var revisadas = 0
        for tema in Temario.construidos { for p in tema.paginas {
            for c in (p.ejemplo.pasos + p.otro.pasos).compactMap(\.cuenta) {
                let signos = c.filter { "=<>".contains($0) }
                guard !signos.isEmpty else { continue }
                let textos = c.split(whereSeparator: { "=<>".contains($0) }).map(String.init)
                if c.contains(where: \.isLetter) {
                    // Si los dos lados llevan 𝒙, tienen que valer lo mismo con cualquier número. Si no, es una ecuación o «𝒙 = 4».
                    guard tema.id == "algebra", signos == "=", textos.allSatisfy({ $0.contains("𝒙") }) else { continue }
                    for x in [5, 12] {
                        let (a, b) = (valor(cambiar(textos[0], x)), valor(cambiar(textos[1], x)))
                        XCTAssertNotNil(a, "no se entiende «\(c)»")
                        XCTAssertEqual(a, b, "«\(c)» en \(p.clase)")
                    }
                    revisadas += 1
                    continue
                }
                let lados = textos.map { valor($0) }
                XCTAssertFalse(lados.contains(nil), "no se entiende «\(c)»")
                for (i, s) in signos.enumerated() {
                    guard let a = lados[i], let b = lados[i + 1] else { continue }
                    let exacto = !c.contains("…")
                    XCTAssertTrue(s == "=" ? abs(a - b) < (exacto ? 1e-9 : 0.001) : s == "<" ? a < b : a > b, "«\(c)» en \(p.clase)")
                    revisadas += 1
                }
            }
        } }
        XCTAssertGreaterThan(revisadas, 300)
    }

    /// En un mismo ejemplo, todas las ecuaciones tienen que resolverse con el mismo número.
    func testLasEcuacionesDeUnEjemploTienenLaMismaRespuesta() {
        var revisadas = 0
        for p in TemaEcuaciones().paginas {
            for e in [p.ejemplo, p.otro] where p.clase != "Deshacer una división" || e.titulo != "Las cuatro contrarias" {
                let ecuaciones = ([e.titulo.replacingOccurrences(of: "Resuelve ", with: "")] + e.pasos.compactMap(\.cuenta)).filter { $0.contains("𝒙") && $0.contains("=") }
                XCTAssertGreaterThan(ecuaciones.count, 0, e.titulo)
                let sirven = stride(from: -20.0, through: 40, by: 0.5).filter { x in
                    ecuaciones.allSatisfy { ec in
                        let lados = ec.split(separator: "=").map { lado in
                            valor(String(lado).replacingOccurrences(of: #"(\d)(?=𝒙)"#, with: "$1 × ", options: .regularExpression)
                                .replacingOccurrences(of: "𝒙", with: "\(x)").replacingOccurrences(of: "-", with: "−"))
                        }
                        return lados.count == 2 && lados[0] != nil && lados[0] == lados[1]
                    }
                }
                XCTAssertEqual(sirven.count, 1, "«\(e.titulo)»: \(ecuaciones) → \(sirven)")
                revisadas += ecuaciones.count
            }
        }
        XCTAssertGreaterThan(revisadas, 30)
    }

    // MARK: Libro

    func testElLibroCreceConCadaClase() {
        XCTAssertTrue(Cuaderno(Progreso()).hojas.isEmpty)
        let uno = Cuaderno(avance(["signos": 0..<2, "fracciones": 0..<2]), temas: [SinPaginas(), TemaFracciones()])
        XCTAssertEqual(uno.capitulos.map(\.tema.id), ["signos", "fracciones"])
        XCTAssertEqual(uno.hojas.map(\.numero), Array(2...7))
        XCTAssertEqual(uno.hojas.map(\.parte), [.apunte, .apunte, .metodo, .porque, .metodo, .porque])
        XCTAssertEqual(uno.capitulos[1].clases.map(\.numero), [4, 6])
        XCTAssertEqual(uno.numero(de: 1, "fracciones"), 6)
        XCTAssertNil(uno.numero(de: 2, "fracciones"))
    }

    func testBuscar() {
        let c = fracciones
        func titulos(_ t: String) -> [String] { c.buscar(t).map(\.hoja.leccion.titulo) }
        XCTAssertEqual(Set(titulos("mixto").prefix(3)), ["De mixto a impropia", "De impropia a mixto", "Más de un entero"])
        XCTAssertEqual(titulos("MIXTOS"), titulos("mixto"))
        XCTAssertEqual(titulos("numerador").first, "¿Qué es una fracción?")
        XCTAssertEqual(titulos("divisores").first, "¿Entre qué divido?")
        XCTAssertEqual(titulos("simplificar").first, "Hazla más simple")
        XCTAssertEqual(titulos("periodico"), ["Las que nunca terminan"])
        XCTAssertEqual(titulos("centesimos").first, "Lo que dice el punto")
        XCTAssertTrue(titulos("0.07").contains("De decimal a fracción"))
        XCTAssertEqual(titulos("recorrer el punto").count, 2)
        for nada in ["", " ", "a", "?", "volcán"] { XCTAssertTrue(c.buscar(nada).isEmpty, "«\(nada)»") }
        // Solo aparece lo que ya se vio.
        XCTAssertTrue(con(["fracciones": 0..<2]).buscar("mixto").isEmpty)
        // Cada palabra conocida lleva a algún lado, y lo que se enseña no está vacío.
        XCTAssertGreaterThan(c.palabras.count, 12)
        for p in c.palabras {
            XCTAssertFalse(c.buscar(p).isEmpty, p)
            XCTAssertTrue(c.buscar(p).allSatisfy { !$0.fragmento.isEmpty })
        }
        // También encuentra en los temas que todavía no tienen páginas escritas.
        XCTAssertEqual(Cuaderno(avance(["signos": 0..<3]), temas: [SinPaginas()]).buscar("cero").first?.hoja.parte, .apunte)
    }
}

/// Un tema al que todavía no se le escriben sus páginas.
private struct SinPaginas: Tema {
    private let real = TemaSignos()
    var id: String { real.id }
    var nombre: String { real.nombre }
    var lema: String { real.lema }
    var controles: [Control] { real.controles }
    var libre: Valores { real.libre }
    var clases: [Leccion] { real.clases }
    var evaluacion: Evaluacion { real.evaluacion }
    var misionesDeCadaClase: [Set<Int>] { [] }
    var claseDeCadaRepaso: [Int] { [] }
    func resultado(_ v: Valores) -> Double { 0 }
    func operacion(_ v: Valores, oculto: Bool) -> String { "" }
}
