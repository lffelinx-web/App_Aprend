import Foundation

// Dibujos con gis que comparten varias clases.
extension Trazo {
    static func circulo(_ x: Double, _ y: Double, _ r: Double) -> String {
        let k = r * 0.5523
        return "M\(x - r) \(y)C\(x - r) \(y - k) \(x - k) \(y - r) \(x) \(y - r)C\(x + k) \(y - r) \(x + r) \(y - k) \(x + r) \(y)C\(x + r) \(y + k) \(x + k) \(y + r) \(x) \(y + r)C\(x - k) \(y + r) \(x - r) \(y + k) \(x - r) \(y)"
    }

    /// Conchas o fichas sueltas en un renglón.
    static func bolitas(_ cuantas: Int, x: Double, y: Double, r: Double = 13, paso: Double = 34, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        (0..<cuantas).map { Trazo(forma: .relleno(circulo(x + Double($0) * paso, y, r)), tinta: tinta, inicio: inicio + Double($0) * 0.15, duracion: 0.3) }
    }

    /// Charolas cuadradas con conchas adentro, en renglones de dos.
    static func charolas(_ cuantas: Int, de panes: Int, x: Double, y: Double, lado: Double = 78, paso: Double = 92, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        (0..<cuantas).flatMap { i -> [Trazo] in
            let cx = x + Double(i) * paso, cuando = inicio + Double(i) * 0.4, filas = Double((panes + 1) / 2)
            let conchas = (0..<panes).map { k -> String in
                let ultima = panes % 2 == 1 && k == panes - 1
                return circulo(cx + lado * (ultima ? 0.5 : k % 2 == 0 ? 0.3 : 0.7), y + lado * (Double(k / 2) + 0.5) / filas * 0.84 + lado * 0.08, min(lado * 0.15, lado * 0.36 / filas)) + "Z"
            }
            return [linea("M\(cx) \(y)h\(lado)v\(lado)h-\(lado)z", grosor: 3.5, en: cuando, dura: 0.3), Trazo(forma: .relleno(conchas.joined()), tinta: tinta, inicio: cuando + 0.25, duracion: 0.3)]
        }
    }

    /// Mesas vistas desde arriba, con sus sillas. Las de las puntas pueden llevar otro color.
    static func mesas(_ cuantas: Int, x: Double, y: Double, lado: Double = 46, separadas: Bool = false, _ tinta: Tinta = .amarillo, puntas: Tinta? = nil, en inicio: Double = 0) -> [Trazo] {
        let paso = separadas ? lado + 44 : lado, s = 13.0
        func silla(_ cx: Double, _ cy: Double) -> String { "M\(cx - s / 2) \(cy - s / 2)h\(s)v\(s)h-\(s)z" }
        var tablas = "", lados = "", orillas = ""
        for i in 0..<cuantas {
            let mx = x + Double(i) * paso
            tablas += "M\(mx) \(y)h\(lado)v\(lado)h-\(lado)z"
            lados += silla(mx + lado / 2, y - 14) + silla(mx + lado / 2, y + lado + 14)
            if separadas || i == 0 { orillas += silla(mx - 14, y + lado / 2) }
            if separadas || i == cuantas - 1 { orillas += silla(mx + lado + 14, y + lado / 2) }
        }
        return [linea(tablas, en: inicio, dura: 0.7), Trazo(forma: .relleno(lados), tinta: tinta, inicio: inicio + 0.6), Trazo(forma: .relleno(orillas), tinta: puntas ?? tinta, inicio: inicio + 0.6 + (puntas == nil ? 0 : 0.4))]
    }

    /// La caja que guarda un número.
    static func caja(x: Double, y: Double, lado: Double = 76, _ adentro: String, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        [linea("M\(x) \(y)h\(lado)v\(lado)h-\(lado)zM\(x - 6) \(y)h\(lado + 12)", en: inicio, dura: 0.5), texto(adentro, x + lado / 2, y + lado * 0.7, lado * 0.62, tinta, en: inicio + 0.4)]
    }

    /// Una subrayada que señala una parte de la cuenta.
    static func subraya(_ x1: Double, _ x2: Double, y: Double, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> Trazo {
        linea("M\(x1) \(y)H\(x2)", tinta, grosor: 6, en: inicio, dura: 0.3)
    }

    // MARK: Balanza

    /// La barra de la balanza con su apoyo. `cae` es cuánto baja la orilla derecha.
    static func balanza(y: Double, cae: Double = 0, en inicio: Double = 0) -> [Trazo] {
        [linea("M24 \(y - cae)L318 \(y + cae)", grosor: 5, en: inicio, dura: 0.4), linea("M171 \(y + 4)L146 \(y + 44)H196Z", en: inicio + 0.3, dura: 0.3)]
    }

    /// Fichas amontonadas en renglones, de abajo hacia arriba. `y` es donde se apoyan.
    static func monton(_ cuantas: Int, x: Double, y: Double, columnas: Int = 4, r: Double = 9, _ tinta: Tinta = .rosa, en inicio: Double = 0) -> [Trazo] {
        let bolas = (0..<cuantas).map { circulo(x + Double($0 % columnas) * (r * 2 + 5), y - r - 3 - Double($0 / columnas) * (r * 2 + 4), r) + "Z" }
        return [Trazo(forma: .relleno(bolas.joined()), tinta: tinta, inicio: inicio, duracion: 0.4)]
    }

    // MARK: Barra doble

    /// Una barra con un letrero arriba y otro abajo de cada raya. Un letrero vacío no se escribe.
    static func barraDoble(y: Double, partes: Int, llenas: Int, arriba: [String], abajo: [String], tam: Double = 28, _ tinta: Tinta = .amarillo, alto: Double = 56, en inicio: Double = 0) -> [Trazo] {
        let x = 26.0, ancho = 270.0, p = ancho / Double(partes)
        func letreros(_ t: [String], _ y: Double, _ tinta: Tinta, _ cuando: Double) -> [Trazo] {
            zip(t, 1...).filter { !$0.0.isEmpty }.map { texto($0, x + p * Double($1), y, tam, tinta, en: cuando) }
        }
        return barra(x: x, y: y, ancho: ancho, alto: alto, partes: partes, llenas: llenas, tinta, en: inicio)
            + letreros(arriba, y - 14, .amarillo, inicio + 0.7) + letreros(abajo, y + alto + 32, .rosa, inicio + 1)
    }

    // MARK: Plano

    /// Dónde cae un punto en el pizarrón.
    struct Ejes {
        /// El cruce de los ejes, y cuánto mide cada paso.
        var x = 48.0
        var y = 356.0
        var pasoX = 52.0
        var pasoY = 34.0
        var derecha = 5
        var arriba = 9
        var izquierda = 0
        var abajo = 0

        func en(_ px: Double, _ py: Double) -> (x: Double, y: Double) { (x + px * pasoX, y - py * pasoY) }

        /// Los dos ejes con sus rayitas. `cadaY` dice cada cuántas se escribe un número.
        func trazos(cadaY: Int = 2, numeros: Bool = true, en inicio: Double = 0) -> [Trazo] {
            let (x0, y0) = (x - Double(izquierda) * pasoX - (izquierda > 0 ? 14 : 0), y + Double(abajo) * pasoY + (abajo > 0 ? 14 : 0))
            var rayas = ""
            for i in -izquierda...derecha where i != 0 { rayas += "M\(x + Double(i) * pasoX) \(y - 6)v12" }
            for j in -abajo...arriba where j != 0 { rayas += "M\(x - 6) \(y - Double(j) * pasoY)h12" }
            var r = [Trazo.linea("M\(x0) \(y)H\(x + Double(derecha) * pasoX + 14)", en: inicio, dura: 0.3), .linea("M\(x) \(y0)V\(y - Double(arriba) * pasoY - 12)", en: inicio + 0.2, dura: 0.3),
                     .linea(rayas, grosor: 2.5, en: inicio + 0.4, dura: 0.3)]
            guard numeros else { return r }
            for i in -izquierda...derecha where i != 0 { r.append(.texto("\(i)", x + Double(i) * pasoX, y + 30, 24, en: inicio + 0.5)) }
            for j in -abajo...arriba where j != 0 && j.isMultiple(of: cadaY) { r.append(.texto("\(j)", x - 12, y - Double(j) * pasoY + 8, 24, ancla: .fin, en: inicio + 0.5)) }
            return r
        }

        func punto(_ px: Double, _ py: Double, _ tinta: Tinta = .amarillo, r: Double = 9, en inicio: Double = 0) -> Trazo {
            let p = en(px, py)
            return Trazo(forma: .relleno(Trazo.circulo(p.x, p.y, r) + "Z"), tinta: tinta, inicio: inicio, duracion: 0.3)
        }

        /// Un tramo de recta entre dos puntos.
        func recta(_ a: (Double, Double), _ b: (Double, Double), _ tinta: Tinta = .amarillo, grosor: Double = 5, en inicio: Double = 0, dura: Double = 0.7) -> Trazo {
            let p = en(a.0, a.1), q = en(b.0, b.1)
            return .linea("M\(p.x) \(p.y)L\(q.x) \(q.y)", tinta, grosor: grosor, en: inicio, dura: dura)
        }

        func flecha(_ a: (Double, Double), _ b: (Double, Double), _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> Trazo {
            let p = en(a.0, a.1), q = en(b.0, b.1)
            return Trazo.flecha(p.x, p.y, q.x, q.y, tinta, en: inicio)
        }
    }

    /// Una tachadura sobre algo que no es verdad.
    static func tacha(_ x1: Double, _ x2: Double, y: Double, _ tinta: Tinta = .rosa, en inicio: Double = 0) -> Trazo {
        linea("M\(x1) \(y + 14)L\(x2) \(y - 14)", tinta, grosor: 6, en: inicio, dura: 0.3)
    }

    /// Una palomita: está bien.
    static func palomita(_ x: Double, _ y: Double, _ tinta: Tinta = .rosa, en inicio: Double = 0) -> Trazo {
        linea("M\(x - 26) \(y - 4)L\(x - 6) \(y + 18)L\(x + 30) \(y - 26)", tinta, grosor: 7, en: inicio, dura: 0.4)
    }
}
