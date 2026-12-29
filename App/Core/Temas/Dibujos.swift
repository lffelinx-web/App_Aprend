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
}
