import Foundation

// Dibujos con gis de Datos y azar.
extension Trazo {
    private static func n(_ x: Double) -> String { String(format: "%.1f", x) }

    /// Del color de cada canica: rosa, amarilla o blanca.
    static let tintas: [Character: Tinta] = ["R": .rosa, "A": .amarillo, "B": .gis]

    /// Canicas en orden: «RARB». `x, y` es el centro de la primera.
    static func canicas(_ cuales: String, x: Double, y: Double, r: Double = 15, paso: Double = 40, columnas: Int = 99, en inicio: Double = 0, cada: Double = 0.08) -> [Trazo] {
        cuales.enumerated().map { i, c in
            .punto(x + Double(i % columnas) * paso, y + Double(i / columnas) * paso, tintas[c]!, r: r, en: inicio + Double(i) * cada)
        }
    }

    /// Una bolsa con canicas adentro. `x` es el centro e `y`, el piso.
    static func bolsa(_ cuales: String, x: Double, y: Double, ancho: Double = 150, alto: Double = 140, r: Double = 14, columnas: Int = 4, en inicio: Double = 0) -> [Trazo] {
        let a = ancho / 2, cuello = a * 0.5, arriba = y - alto
        let orilla = "M\(n(x - cuello)) \(n(arriba))Q\(n(x - cuello + 6)) \(n(arriba + 14)) \(n(x - cuello)) \(n(arriba + 24))C\(n(x - a - 8)) \(n(arriba + 50)) \(n(x - a - 8)) \(n(y)) \(n(x - a * 0.6)) \(n(y))H\(n(x + a * 0.6))C\(n(x + a + 8)) \(n(y)) \(n(x + a + 8)) \(n(arriba + 50)) \(n(x + cuello)) \(n(arriba + 24))Q\(n(x + cuello - 6)) \(n(arriba + 14)) \(n(x + cuello)) \(n(arriba))"
        let cinta = "M\(n(x - cuello)) \(n(arriba + 24))H\(n(x + cuello))"
        var r0: [Trazo] = [linea(orilla, en: inicio, dura: 0.6), linea(cinta, grosor: 3, en: inicio + 0.4, dura: 0.2)]
        let paso = r * 2 + 5
        for (i, c) in cuales.enumerated() {
            let f = i / columnas, enFila = min(columnas, cuales.count - f * columnas)
            r0.append(.punto(x + (Double(i % columnas) - Double(enFila - 1) / 2) * paso, y - 12 - r - Double(f) * paso, tintas[c]!, r: r, en: inicio + 0.6 + Double(i) * 0.05))
        }
        return r0
    }

    /// Rayitas para contar: cada cinco, la última va atravesada. `y` es el centro.
    static func rayitas(_ cuantas: Int, x: Double, y: Double, alto: Double = 28, paso: Double = 10, _ tinta: Tinta = .gis, en inicio: Double = 0, cada: Double = 0.1) -> [Trazo] {
        (0..<cuantas).map { i in
            let grupo = Double(i / 5), x0 = x + grupo * (paso * 4 + 20), k = i % 5
            let svg = k == 4 ? "M\(n(x0 - 6)) \(n(y + alto * 0.36))L\(n(x0 + paso * 3 + 6)) \(n(y - alto * 0.36))" : "M\(n(x0 + Double(k) * paso)) \(n(y - alto / 2))v\(n(alto))"
            return linea(svg, tinta, en: inicio + Double(i) * cada, dura: 0.12)
        }
    }

    /// Una tabla. La primera fila son los títulos. `xs` son los centros de las columnas.
    static func tabla(_ filas: [[String]], xs: [Double], y: Double, paso: Double = 46, tam: Double = 30, de x1: Double = 24, a x2: Double = 318, tintas: [Tinta] = [], en inicio: Double = 0) -> [Trazo] {
        var r = [linea("M\(n(x1)) \(n(y + paso * 0.3))H\(n(x2))", .amarillo, en: inicio + 0.1, dura: 0.3)]
        for (f, fila) in filas.enumerated() {
            for (c, t) in fila.enumerated() where !t.isEmpty {
                r.append(texto(t, xs[c], y + Double(f) * paso, f == 0 ? tam * 0.84 : tam, f == 0 ? .amarillo : tintas.indices.contains(c) ? tintas[c] : .gis, en: inicio + Double(f) * 0.15))
            }
        }
        return r
    }

    /// Una gráfica de barras. `x, y` es la esquina de sus dos líneas; `alto`, lo que mide el tope.
    static func grafica(_ datos: [(nombre: String, valor: Double, tinta: Tinta)], x: Double, y: Double, ancho: Double, alto: Double, tope: Double, desde: Double = 0, cada: Double, tam: Double = 24, rayas: Bool = true, en inicio: Double = 0) -> [Trazo] {
        func altura(_ v: Double) -> Double { y - (v - desde) / (tope - desde) * alto }
        var r = [linea("M\(n(x)) \(n(y - alto - 10))V\(n(y))H\(n(x + ancho))", en: inicio, dura: 0.5)]
        for v in stride(from: desde, through: tope, by: cada) {
            r.append(texto(num(Int(v)), x - 9, altura(v) + tam * 0.3, tam, ancla: .fin, en: inicio + 0.3))
            if rayas, v > desde { r.append(linea("M\(n(x + 4)) \(n(altura(v)))H\(n(x + ancho))", .tenue, grosor: 2, en: inicio + 0.3, dura: 0.3)) }
        }
        let paso = ancho / Double(datos.count)
        for (i, d) in datos.enumerated() {
            let cx = x + paso * (Double(i) + 0.5), w = min(paso * 0.58, 54)
            if d.valor > desde { r.append(.pinta([Lugar(cx - w / 2, y - 2), Lugar(cx + w / 2, y - 2), Lugar(cx + w / 2, altura(d.valor)), Lugar(cx - w / 2, altura(d.valor))], d.tinta, en: inicio + 0.6 + Double(i) * 0.25)) }
            if !d.nombre.isEmpty { r.append(texto(d.nombre, cx, y + tam + 2, tam, en: inicio + 0.5 + Double(i) * 0.1)) }
        }
        return r
    }

    /// Una gráfica de pastel. Empieza arriba y sigue como las manecillas del reloj. Una parte sin tinta solo lleva su raya.
    static func rebanadas(_ c: Lugar, _ r: Double, _ partes: [(grados: Double, tinta: Tinta?)], en inicio: Double = 0, cada: Double = 0.3) -> [Trazo] {
        var va = 0.0, salida: [Trazo] = []
        for (i, p) in partes.enumerated() {
            let t = inicio + Double(i) * cada
            if let tinta = p.tinta, p.grados < 360 { salida.append(.sector(x: c.x, y: c.y, r: r - 2, grados: p.grados, giro: 90 - va - p.grados, tinta, en: t)) }
            if let tinta = p.tinta, p.grados >= 360 { salida.append(.punto(c.x, c.y, tinta, r: r - 2, en: t)) }
            if p.grados < 360 { salida.append(.seg(c, c.a(r, 90 - va), en: t, dura: 0.2)) }
            va += p.grados
        }
        return salida + [.rueda(c, r, en: inicio)]
    }

    /// Torres de cubos, una junto a otra. `x` es la orilla izquierda e `y`, el piso.
    static func torres(_ alturas: [Int], x: Double, y: Double, lado: Double = 28, paso: Double = 74, nuevos: [Int] = [], _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        var r = [linea("M\(n(x - 14)) \(n(y))H\(n(x + paso * Double(alturas.count - 1) + lado + 14))", en: inicio, dura: 0.3)]
        for (i, h) in alturas.enumerated() {
            for k in 0..<h {
                // Los cubos que se acaban de pasar van en rosa.
                let nuevo = nuevos.indices.contains(i) && k >= h - nuevos[i], x0 = x + paso * Double(i), y0 = y - Double(k) * lado
                r.append(.pinta([Lugar(x0 + 1.5, y0 - 3), Lugar(x0 + lado - 1.5, y0 - 3), Lugar(x0 + lado - 1.5, y0 - lado), Lugar(x0 + 1.5, y0 - lado)], nuevo ? .rosa : tinta, en: inicio + 0.2 + Double(k) * 0.08))
            }
        }
        return r
    }

    /// Números en fila, centrados en `x`.
    static func fila(_ numeros: [Int], x: Double = 171, y: Double, paso: Double = 56, tam: Double = 42, _ tinta: Tinta = .gis, marcados: [Int: Tinta] = [:], en inicio: Double = 0, cada: Double = 0.1) -> [Trazo] {
        numeros.enumerated().map { i, v in
            texto(num(v), x + (Double(i) - Double(numeros.count - 1) / 2) * paso, y, tam, marcados[i] ?? tinta, en: inicio + Double(i) * cada)
        }
    }

    /// Un círculo a mano alrededor de un número de la fila.
    static func rodea(_ x: Double, _ y: Double, _ r: Double = 27, _ tinta: Tinta = .rosa, en inicio: Double = 0) -> Trazo { .rueda(Lugar(x, y), r, tinta, en: inicio, dura: 0.4) }

    /// Una raya inclinada que tacha un número.
    static func tachado(_ x: Double, _ y: Double, _ r: Double = 20, _ tinta: Tinta = .rosa, en inicio: Double = 0) -> Trazo {
        linea("M\(n(x - r)) \(n(y + r))L\(n(x + r)) \(n(y - r))", tinta, grosor: 5, en: inicio, dura: 0.2)
    }

    /// Una cara de dado. `x, y` es su centro.
    static func dado(_ cual: Int, x: Double, y: Double, lado: Double = 62, _ tinta: Tinta = .gis, en inicio: Double = 0) -> [Trazo] {
        let m = lado / 2, d = lado * 0.27, e = lado * 0.2
        let marco = "M\(n(x - m + e)) \(n(y - m))H\(n(x + m - e))Q\(n(x + m)) \(n(y - m)) \(n(x + m)) \(n(y - m + e))V\(n(y + m - e))Q\(n(x + m)) \(n(y + m)) \(n(x + m - e)) \(n(y + m))H\(n(x - m + e))Q\(n(x - m)) \(n(y + m)) \(n(x - m)) \(n(y + m - e))V\(n(y - m + e))Q\(n(x - m)) \(n(y - m)) \(n(x - m + e)) \(n(y - m))"
        let puntos: [(Double, Double)] = [[(0, 0)], [(-1, -1), (1, 1)], [(-1, -1), (0, 0), (1, 1)], [(-1, -1), (1, -1), (-1, 1), (1, 1)], [(-1, -1), (1, -1), (0, 0), (-1, 1), (1, 1)],
                                         [(-1, -1), (1, -1), (-1, 0), (1, 0), (-1, 1), (1, 1)]][cual - 1]
        return [linea(marco, tinta, en: inicio, dura: 0.4)] + puntos.map { .punto(x + $0.0 * d, y + $0.1 * d, tinta, r: lado * 0.085, en: inicio + 0.3) }
    }

    /// Una moneda con su letra: A de águila o S de sol.
    static func moneda(_ t: String, x: Double, y: Double, r: Double = 30, _ tinta: Tinta = .gis, en inicio: Double = 0) -> [Trazo] {
        [.rueda(Lugar(x, y), r, tinta, en: inicio, dura: 0.4), texto(t, x, y + r * 0.42, r * 1.25, tinta, en: inicio + 0.3)]
    }

    /// Una playera, dibujada desde su centro.
    static func playera(x: Double, y: Double, _ tinta: Tinta, escala e: Double = 1, en inicio: Double = 0) -> Trazo {
        func p(_ a: Double, _ b: Double) -> String { "\(n(x + a * e)) \(n(y + b * e))" }
        return Trazo(forma: .relleno("M" + p(-10, -24) + "Q" + p(0, -14) + " " + p(10, -24) + "L" + p(32, -12) + "L" + p(24, 4) + "L" + p(16, 0) + "V\(n(y + 26 * e))H\(n(x - 16 * e))V\(n(y))L" + p(-24, 4) + "L" + p(-32, -12) + "Z"), tinta: tinta, inicio: inicio, duracion: 0.4)
    }

    /// Un pantalón, dibujado desde su centro.
    static func pantalon(x: Double, y: Double, _ tinta: Tinta, escala e: Double = 1, en inicio: Double = 0) -> Trazo {
        func p(_ a: Double, _ b: Double) -> String { "\(n(x + a * e)) \(n(y + b * e))" }
        return Trazo(forma: .relleno("M" + p(-16, -26) + "L" + p(16, -26) + "L" + p(20, 28) + "L" + p(5, 28) + "L" + p(0, -6) + "L" + p(-5, 28) + "L" + p(-20, 28) + "Z"), tinta: tinta, inicio: inicio, duracion: 0.4)
    }
}
