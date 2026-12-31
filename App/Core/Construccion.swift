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

    func pasa(por p: Lugar, _ q: Lugar) -> Bool { distancia(a: p) < 2 && distancia(a: q) < 2 }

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
        /// Los dos lados que faltan, desde las puntas de la base hasta alguna de estas cimas.
        case triangulo(Lugar, Lugar, cimas: [Lugar])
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
    /// Rayas que ayudan a llegar aunque no sean la meta: no cuentan como error.
    var ayudan: [(Lugar, Lugar)] = []
    /// Una forma de hacerlo. Hay más, y todas las que lleguen a la meta valen.
    let solucion: [Accion]
    /// Lo que dice Gis después de cada trazo. Si es corta, se queda en la última.
    var guias: [String] = []
    /// Lo que se buscaba era un círculo: al terminar se resalta entre los demás trazos.
    var resaltaCirculo = false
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

    /// La última raya sirve, aunque todavía no se termine.
    func vaBien(_ m: Mesa) -> Bool { (metas + [.raya(ayudan)]).contains(where: m.vaBien) }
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
            nacer((base + unidas).flatMap { $0.cruces(r) })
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
        case let .raya(parejas): unidas.contains { r in parejas.contains { r.pasa(por: $0.0, $0.1) } }
        case let .circulo(c): circulos.contains { $0.centro.distancia(a: c.centro) < 2 && abs($0.radio - c.radio) < 3 }
        case let .triangulo(b, c, cimas): cimas.contains { a in unidas.contains { $0.pasa(por: b, a) } && unidas.contains { $0.pasa(por: c, a) } }
        }
    }

    /// La última raya todavía no termina, pero va bien.
    func vaBien(_ meta: Construccion.Meta) -> Bool {
        guard let ultima = unidas.last else { return false }
        return switch meta {
        case let .raya(parejas): parejas.contains { ultima.pasa(por: $0.0, $0.1) }
        case .circulo: false
        case let .triangulo(b, c, cimas): cimas.contains { a in unidas.allSatisfy { $0.pasa(por: b, a) || $0.pasa(por: c, a) } }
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
        Construccion(puntos: [.init("A", a), .init("B", b)], rayas: [Rayon(a: a, b: b)], metas: [.circulo(Circulo(centro: a, radio: a.distancia(a: b)))], solucion: [.abrir(a, hasta: b)], guias: guias, resaltaCirculo: true)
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

    /// Un triángulo con su base ya puesta y los otros dos lados sueltos: DE va desde B y FG desde C.
    static func triangulo(_ b: Lugar, _ c: Lugar, _ d: Lugar, _ e: Lugar, _ f: Lugar, _ g: Lugar, guias: [String]) -> Construccion {
        let i = d.distancia(a: e), j = f.distancia(a: g)
        // Al revés sale el mismo triángulo, volteado: también vale.
        let cimas = [(i, j), (j, i)].flatMap { Circulo(centro: b, radio: $0.0).cruces(Circulo(centro: c, radio: $0.1)) }.filter(\.enLaHoja), a = cimas[0].y <= cimas[1 % cimas.count].y ? cimas[0] : cimas[1]
        return Construccion(puntos: [.init("B", b), .init("C", c), .init("D", d), .init("E", e), .init("F", f), .init("G", g)], rayas: [Rayon(a: b, b: c), Rayon(a: d, b: e), Rayon(a: f, b: g)],
                            metas: [.triangulo(b, c, cimas: cimas)], solucion: [.abrir(d, hasta: e), .clavar(b), .abrir(f, hasta: g), .clavar(c), .unir(b, a), .unir(c, a)], guias: guias, regla: .segmento)
    }

    /// Los tres lados miden lo que la base.
    static func equilatero(_ b: Lugar, _ c: Lugar, guias: [String]) -> Construccion {
        let r = b.distancia(a: c), cimas = Circulo(centro: b, radio: r).cruces(Circulo(centro: c, radio: r)).filter(\.enLaHoja), a = cimas.min { $0.y < $1.y }!
        return Construccion(puntos: [.init("B", b), .init("C", c)], rayas: [Rayon(a: b, b: c)], metas: [.triangulo(b, c, cimas: cimas)],
                            solucion: [.abrir(b, hasta: c), .clavar(c), .unir(b, a), .unir(c, a)], guias: guias, regla: .segmento)
    }

    /// El ángulo B ya está puesto. DE y FG se marcan sobre sus lados y se cierra.
    static func ladoAnguloLado(_ v: Lugar, grados: Double, giro: Double = 0, _ d: Lugar, _ e: Lugar, _ f: Lugar, _ g: Lugar, guias: [String]) -> Construccion {
        let i = d.distancia(a: e), j = f.distancia(a: g), p = v.a(i, giro), q = v.a(j, giro + grados)
        return Construccion(puntos: [.init("B", v), .init("D", d), .init("E", e), .init("F", f), .init("G", g)],
                            rayas: [Rayon(a: v, b: v.a(60, giro), clase: .semirrecta), Rayon(a: v, b: v.a(60, giro + grados), clase: .semirrecta), Rayon(a: d, b: e), Rayon(a: f, b: g)],
                            metas: [.raya([(p, q), (v.a(j, giro), v.a(i, giro + grados))])], solucion: [.abrir(d, hasta: e), .clavar(v), .abrir(f, hasta: g), .clavar(v), .unir(p, q)], guias: guias, regla: .segmento)
    }

    /// La altura de A en el triángulo ABC. Si cae afuera, la base ya viene alargada.
    static func altura(_ a: Lugar, _ b: Lugar, _ c: Lugar, r: Double, guias: [String]) -> Construccion {
        let recta = Rayon(a: b, b: c, clase: .recta), x = recta.cruces(Circulo(centro: a, radio: r)), pie = x[0].hacia(x[1], 0.5)
        let base = Rayon(a: b, b: c, clase: Rayon(a: b, b: c).cruces(Circulo(centro: a, radio: r)).count == 2 ? .segmento : .recta)
        return Construccion(puntos: [.init("A", a), .init("B", b), .init("C", c)], rayas: [base, Rayon(a: a, b: b), Rayon(a: a, b: c)], metas: [.raya([(a, pie)])],
                            solucion: [.abrir(a, hasta: x[0]), .clavar(x[0]), .clavar(x[1]), .unir(a, a.hacia(pie, 2))], guias: guias, regla: .segmento, recto: (pie, giro: pie.rumbo(a: a) - 90))
    }

    /// La mediana de A en el triángulo ABC: primero la mitad de BC y luego la raya.
    static func mediana(_ a: Lugar, _ b: Lugar, _ c: Lugar, guias: [String]) -> Construccion {
        let r = b.distancia(a: c) * 0.68, x = Circulo(centro: b, radio: r).cruces(Circulo(centro: c, radio: r)), m = b.hacia(c, 0.5)
        return Construccion(puntos: [.init("A", a), .init("B", b), .init("C", c)], rayas: [Rayon(a: b, b: c), Rayon(a: a, b: b), Rayon(a: a, b: c)], metas: [.raya([(x[0], x[1])]), .raya([(a, m)])],
                            solucion: [.abrir(b, hasta: b.hacia(c, 0.68)), .clavar(c), .unir(x[0], x[1]), .unir(a, m)], guias: guias, regla: .segmento, alFinal: [.init("M", m)])
    }

    /// Con AB y BC puestos, se copian los dos lados que faltan para que los opuestos midan igual.
    static func paralelogramo(_ a: Lugar, _ b: Lugar, _ c: Lugar, guias: [String]) -> Construccion {
        let d = Lugar(a.x + c.x - b.x, a.y + c.y - b.y)
        return Construccion(puntos: [.init("A", a), .init("B", b), .init("C", c)], rayas: [Rayon(a: a, b: b), Rayon(a: b, b: c)], metas: [.triangulo(a, c, cimas: [d])],
                            solucion: [.abrir(b, hasta: c), .clavar(a), .abrir(b, hasta: a), .clavar(c), .unir(a, d), .unir(c, d)], guias: guias, regla: .segmento, alFinal: [.init("D", d)])
    }

    /// El círculo que pasa por A, B y C: su centro es el cruce de dos mediatrices. Sirven cualesquiera dos.
    static func circuncirculo(_ a: Lugar, _ b: Lugar, _ c: Lugar, r: Double, guias: [String]) -> Construccion {
        func mediatriz(_ p: Lugar, _ q: Lugar) -> (Lugar, Lugar) {
            let x = Circulo(centro: p, radio: r).cruces(Circulo(centro: q, radio: r))
            return (x[0], x[1])
        }
        let ab = mediatriz(a, b), bc = mediatriz(b, c), o = Lugar.cruce(ab.0, ab.1, bc.0, bc.1)
        return Construccion(puntos: [.init("A", a), .init("B", b), .init("C", c)], rayas: [Rayon(a: a, b: b), Rayon(a: b, b: c), Rayon(a: c, b: a)], metas: [.circulo(Circulo(centro: o, radio: o.distancia(a: a)))],
                            ayudan: [ab, bc, mediatriz(c, a)], solucion: [.abrir(a, hasta: a.hacia(b, r / a.distancia(a: b))), .clavar(b), .clavar(c), .unir(ab.0, ab.1), .unir(bc.0, bc.1), .abrir(o, hasta: a)], guias: guias, resaltaCirculo: true, alFinal: [.init("O", o)])
    }
}
