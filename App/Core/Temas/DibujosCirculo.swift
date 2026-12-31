import Foundation

// Dibujos con gis del tema del círculo, el perímetro y el área.
extension Trazo {
    private static func n(_ x: Double) -> String { String(format: "%.1f", x) }

    /// La orilla de un círculo, de un solo trazo.
    static func rueda(_ c: Lugar, _ r: Double, _ tinta: Tinta = .gis, grosor: Double = 5, en inicio: Double = 0, dura: Double = 0.7) -> Trazo {
        arco(c, r, 90, 450, tinta, grosor: grosor, en: inicio, dura: dura)
    }

    /// Lo de adentro de una figura de lados rectos.
    static func pinta(_ p: [Lugar], _ tinta: Tinta, en inicio: Double = 0) -> Trazo {
        Trazo(forma: .relleno("M" + p.map { "\(n($0.x)) \(n($0.y))" }.joined(separator: "L") + "Z"), tinta: tinta, inicio: inicio, duracion: 0.4)
    }

    /// Un rectángulo, desde su esquina de arriba a la izquierda.
    static func caja(_ x: Double, _ y: Double, _ w: Double, _ h: Double) -> [Lugar] { [Lugar(x, y + h), Lugar(x + w, y + h), Lugar(x + w, y), Lugar(x, y)] }

    /// Una figura regular parada en uno de sus lados.
    static func regular(_ lados: Int, _ c: Lugar, _ r: Double) -> [Lugar] {
        (0..<lados).map { c.a(r, 270 - 180 / Double(lados) + 360 / Double(lados) * Double($0)) }
    }

    /// Un círculo en rebanadas: las de arriba, amarillas, y las de abajo, rosas.
    static func pastel(_ c: Lugar, _ r: Double, _ partes: Int, en inicio: Double = 0) -> [Trazo] {
        let g = 360 / Double(partes)
        return (0..<partes).map { i in rebanada(c, r, Double(i) * g + g / 2, g, i < partes / 2 ? .amarillo : .rosa, en: inicio + Double(i) * 0.05) }
    }

    /// Las mismas rebanadas en fila: las rosas con la punta arriba y las amarillas con la punta abajo, acomodadas entre ellas.
    static func enFila(x: Double, y: Double, _ r: Double, _ partes: Int, en inicio: Double = 0) -> [Trazo] {
        let g = 360 / Double(partes)
        var punta = Lugar(x, y), salida: [Trazo] = []
        for i in 0..<partes {
            let baja = i.isMultiple(of: 2)
            salida.append(rebanada(punta, r, baja ? 270 : 90, g, baja ? .rosa : .amarillo, en: inicio + Double(i) * 0.08))
            punta = baja ? punta.a(r, 270 + g / 2) : punta.a(r, 90 - g / 2)
        }
        return salida
    }

    /// Una rebanada que mira hacia `hacia`. Es un poquito más delgada, para que se vea dónde termina.
    private static func rebanada(_ c: Lugar, _ r: Double, _ hacia: Double, _ g: Double, _ tinta: Tinta, en inicio: Double) -> Trazo {
        sector(x: c.x, y: c.y, r: r, grados: g - 2, giro: hacia - g / 2 + 1, tinta, en: inicio)
    }
}

extension Construccion {
    /// El círculo del que solo se conoce un diámetro. Sin el centro a la vista, primero hay que hallarlo con la mediatriz.
    static func conDiametro(_ a: Lugar, _ b: Lugar, centro: Bool, guias: [String]) -> Construccion {
        let o = a.hacia(b, 0.5), r = a.distancia(a: b) * 0.68, x = Circulo(centro: a, radio: r).cruces(Circulo(centro: b, radio: r))
        let busca: [Accion] = [.abrir(a, hasta: a.hacia(b, 0.68)), .clavar(b), .unir(x[0], x[1])]
        return Construccion(puntos: [.init("A", a), .init("B", b)] + (centro ? [.init("O", o)] : []), rayas: [Rayon(a: a, b: b)], metas: [.circulo(Circulo(centro: o, radio: o.distancia(a: a)))],
                            ayudan: centro ? [] : [(x[0], x[1])], solucion: (centro ? [] : busca) + [.abrir(o, hasta: a)], guias: guias, resaltaCirculo: true, alFinal: centro ? [] : [.init("O", o)])
    }
}
