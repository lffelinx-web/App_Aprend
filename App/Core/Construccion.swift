import Foundation

/// Un lugar en la hoja donde se traza. La hoja mide 350 × 300.
struct Lugar: Hashable {
    static let ancho = 350.0
    static let alto = 300.0

    let x: Double
    let y: Double
    init(_ x: Double, _ y: Double) { (self.x, self.y) = (x, y) }

    func distancia(a otro: Lugar) -> Double { hypot(x - otro.x, y - otro.y) }
    /// El lugar que está a `r` de este, abierto `grados` desde la derecha.
    func a(_ r: Double, _ grados: Double) -> Lugar { Lugar(x + r * cos(grados * .pi / 180), y - r * sin(grados * .pi / 180)) }
    /// Un punto del camino hacia `otro`: 0 es este y 1 es el otro.
    func hacia(_ otro: Lugar, _ parte: Double) -> Lugar { Lugar(x + (otro.x - x) * parte, y + (otro.y - y) * parte) }
    var enLaHoja: Bool { (4...Self.ancho - 4).contains(x) && (4...Self.alto - 4).contains(y) }
}

struct Circulo: Equatable {
    let centro: Lugar
    let radio: Double

    func cruces(_ c: Circulo) -> [Lugar] {
        let d = centro.distancia(a: c.centro)
        guard d > 0.5, d < radio + c.radio, d > abs(radio - c.radio) else { return [] }
        let a = (radio * radio - c.radio * c.radio + d * d) / (2 * d), h = max(0, radio * radio - a * a).squareRoot(), m = centro.hacia(c.centro, a / d)
        let (ux, uy) = ((c.centro.x - centro.x) / d, (c.centro.y - centro.y) / d)
        return [Lugar(m.x + uy * h, m.y - ux * h), Lugar(m.x - uy * h, m.y + ux * h)]
    }
}

struct Rayon: Equatable {
    enum Clase { case segmento, semirrecta, recta }

    let a: Lugar
    let b: Lugar
    var clase = Clase.segmento

    /// Qué partes del camino de `a` a `b` le tocan.
    private func llega(_ t: Double) -> Bool {
        switch clase {
        case .segmento: (-0.001...1.001).contains(t)
        case .semirrecta: t >= -0.001
        case .recta: true
        }
    }

    /// Qué tan lejos queda un lugar de la raya, si siguiera sin fin.
    func distancia(a p: Lugar) -> Double { abs((b.x - a.x) * (a.y - p.y) - (a.x - p.x) * (b.y - a.y)) / a.distancia(a: b) }

    func cruces(_ c: Circulo) -> [Lugar] {
        let (dx, dy) = (b.x - a.x, b.y - a.y), (fx, fy) = (a.x - c.centro.x, a.y - c.centro.y)
        let A = dx * dx + dy * dy, B = 2 * (fx * dx + fy * dy), C = fx * fx + fy * fy - c.radio * c.radio, D = B * B - 4 * A * C
        guard D > 0 else { return [] }
        return [(-B - D.squareRoot()) / (2 * A), (-B + D.squareRoot()) / (2 * A)].filter(llega).map { a.hacia(b, $0) }
    }

    func cruces(_ r: Rayon) -> [Lugar] {
        let (ux, uy) = (b.x - a.x, b.y - a.y), (vx, vy) = (r.b.x - r.a.x, r.b.y - r.a.y), d = ux * vy - uy * vx
        guard abs(d) > 0.001 else { return [] }
        let t = ((r.a.x - a.x) * vy - (r.a.y - a.y) * vx) / d, s = ((r.a.x - a.x) * uy - (r.a.y - a.y) * ux) / d
        return llega(t) && r.llega(s) ? [a.hacia(b, t)] : []
    }

    /// La raya como se dibuja: las que no terminan llegan hasta la orilla de la hoja.
    var dibujada: (Lugar, Lugar) {
        let lejos = 700 / a.distancia(a: b)
        return (clase == .recta ? a.hacia(b, -lejos) : a, clase == .segmento ? b : a.hacia(b, lejos))
    }
}

/// Un trazo con regla y compás, como en la libreta.
struct Construccion {
    enum Accion: Equatable {
        /// Clavar el compás en un lugar, abrirlo hasta otro y trazar.
        case abrir(Lugar, hasta: Lugar)
        /// Clavarlo en otro lugar sin cambiar la abertura.
        case clavar(Lugar)
        /// Unir dos lugares con la regla.
        case unir(Lugar, Lugar)
    }

    enum Meta {
        /// Una raya que pase por alguna de estas parejas.
        case raya([(Lugar, Lugar)])
        case circulo(Circulo)
    }

    struct Nombrado: Equatable {
        let nombre: String
        let lugar: Lugar
        init(_ nombre: String, _ lugar: Lugar) { (self.nombre, self.lugar) = (nombre, lugar) }
    }

    /// Lo que ya viene dibujado.
    let puntos: [Nombrado]
    let rayas: [Rayon]
    let metas: [Meta]
    /// Una forma de hacerlo. Hay más, y todas las que lleguen a la meta valen.
    let solucion: [Accion]
    /// Lo que dice Gis después de cada trazo. Si es corta, se queda en la última.
    var guias: [String] = []
    /// Cómo quedan las rayas de la regla.
    var regla = Rayon.Clase.recta
    /// Lugares que se nombran al terminar.
    var alFinal: [Nombrado] = []
    /// Dónde poner el cuadrito de ángulo recto al terminar, y hacia dónde mira.
    var recto: (Lugar, giro: Double)?

    /// La hoja después de varios trazos.
    func mesa(_ acciones: [Accion]) -> Mesa {
        var m = Mesa(base: rayas, puntos: puntos.map(\.lugar))
        acciones.forEach { m.hacer($0, regla: regla) }
        return m
    }
}

/// Lo que hay en la hoja. Donde dos trazos se cruzan, nace un punto que se puede usar.
struct Mesa {
    let base: [Rayon]
    private(set) var puntos: [Lugar]
    private(set) var circulos: [Circulo] = []
    private(set) var unidas: [Rayon] = []
    /// Cuánto quedó abierto el compás.
    private(set) var abertura: Double?
    private(set) var clavado: Lugar?

    init(base: [Rayon], puntos: [Lugar]) { (self.base, self.puntos) = (base, puntos) }

    mutating func hacer(_ a: Construccion.Accion, regla: Rayon.Clase) {
        switch a {
        case let .abrir(centro, hasta):
            abertura = centro.distancia(a: hasta)
            trazar(centro)
        case let .clavar(centro): trazar(centro)
        case let .unir(p, q):
            // Una semirrecta empieza en el punto que ya estaba, aunque se toque al revés.
            let alReves = regla == .semirrecta && base.contains { $0.a == q } && !base.contains { $0.a == p }
            let r = Rayon(a: alReves ? q : p, b: alReves ? p : q, clase: regla)
            nacer(base.flatMap { $0.cruces(r) })
            unidas.append(r)
        }
    }

    private mutating func trazar(_ centro: Lugar) {
        guard let abertura else { return }
        clavado = centro
        let c = Circulo(centro: centro, radio: abertura)
        guard !circulos.contains(c) else { return }
        nacer((base + unidas).flatMap { $0.cruces(c) } + circulos.flatMap { $0.cruces(c) })
        circulos.append(c)
    }

    private mutating func nacer(_ nuevos: [Lugar]) {
        for p in nuevos where p.enLaHoja && !puntos.contains(where: { $0.distancia(a: p) < 1.5 }) { puntos.append(p) }
    }

    /// El punto más cercano, si está al alcance.
    func punto(cerca p: Lugar, a alcance: Double) -> Lugar? {
        puntos.min { $0.distancia(a: p) < $1.distancia(a: p) }.flatMap { $0.distancia(a: p) <= alcance ? $0 : nil }
    }

    func cumple(_ meta: Construccion.Meta) -> Bool {
        switch meta {
        case let .raya(parejas): unidas.contains { r in parejas.contains { r.distancia(a: $0.0) < 2 && r.distancia(a: $0.1) < 2 } }
        case let .circulo(c): circulos.contains { $0.centro.distancia(a: c.centro) < 2 && abs($0.radio - c.radio) < 3 }
        }
    }
}

// MARK: Los trazos de la clase

extension Construccion {
    /// Copiar AB sobre una raya que empieza en C, una o dos veces.
    static func copiar(_ a: Lugar, _ b: Lugar, desde c: Lugar, giro: Double = 0, veces: Int = 1, guias: [String]) -> Construccion {
        let r = a.distancia(a: b), centros = (0..<veces).map { c.a(r * Double($0), giro) }
        return Construccion(puntos: [.init("A", a), .init("B", b), .init("C", c)], rayas: [Rayon(a: a, b: b), Rayon(a: c, b: c.a(100, giro), clase: .semirrecta)],
                            metas: centros.map { .circulo(Circulo(centro: $0, radio: r)) }, solucion: [.abrir(a, hasta: b)] + centros.map { .clavar($0) }, guias: guias,
                            alFinal: zip(["D", "E"], centros).map { .init($0.0, $0.1.a(r, giro)) })
    }

    /// Todos los puntos que están tan lejos de A como B.
    static func circulo(_ a: Lugar, _ b: Lugar, guias: [String]) -> Construccion {
        Construccion(puntos: [.init("A", a), .init("B", b)], rayas: [Rayon(a: a, b: b)], metas: [.circulo(Circulo(centro: a, radio: a.distancia(a: b)))], solucion: [.abrir(a, hasta: b)], guias: guias)
    }

    static func mediatriz(_ a: Lugar, _ b: Lugar, guias: [String]) -> Construccion {
        let r = a.distancia(a: b) * 0.68, x = Circulo(centro: a, radio: r).cruces(Circulo(centro: b, radio: r)), m = a.hacia(b, 0.5)
        return Construccion(puntos: [.init("A", a), .init("B", b)], rayas: [Rayon(a: a, b: b)], metas: [.raya([(x[0], x[1])])],
                            solucion: [.abrir(a, hasta: a.hacia(b, 0.68)), .clavar(b), .unir(x[0], x[1])], guias: guias, alFinal: [.init("M", m)],
                            recto: (m, giro: atan2(a.y - b.y, b.x - a.x) * 180 / .pi))
    }

    static func bisectriz(_ v: Lugar, grados: Double, giro: Double = 0, r: Double = 90, guias: [String]) -> Construccion {
        let p = v.a(r, giro), q = v.a(r, giro + grados), cruce = v.a(2 * r * cos(grados * .pi / 360), giro + grados / 2)
        return Construccion(puntos: [.init("A", v)], rayas: [Rayon(a: v, b: p, clase: .semirrecta), Rayon(a: v, b: q, clase: .semirrecta)], metas: [.raya([(v, cruce)])],
                            solucion: [.abrir(v, hasta: p), .clavar(p), .clavar(q), .unir(v, cruce)], guias: guias, regla: .semirrecta)
    }

    static func copiarAngulo(_ v: Lugar, grados: Double, en w: Lugar, r: Double = 80, guias: [String]) -> Construccion {
        let p = v.a(r, 0), q = v.a(r, grados), d = w.a(r, 0), arriba = w.a(r, grados)
        return Construccion(puntos: [.init("A", v), .init("B", w)], rayas: [Rayon(a: v, b: p, clase: .semirrecta), Rayon(a: v, b: q, clase: .semirrecta), Rayon(a: w, b: d, clase: .semirrecta)],
                            metas: [.raya([(w, arriba), (w, w.a(r, -grados))])],
                            solucion: [.abrir(v, hasta: p), .clavar(w), .abrir(p, hasta: q), .clavar(d), .unir(w, arriba)], guias: guias, regla: .semirrecta)
    }

    /// La perpendicular a una recta desde un punto de afuera.
    static func perpendicular(desde p: Lugar, a recta: Rayon, r: Double, guias: [String]) -> Construccion {
        let x = Rayon(a: recta.a, b: recta.b, clase: .recta).cruces(Circulo(centro: p, radio: r)), pie = x[0].hacia(x[1], 0.5), espejo = p.hacia(pie, 2)
        return Construccion(puntos: [.init("P", p)], rayas: [recta], metas: [.raya([(p, pie)])], solucion: [.abrir(p, hasta: x[0]), .clavar(x[0]), .clavar(x[1]), .unir(p, espejo)], guias: guias,
                            recto: (pie, giro: atan2(recta.a.y - recta.b.y, recta.b.x - recta.a.x) * 180 / .pi))
    }

    /// La perpendicular que pasa por un punto de la recta.
    static func perpendicular(en p: Lugar, de recta: Rayon, r: Double, guias: [String]) -> Construccion {
        let x = recta.cruces(Circulo(centro: p, radio: r)), y = Circulo(centro: x[0], radio: 2 * r).cruces(Circulo(centro: x[1], radio: 2 * r))
        return Construccion(puntos: [.init("P", p)], rayas: [recta], metas: [.raya([(y[0], y[1])])], solucion: [.abrir(p, hasta: x[0]), .abrir(x[0], hasta: x[1]), .clavar(x[1]), .unir(y[0], y[1])], guias: guias,
                            recto: (p, giro: atan2(recta.a.y - recta.b.y, recta.b.x - recta.a.x) * 180 / .pi))
    }

    /// La paralela a AB que pasa por P: desde B se da el mismo paso que de A a P.
    static func paralela(_ a: Lugar, _ b: Lugar, por p: Lugar, guias: [String]) -> Construccion {
        let d = Lugar(p.x + b.x - a.x, p.y + b.y - a.y)
        return Construccion(puntos: [.init("A", a), .init("B", b), .init("P", p)], rayas: [Rayon(a: a, b: b, clase: .recta)], metas: [.raya([(p, d)])],
                            solucion: [.abrir(a, hasta: b), .clavar(p), .abrir(a, hasta: p), .clavar(b), .unir(p, d)], guias: guias, alFinal: [.init("D", d)])
    }
}
