import Foundation

// Dibujos con gis de Triángulos y cuadriláteros.
extension Lugar {
    /// Hacia dónde queda otro lugar, en grados desde la derecha.
    func rumbo(a otro: Lugar) -> Double { atan2(y - otro.y, otro.x - x) * 180 / .pi }

    /// Dónde cae derecho sobre la recta que pasa por `a` y `b`.
    func pie(_ a: Lugar, _ b: Lugar) -> Lugar {
        let (dx, dy) = (b.x - a.x, b.y - a.y)
        return a.hacia(b, ((x - a.x) * dx + (y - a.y) * dy) / (dx * dx + dy * dy))
    }

    /// Dónde se cruzan la recta que pasa por `a` y `b` y la que pasa por `c` y `d`.
    static func cruce(_ a: Lugar, _ b: Lugar, _ c: Lugar, _ d: Lugar) -> Lugar { Rayon(a: a, b: b, clase: .recta).cruces(Rayon(a: c, b: d, clase: .recta)).first ?? a }
}

extension Trazo {
    /// Los vértices de un triángulo con la base acostada desde (x, y): izquierdo, derecho y el de arriba.
    static func tres(_ x: Double, _ y: Double, base: Double, izquierdo: Double, derecho: Double) -> [Lugar] {
        let b = Lugar(x, y), c = Lugar(x + base, y), cruces = Circulo(centro: b, radio: izquierdo).cruces(Circulo(centro: c, radio: derecho))
        return [b, c, cruces.min { $0.y < $1.y } ?? b.hacia(c, 0.5)]
    }

    /// Lo que mide un lado, escrito por fuera: del otro lado de `adentro`.
    static func medida(_ t: String, _ a: Lugar, _ b: Lugar, adentro: Lugar, _ tinta: Tinta = .gis, _ tam: Double = 32, lejos: Double = 26, en inicio: Double = 0) -> Trazo {
        let m = a.hacia(b, 0.5), g = a.rumbo(a: b) + 90, p = m.a(lejos, g), q = m.a(lejos, g + 180), fuera = p.distancia(a: adentro) > q.distancia(a: adentro) ? p : q
        return texto(t, fuera.x, fuera.y + tam * 0.32, tam, tinta, en: inicio)
    }

    /// Las rayitas que dicen cuáles lados son iguales.
    static func rayitas(_ a: Lugar, _ b: Lugar, _ cuantas: Int = 1, _ tinta: Tinta = .amarillo, largo: Double = 11, en inicio: Double = 0) -> [Trazo] {
        let g = a.rumbo(a: b), m = a.hacia(b, 0.5)
        return (0..<cuantas).map { i in
            let p = m.a((Double(i) - Double(cuantas - 1) / 2) * (largo < 9 ? 7 : 10), g)
            return seg(p.a(largo, g + 90), p.a(largo, g - 90), tinta, grosor: largo < 9 ? 3.5 : 5, en: inicio, dura: 0.2)
        }
    }

    /// El ángulo de `v` entre los lados que van a `p` y a `q`, pintado.
    static func entre(_ v: Lugar, _ p: Lugar, _ q: Lugar, _ r: Double, _ tinta: Tinta, en inicio: Double = 0) -> Trazo {
        let (g, abre) = apertura(v, p, q)
        return Trazo.abre(v, r, abre, giro: g, tinta, en: inicio)
    }

    /// Los grados de ese ángulo, escritos adentro.
    static func mideEntre(_ t: String, _ v: Lugar, _ p: Lugar, _ q: Lugar, _ r: Double, _ tinta: Tinta = .gis, _ tam: Double = 28, en inicio: Double = 0) -> Trazo {
        let (g, abre) = apertura(v, p, q)
        return grados(t, v, r, g + abre / 2, tinta, tam, en: inicio)
    }

    /// Dónde empieza y cuánto se abre el ángulo de `v`, siempre por adentro.
    static func apertura(_ v: Lugar, _ p: Lugar, _ q: Lugar) -> (giro: Double, abre: Double) {
        let g = v.rumbo(a: p), d = (v.rumbo(a: q) - g + 720).truncatingRemainder(dividingBy: 360)
        return d <= 180 ? (g, d) : (g + d, 360 - d)
    }

    /// Los tres ángulos de una figura de tres lados, cada uno con su tinta.
    static func esquinas(_ t: [Lugar], _ r: Double, _ tintas: [Tinta] = [.amarillo, .rosa, .gis], en inicio: Double = 0) -> [Trazo] {
        (0..<3).map { i in entre(t[i], t[(i + 1) % 3], t[(i + 2) % 3], r, tintas[i], en: inicio + Double(i) * 0.25) }
    }

    /// Un lápiz: la goma está en `cola` y la punta mira hacia `g`.
    static func lapiz(_ cola: Lugar, _ g: Double, _ largo: Double = 96, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        let cuello = cola.a(largo - 20, g)
        return [seg(cola, cuello, tinta, grosor: 13, en: inicio, dura: 0.3), seg(cuello, cola.a(largo - 7, g), .gis, grosor: 8, en: inicio + 0.3, dura: 0.1), seg(cuello, cola.a(largo, g), .gis, grosor: 4, en: inicio + 0.3, dura: 0.1)]
    }

    /// La altura desde `v` hasta la recta de `a` y `b`, con su cuadrito.
    static func altura(_ v: Lugar, _ a: Lugar, _ b: Lugar, _ tinta: Tinta = .amarillo, grosor: Double = 6, cuadro: Double = 24, en inicio: Double = 0) -> [Trazo] {
        let p = v.pie(a, b)
        return [seg(v, p, tinta, grosor: grosor, en: inicio), cuadrito(p, giro: p.rumbo(a: v) - 90, cuadro, tinta, en: inicio + 0.4)]
    }

    /// Una opción de una pregunta: el texto queda a la derecha del lugar que se toca.
    static func opciones(_ textos: [String], x: Double = 206, _ tam: Double = 46) -> [Trazo] {
        textos.enumerated().map { i, t in texto(t, x, 170 + Double(i) * 90, tam, en: Double(i) * 0.2) }
    }

    /// Los vértices de un triángulo con la base acostada, si se saben sus dos ángulos de abajo.
    static func conAngulos(_ b: Lugar, base: Double, _ izquierdo: Double, _ derecho: Double) -> [Lugar] {
        let lado = base * sin(derecho * .pi / 180) / sin((180 - izquierdo - derecho) * .pi / 180)
        return [b, Lugar(b.x + base, b.y), b.a(lado, izquierdo)]
    }

    /// Las tres puntas recortadas y puestas en un mismo lugar, una junto a otra.
    static func juntas(_ t: [Lugar], en o: Lugar, _ r: Double, en inicio: Double = 0) -> [Trazo] {
        let abren = [apertura(t[1], t[2], t[0]).abre, apertura(t[2], t[0], t[1]).abre, apertura(t[0], t[1], t[2]).abre]
        let tintas: [Tinta] = [.rosa, .gis, .amarillo]
        var g = 0.0, r2: [Trazo] = []
        for i in 0..<3 {
            r2.append(abre(o, r, abren[i], giro: g, tintas[i], en: inicio + Double(i) * 0.3))
            g += abren[i]
        }
        return r2
    }

    // MARK: Cuatro lados

    /// Las flechitas que dicen cuáles lados son paralelos.
    static func paralelos(_ a: Lugar, _ b: Lugar, _ cuantas: Int = 1, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        let g = a.rumbo(a: b), m = a.hacia(b, 0.5)
        return (0..<cuantas).flatMap { i in
            let p = m.a((Double(i) - Double(cuantas - 1) / 2) * 13 + 5, g)
            return [seg(p.a(15, g + 145), p, tinta, grosor: 5, en: inicio, dura: 0.15), seg(p, p.a(15, g - 145), tinta, grosor: 5, en: inicio + 0.15, dura: 0.15)]
        }
    }

    /// Las letras de una figura, por fuera de cada vértice.
    static func nombres(_ p: [Lugar], _ tinta: Tinta = .gis, _ tam: Double = 34, lejos: Double = 26, letras: [String] = ["A", "B", "C", "D"], en inicio: Double = 0) -> [Trazo] {
        let c = Lugar.centro(p)
        return zip(p, letras).map { v, t in
            let q = v.a(lejos, c.rumbo(a: v))
            return texto(t, q.x, q.y + tam * 0.32, tam, tinta, en: inicio)
        }
    }

    /// El ángulo de un vértice de la figura, pintado.
    static func esquina(_ p: [Lugar], _ i: Int, _ r: Double, _ tinta: Tinta, en inicio: Double = 0) -> Trazo { entre(p[i], p[(i + 1) % p.count], p[(i + p.count - 1) % p.count], r, tinta, en: inicio) }

    /// Los grados de un vértice de la figura.
    static func mideEsquina(_ t: String, _ p: [Lugar], _ i: Int, _ r: Double, _ tinta: Tinta = .gis, _ tam: Double = 28, en inicio: Double = 0) -> Trazo {
        mideEntre(t, p[i], p[(i + 1) % p.count], p[(i + p.count - 1) % p.count], r, tinta, tam, en: inicio)
    }

    /// Un cuadrito en cada vértice.
    static func rectos(_ p: [Lugar], _ lado: Double = 22, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        p.indices.map { i in cuadrito(p[i], giro: apertura(p[i], p[(i + 1) % p.count], p[(i + p.count - 1) % p.count]).giro, lado, tinta, en: inicio + Double(i) * 0.12) }
    }

    /// Rayitas en los cuatro lados: las que se piden para el primero y el segundo, y se repiten en sus opuestos.
    static func iguales(_ p: [Lugar], _ uno: Int = 1, _ dos: Int = 2, _ tinta: Tinta = .gis, largo: Double = 11, en inicio: Double = 0) -> [Trazo] {
        (0..<4).flatMap { i in rayitas(p[i], p[(i + 1) % 4], i.isMultiple(of: 2) ? uno : dos, tinta, largo: largo, en: inicio + Double(i) * 0.12) }
    }

    static func diagonales(_ p: [Lugar], _ una: Tinta = .amarillo, _ otra: Tinta = .rosa, grosor: Double = 6, en inicio: Double = 0) -> [Trazo] {
        [seg(p[0], p[2], una, grosor: grosor, en: inicio), seg(p[1], p[3], otra, grosor: grosor, en: inicio + 0.3)]
    }
}

extension Lugar {
    static func centro(_ p: [Lugar]) -> Lugar { Lugar(p.map(\.x).reduce(0, +) / Double(p.count), p.map(\.y).reduce(0, +) / Double(p.count)) }

    /// Los vértices de un paralelogramo, desde el de abajo a la izquierda y dando la vuelta.
    static func paralelogramo(_ a: Lugar, _ ancho: Double, _ lado: Double, _ grados: Double) -> [Lugar] {
        let d = a.a(lado, grados)
        return [a, Lugar(a.x + ancho, a.y), Lugar(d.x + ancho, d.y), d]
    }

    /// La misma figura, girada sobre su centro.
    static func girada(_ p: [Lugar], _ grados: Double) -> [Lugar] {
        let c = centro(p)
        return p.map { c.a(c.distancia(a: $0), c.rumbo(a: $0) + grados) }
    }
}
