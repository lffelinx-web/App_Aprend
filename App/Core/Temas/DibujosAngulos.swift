import Foundation

// Dibujos con gis de Ángulos y trazos.
extension Trazo {
    /// Con una cifra decimal: así ningún número sale escrito con letras.
    private static func n(_ x: Double) -> String { String(format: "%.1f", x) }

    /// El lugar que está a `r` del vértice, abierto `grados` desde la derecha.
    static func polar(_ x: Double, _ y: Double, _ r: Double, _ grados: Double) -> (x: Double, y: Double) {
        (x + r * cos(grados * .pi / 180), y - r * sin(grados * .pi / 180))
    }

    /// Pedazo de círculo, sin mover antes el gis.
    private static func curva(_ x: Double, _ y: Double, _ r: Double, _ de: Double, _ a: Double) -> String {
        let partes = max(1, Int((abs(a - de) / 45).rounded(.up))), paso = (a - de) / Double(partes), k = 4 / 3 * tan(paso * .pi / 720) * r
        return (0..<partes).map { i in
            let g1 = de + Double(i) * paso, g2 = g1 + paso, p = polar(x, y, r, g1), q = polar(x, y, r, g2), c = polar(p.x, p.y, k, g1 + 90), d = polar(q.x, q.y, k, g2 - 90)
            return "C\(n(c.x)) \(n(c.y)) \(n(d.x)) \(n(d.y)) \(n(q.x)) \(n(q.y))"
        }.joined()
    }

    static func punto(_ x: Double, _ y: Double, _ tinta: Tinta, r: Double, en inicio: Double = 0) -> Trazo {
        Trazo(forma: .relleno(circulo(x, y, r) + "Z"), tinta: tinta, inicio: inicio, duracion: 0.3)
    }

    /// Los dos lados de un ángulo, desde su vértice.
    static func lados(x: Double, y: Double, lado: Double, grados: Double, giro: Double = 0, _ tinta: Tinta = .gis, grosor: Double = 5, en inicio: Double = 0) -> [Trazo] {
        [giro, giro + grados].enumerated().map { i, g in
            let p = polar(x, y, lado, g)
            return linea("M\(n(x)) \(n(y))L\(n(p.x)) \(n(p.y))", tinta, grosor: grosor, en: inicio + Double(i) * 0.35, dura: 0.35)
        }
    }

    /// Lo que se abre, pintado junto al vértice.
    static func sector(x: Double, y: Double, r: Double, grados: Double, giro: Double = 0, _ tinta: Tinta, en inicio: Double = 0) -> Trazo {
        let p = polar(x, y, r, giro)
        return Trazo(forma: .relleno("M\(n(x)) \(n(y))L\(n(p.x)) \(n(p.y))" + curva(x, y, r, giro, giro + grados) + "Z"), tinta: tinta, inicio: inicio, duracion: 0.4)
    }

    /// Una flecha curva que gira alrededor del vértice.
    static func giro(x: Double, y: Double, r: Double, de: Double, a: Double, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        let p = polar(x, y, r, de), q = polar(x, y, r, a), b = polar(q.x, q.y, 18, a - 90 - 38), c = polar(q.x, q.y, 18, a - 90 + 38)
        return [linea("M\(n(p.x)) \(n(p.y))" + curva(x, y, r, de, a), tinta, grosor: 5, en: inicio, dura: 0.5), linea("M\(n(b.x)) \(n(b.y))L\(n(q.x)) \(n(q.y))L\(n(c.x)) \(n(c.y))", tinta, grosor: 5, en: inicio + 0.5, dura: 0.2)]
    }

    /// Una tabla del acordeón, pegada por fuera a uno de sus lados. `hacia` es 1 a la izquierda del lado y −1 a su derecha.
    private static func tabla(_ x: Double, _ y: Double, _ lado: Double, _ g: Double, hacia: Double, teclas: Bool) -> String {
        let grueso = lado * 0.17
        func en(_ largo: Double, _ fuera: Double) -> String {
            let p = polar(x, y, largo, g), q = polar(p.x, p.y, fuera * grueso, g + 90 * hacia)
            return "\(n(q.x)) \(n(q.y))"
        }
        let marco = "M" + en(4, 0) + "L" + en(lado, 0) + "L" + en(lado, 1) + "L" + en(4, 1) + "Z"
        return marco + (1...7).map { i in
            let t = lado * Double(i) / 8
            return teclas ? "M" + en(t, 0.35) + "L" + en(t, 1) : "M" + en(t - 1.5, 0.5) + "L" + en(t + 1.5, 0.5)
        }.joined()
    }

    /// El acordeón abierto sin soltar una punta.
    static func acordeon(x: Double, y: Double, lado: Double, grados: Double, _ tinta: Tinta = .gis, en inicio: Double = 0) -> [Trazo] {
        let pliegues = 10
        let orilla = (0...pliegues).map { i in polar(x, y, i.isMultiple(of: 2) ? lado * 0.98 : lado * 0.88, grados * Double(i) / Double(pliegues)) }
        let fuelle = "M" + orilla.map { "\(n($0.x)) \(n($0.y))" }.joined(separator: "L") + orilla.dropFirst().dropLast().map { p in
            // Los dobleces no llegan hasta la punta: ahí se amontonarían.
            "M\(n(x + (p.x - x) * 0.32)) \(n(y + (p.y - y) * 0.32))L\(n(p.x)) \(n(p.y))"
        }.joined()
        return [linea(tabla(x, y, lado, 0, hacia: -1, teclas: false), tinta, grosor: 3.5, en: inicio, dura: 0.4), linea(tabla(x, y, lado, grados, hacia: 1, teclas: true), tinta, grosor: 3.5, en: inicio + 0.3, dura: 0.4),
                linea(fuelle, tinta == .gis ? .tenue : tinta, grosor: 2.5, en: inicio + 0.6, dura: 0.4)]
    }

    /// El acordeón abierto parejo: sus lados nunca se juntan. `y` es el lado de abajo.
    static func acordeonParejo(x: Double, y: Double, lado: Double, separacion: Double, en inicio: Double = 0) -> [Trazo] {
        let pliegues = 8, paso = separacion / Double(pliegues)
        func orilla(_ fuera: Double, _ dentro: Double) -> String {
            "M" + (0...pliegues).map { i in "\(n(i.isMultiple(of: 2) ? fuera : dentro)) \(n(y - Double(i) * paso))" }.joined(separator: "L")
        }
        let dobleces = (1..<pliegues).map { "M\(n(x + 12)) \(n(y - Double($0) * paso))H\(n(x + lado - 12))" }.joined()
        return [linea(tabla(x, y, lado, 0, hacia: -1, teclas: false), grosor: 3.5, en: inicio, dura: 0.4), linea(tabla(x, y - separacion, lado, 0, hacia: 1, teclas: true), grosor: 3.5, en: inicio + 0.3, dura: 0.4),
                linea(orilla(x + 2, x + 12) + orilla(x + lado - 2, x + lado - 12) + dobleces, .tenue, grosor: 2.5, en: inicio + 0.6, dura: 0.4)]
    }

    // MARK: Puntos, rayas y arcos

    static func seg(_ a: Lugar, _ b: Lugar, _ tinta: Tinta = .gis, grosor: Double = 5, en inicio: Double = 0, dura: Double = 0.4) -> Trazo {
        linea("M\(n(a.x)) \(n(a.y))L\(n(b.x)) \(n(b.y))", tinta, grosor: grosor, en: inicio, dura: dura)
    }

    /// Una raya que sigue: lleva punta de flecha en el lado que no termina.
    static func sinFin(_ a: Lugar, _ b: Lugar, dosLados: Bool = false, _ tinta: Tinta = .gis, grosor: Double = 5, en inicio: Double = 0) -> [Trazo] {
        func punta(_ p: Lugar, _ desde: Lugar) -> String {
            let g = atan2(desde.y - p.y, p.x - desde.x) * 180 / .pi, q = p.a(15, g + 145), r = p.a(15, g - 145)
            return "M\(n(q.x)) \(n(q.y))L\(n(p.x)) \(n(p.y))L\(n(r.x)) \(n(r.y))"
        }
        return [seg(a, b, tinta, grosor: grosor, en: inicio), linea(punta(b, a) + (dosLados ? punta(a, b) : ""), tinta, grosor: grosor, en: inicio + 0.4, dura: 0.2)]
    }

    static func arco(_ c: Lugar, _ r: Double, _ de: Double, _ a: Double, _ tinta: Tinta = .amarillo, grosor: Double = 4, en inicio: Double = 0, dura: Double = 0.5) -> Trazo {
        let p = c.a(r, de)
        return linea("M\(n(p.x)) \(n(p.y))" + curva(c.x, c.y, r, de, a), tinta, grosor: grosor, en: inicio, dura: dura)
    }

    static func bola(_ p: Lugar, _ tinta: Tinta = .gis, r: Double = 7, en inicio: Double = 0) -> Trazo { punto(p.x, p.y, tinta, r: r, en: inicio) }

    /// El nombre de un punto, a un lado de él.
    static func letra(_ t: String, _ p: Lugar, _ dx: Double, _ dy: Double, _ tinta: Tinta = .gis, _ tam: Double = 34, en inicio: Double = 0) -> Trazo {
        texto(t, p.x + dx, p.y + dy, tam, tinta, en: inicio)
    }

    /// Los grados, escritos adentro del ángulo.
    static func grados(_ t: String, _ v: Lugar, _ r: Double, _ g: Double, _ tinta: Tinta = .gis, _ tam: Double = 30, en inicio: Double = 0) -> Trazo {
        let p = v.a(r, g)
        return texto(t, p.x, p.y + tam * 0.32, tam, tinta, en: inicio)
    }

    /// Los dos lados de un ángulo con su vértice en `v`.
    static func angulo(_ v: Lugar, _ lado: Double, _ grados: Double, giro: Double = 0, _ tinta: Tinta = .gis, grosor: Double = 5, en inicio: Double = 0) -> [Trazo] {
        lados(x: v.x, y: v.y, lado: lado, grados: grados, giro: giro, tinta, grosor: grosor, en: inicio)
    }

    static func abre(_ v: Lugar, _ r: Double, _ grados: Double, giro: Double = 0, _ tinta: Tinta, en inicio: Double = 0) -> Trazo {
        sector(x: v.x, y: v.y, r: r, grados: grados, giro: giro, tinta, en: inicio)
    }

    /// El cuadrito que marca un ángulo recto.
    static func cuadrito(_ v: Lugar, giro: Double = 0, _ lado: Double = 26, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> Trazo {
        let a = v.a(lado, giro), b = a.a(lado, giro + 90), c = v.a(lado, giro + 90)
        return linea("M\(n(a.x)) \(n(a.y))L\(n(b.x)) \(n(b.y))L\(n(c.x)) \(n(c.y))", tinta, grosor: 4, en: inicio, dura: 0.3)
    }

    /// Dos rectas que se cruzan en `v`.
    static func cruce(_ v: Lugar, _ largo: Double, _ grados: Double, giro: Double = 0, en inicio: Double = 0) -> [Trazo] {
        [seg(v.a(largo, giro + 180), v.a(largo, giro), en: inicio)] + (grados == 0 ? [] : [seg(v.a(largo, giro + grados + 180), v.a(largo, giro + grados), en: inicio + 0.4)])
    }

    // MARK: Compás y transportador

    /// El compás clavado en un punto y con el lápiz en otro.
    static func compas(_ clavo: Lugar, _ lapiz: Lugar, alto: Double = 90, _ tinta: Tinta = .gis, en inicio: Double = 0) -> [Trazo] {
        let m = clavo.hacia(lapiz, 0.5), largo = clavo.distancia(a: lapiz), k = alto / largo
        // La bisagra queda del lado de arriba.
        let arriba = lapiz.x >= clavo.x ? 1.0 : -1.0, b = Lugar(m.x + (lapiz.y - clavo.y) * k * arriba, m.y - (lapiz.x - clavo.x) * k * arriba), fin = b.hacia(lapiz, 0.8)
        return [linea("M\(n(clavo.x)) \(n(clavo.y))L\(n(b.x)) \(n(b.y))L\(n(fin.x)) \(n(fin.y))", tinta, grosor: 6, en: inicio, dura: 0.5), seg(fin, lapiz, .amarillo, grosor: 6, en: inicio + 0.4, dura: 0.2),
                Trazo(forma: .relleno(circulo(b.x, b.y, 9) + "Z"), tinta: tinta, inicio: inicio + 0.3, duracion: 0.2)]
    }

    /// Un lado del ángulo que se mide: grueso hasta antes de los números y delgado hasta su rayita, para no taparlos.
    static func mide(_ c: Lugar, _ r: Double, _ g: Double, en inicio: Double = 0) -> [Trazo] {
        [seg(c, c.a(r * 0.66, g), grosor: 6, en: inicio, dura: 0.3), seg(c.a(r * 0.66, g), c.a(r * 1.02, g), .tenue, grosor: 4, en: inicio + 0.3, dura: 0.2)]
    }

    /// Medio círculo con una rayita cada 10 grados. La fila amarilla cuenta desde la derecha y la rosa, desde la izquierda.
    static func transportador(_ c: Lugar, _ r: Double, amarilla: Bool = true, rosa: Bool = true, en inicio: Double = 0) -> [Trazo] {
        var marcas = ""
        for g in stride(from: 0.0, through: 180, by: 10) {
            let p = c.a(r, g), q = c.a(r * (g.truncatingRemainder(dividingBy: 30) == 0 ? 0.92 : 0.95), g)
            marcas += "M\(n(p.x)) \(n(p.y))L\(n(q.x)) \(n(q.y))"
        }
        func fila(_ radio: Double, _ tinta: Tinta, alReves: Bool, _ cuando: Double) -> [Trazo] {
            stride(from: 0, through: 180, by: 30).map { g in
                // Los de las orillas van un poco más arriba, para no encimarse en la línea de abajo.
                let sube = radio < 1 ? 11.0 : 4, p = c.a(r * radio, g == 0 ? sube : g == 180 ? 180 - sube : Double(g))
                return texto("\(alReves ? 180 - g : g)", p.x, p.y + r * 0.05, r * 0.155, tinta, en: cuando)
            }
        }
        return [arco(c, r, 0, 180, .gis, grosor: 3.5, en: inicio), seg(c.a(r, 180), c.a(r, 0), grosor: 3.5, en: inicio + 0.3), linea(marcas, grosor: 2.5, en: inicio + 0.6, dura: 0.4)]
            + (amarilla ? fila(1.15, .amarillo, alReves: false, inicio + 0.9) : []) + (rosa ? fila(0.8, .rosa, alReves: true, inicio + 1.2) : [])
    }
}

// MARK: Láminas para las preguntas

extension Lamina {
    /// Un ángulo con el transportador encima. Si empieza en la izquierda, se lee en la fila rosa.
    static func medir(_ grados: Double, desdeIzquierda: Bool = false) -> Lamina {
        let v = Lugar(167, 138), g = desdeIzquierda ? 180 - grados : grados
        return Lamina(juntar(Trazo.transportador(v, 106), Trazo.mide(v, 106, desdeIzquierda ? 180 : 0), Trazo.mide(v, 106, g), [.bola(v)]),
                      ve: "Un transportador sobre un ángulo. Un lado está en el cero de la \(desdeIzquierda ? "izquierda" : "derecha") y el otro pasa por el \(num(Int(grados))) de esa fila.")
    }

    /// Una esquina o una línea partida en dos. Se sabe cuánto mide un pedazo.
    static func partida(_ sabe: Int, de total: Int) -> Lamina {
        let v = Lugar(total == 90 ? 100 : 167, 132), g = Double(sabe), falta = Double(total - sabe), lejos = 74.0
        return Lamina(juntar(Trazo.angulo(v, 124, Double(total)), [.seg(v, v.a(118, g))], total == 90 ? [] : [.bola(v)],
                             [.arco(v, 40, 0, g, .amarillo), .arco(v, 48, g, Double(total), .rosa), .grados("\(sabe)°", v, lejos, g / 2, .amarillo, 25), .grados("¿?", v, lejos + 8, g + falta / 2, .rosa, 25)]),
                      ve: "\(total == 90 ? "Una esquina de 90 grados" : "Una línea recta") partida en dos ángulos. Uno mide \(sabe) grados.")
    }

    /// Dos rectas que se cruzan. `otros` son los letreros que siguen después del que se sabe.
    static func cruce(_ sabe: Int, _ otros: [String]) -> Lamina {
        let v = Lugar(167, 75), g = Double(sabe), centros = [g / 2, (g + 180) / 2, 180 + g / 2, 270 + g / 2]
        // Los ángulos cerrados llevan su letrero más lejos, para que quepa.
        func r(_ i: Int) -> Double { min(i.isMultiple(of: 2) ? 40 / sin(g * .pi / 360) * 0.62 + 24 : 40 / sin((180 - g) * .pi / 360) * 0.62 + 24, 92) }
        return Lamina(juntar(Trazo.cruce(v, 150, 0), [.seg(v.a(74 / sin(g * .pi / 180), g + 180), v.a(74 / sin(g * .pi / 180), g))], [.abre(v, 26, g, .amarillo), .grados("\(sabe)°", v, r(0), centros[0], .amarillo, 25)],
                             zip(1..., otros).filter { !$0.1.isEmpty }.map { i, t in .grados(t, v, r(i), centros[i], .rosa, 27) }),
                      ve: "Dos rectas que se cruzan. Un ángulo mide \(sabe) grados. Los demás, en orden, dicen: \(otros.map { $0.isEmpty ? "nada" : $0 }.joined(separator: ", ")).")
    }
}
