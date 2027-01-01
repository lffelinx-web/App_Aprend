import SwiftUI

/// Lo que se levanta al abrir el libro: un dibujo del tema en el que se va. Mide 180 × 130 y se apoya en y = 0.
enum Levantado {
    static func dibujar(_ id: String?, _ gc: GraphicsContext) {
        Lienzo(gc: gc).en(90, 116) { l in
            switch id {
            case "signos": signos(l)
            case "fracciones": fracciones(l)
            case "jerarquia": jerarquia(l)
            case "sucesiones": sucesiones(l)
            case "algebra": algebra(l)
            case "ecuaciones": ecuaciones(l)
            case "proporciones": proporciones(l)
            case "graficas": graficas(l)
            case "angulos": angulos(l)
            case "triangulos": triangulos(l)
            case "circulo": circulo(l)
            case "datos": datos(l)
            default: figuras(l)
            }
        }
    }

    /// Una ficha parada en la hoja.
    private static func ficha(_ l: Lienzo, _ t: String, _ x: Double, _ color: Color) {
        sombra(l, x, 23)
        l.rect(x - 24, -51, 48, 51, .white, radio: 11)
        l.rect(x - 21, -48, 42, 45, color, radio: 9)
        l.texto(t, x, -25.5, 24, .white)
    }

    private static func sombra(_ l: Lienzo, _ x: Double, _ ancho: Double) {
        l.forma("M\(x - ancho) -1L\(x - ancho - 5) 10H\(x + ancho + 5)L\(x + ancho) -1Z", .black.opacity(0.16))
    }

    private static func signos(_ l: Lienzo) {
        sombra(l, 0, 76)
        l.rect(-80, -62, 160, 62, .white, radio: 11)
        l.linea("M-68 -40H68M-60 -46L-68 -40L-60 -34M60 -46L68 -40L60 -34", .tinta, 3.5, redonda: true)
        l.linea("M-40 -46V-34M0 -46V-34M40 -46V-34", .tinta, 3.5, redonda: true)
        l.elipse(-40, -40, 8, 8, .rosa)
        l.elipse(40, -40, 8, 8, .verde)
        l.texto("−1", -43, -16, 21)
        l.texto("0", 0, -16, 21)
        l.texto("1", 40, -16, 21)
    }

    private static func fracciones(_ l: Lienzo) {
        sombra(l, -38, 30)
        l.elipse(-38, -43, 44, 44, .white)
        l.elipse(-38, -43, 39, 39, .rosa)
        l.forma("M-38 -43V-82C-16.5 -82 1 -64.5 1 -43Z", .white)
        l.linea("M-38 -82V-4M-77 -43H1", .tinta, 3.5)
        l.aro(-38, -43, 39, .tinta, 3.5)
        sombra(l, 48, 24)
        l.rect(22, -76, 52, 76, .white, radio: 11)
        l.texto("3", 48, -56, 27)
        l.linea("M34 -38H62", .tinta, 3.5, redonda: true)
        l.texto("4", 48, -19, 27)
    }

    private static func jerarquia(_ l: Lienzo) {
        ficha(l, "+", -56, .rosa)
        ficha(l, "×", 0, .verde)
        ficha(l, "÷", 56, Color(hex: 0x5B2A8C))
    }

    private static func sucesiones(_ l: Lienzo) {
        ficha(l, "3", -56, .rosa)
        ficha(l, "7", 0, .verde)
        ficha(l, "11", 56, Color(hex: 0x5B2A8C))
        l.linea("M-54 -60Q-28 -82 -4 -61M-15 -62L-4 -61L-5 -72", .amarillo, 3.5, redonda: true)
        l.linea("M4 -60Q30 -82 54 -61M43 -62L54 -61L53 -72", .amarillo, 3.5, redonda: true)
        l.texto("+4", -29, -87, 18, .white)
        l.texto("+4", 29, -87, 18, .white)
    }

    private static func algebra(_ l: Lienzo) {
        sombra(l, -40, 32)
        l.rect(-77, -72, 74, 72, .white, radio: 11)
        l.rect(-73, -68, 66, 64, Color(hex: 0xC98B52), radio: 8)
        l.rect(-73, -68, 66, 13, Color(hex: 0xE0A76C), radio: 5)
        l.rect(-73, -17, 66, 13, Color(hex: 0xE0A76C), radio: 5)
        l.texto("𝒙", -40, -36, 32, .white)
        l.texto("+", 15, -26, 30, .tinta)
        ficha(l, "3", 54, .rosa)
    }

    private static func ecuaciones(_ l: Lienzo) {
        sombra(l, 0, 26)
        l.linea("M0 -84V-4M-22 -4H22M-58 -74H58", .white, 13, redonda: true)
        l.linea("M-58 -74L-78 -30M-58 -74L-38 -30M58 -74L38 -30M58 -74L78 -30", .tinta, 2.5)
        l.linea("M0 -84V-4M-22 -4H22M-58 -74H58", .tinta, 6, redonda: true)
        l.forma("M-84 -32H-32Q-36 -12 -58 -12Q-80 -12 -84 -32Z", .rosa)
        l.forma("M32 -32H84Q80 -12 58 -12Q36 -12 32 -32Z", .rosa)
        l.rect(-71, -56, 26, 24, .amarillo, radio: 5)
        l.texto("𝒙", -58, -44, 20)
        l.rect(45, -56, 26, 24, .amarillo, radio: 5)
        l.texto("4", 58, -44, 18)
        l.elipse(0, -84, 7, 7, .amarillo)
    }

    private static func proporciones(_ l: Lienzo) {
        sombra(l, 0, 76)
        l.rect(-82, -46, 164, 46, .white, radio: 11)
        l.rect(-82, -82, 78, 60, .white, radio: 11)
        l.rect(-76, -40, 152, 34, .lila, radio: 6)
        l.rect(-76, -40, 38, 34, .rosa, radio: 6)
        l.linea("M-38 -40V-6M0 -40V-6M38 -40V-6", .tinta, 3)
        l.marco(-76, -40, 152, 34, .tinta, 3.5, radio: 6)
        l.texto("25 %", -43, -61, 24, .tinta)
    }

    private static func graficas(_ l: Lienzo) {
        sombra(l, 0, 58)
        l.rect(-62, -96, 124, 96, .white, radio: 11)
        l.linea("M-46 -82V-16H48", .tinta, 4, redonda: true)
        l.linea("M-38 -24L40 -74", .rosa, 4.5, redonda: true)
        l.elipse(-20, -35.5, 6, 6, .tinta)
        l.elipse(2, -49.6, 6, 6, .tinta)
        l.elipse(24, -63.7, 6, 6, .tinta)
    }

    private static func angulos(_ l: Lienzo) {
        sombra(l, 0, 70)
        l.forma("M-62 -9H60L32 -87Z", .white)
        l.linea("M-62 -9H60L32 -87Z", .white, 18)
        l.forma("M-62 -8H-26Q-25 -22 -34 -31Z", .rosaClaro)
        l.linea("M60 -8H-62L32 -86", .tinta, 5, redonda: true)
        l.linea("M-26 -8Q-25 -22 -34 -31", .rosa, 4.5, redonda: true)
        l.texto("40°", 12, -29, 24)
    }

    private static func triangulos(_ l: Lienzo) {
        sombra(l, -36, 40)
        l.linea("M-76 -6V-80L-5 -6Z", .white, 13)
        l.forma("M-76 -5V-80L-5 -5Z", .amarillo)
        l.linea("M-76 -19H-62V-5", .tinta, 3)
        l.linea("M-76 -5V-80L-5 -5Z", .tinta, 3.5)
        sombra(l, 48, 24)
        l.linea("M18 -6L35 -49H80L64 -6Z", .white, 13)
        l.forma("M18 -5L35 -49H80L64 -5Z", .rosaClaro)
        l.linea("M18 -5L35 -49H80L64 -5Z", .tinta, 3.5)
    }

    private static func circulo(_ l: Lienzo) {
        sombra(l, -36, 30)
        l.elipse(-36, -45, 46, 46, .white)
        l.elipse(-36, -45, 40, 40, .rosaClaro)
        l.aro(-36, -45, 40, .tinta, 3.5)
        l.linea("M-36 -45H4", .rosa, 4.5)
        l.elipse(-36, -45, 4.5, 4.5, .tinta)
        sombra(l, 50, 24)
        l.rect(24, -52, 52, 52, .white, radio: 9)
        l.rect(29, -47, 42, 42, .amarillo)
        l.linea("M43 -47V-5M57 -47V-5M29 -33H71M29 -19H71", .tinta, 2.5)
        l.marco(29, -47, 42, 42, .tinta, 3)
    }

    private static func datos(_ l: Lienzo) {
        sombra(l, -38, 36)
        l.rect(-82, -88, 88, 88, .white, radio: 11)
        l.rect(-66, -46, 17, 36, .rosa, radio: 3)
        l.rect(-44, -74, 17, 64, .amarillo, radio: 3)
        l.rect(-22, -32, 17, 22, .verde, radio: 3)
        l.linea("M-74 -80V-9H0", .tinta, 4, redonda: true)
        sombra(l, 48, 25)
        l.rect(21, -56, 56, 56, .white, radio: 13)
        l.marco(25, -52, 48, 48, .tinta, 3.5, radio: 10)
        for (x, y) in [(38.0, -39.0), (60, -39), (49, -28), (38, -17), (60, -17)] { l.elipse(x, y, 4.3, 4.3, .rosa) }
    }

    /// Para los grados que todavía no tienen temas.
    private static func figuras(_ l: Lienzo) {
        sombra(l, -44, 30)
        l.linea("M-76 -6V-62L-15 -6Z", .white, 13)
        l.forma("M-76 -5V-62L-15 -5Z", .amarillo)
        sombra(l, 42, 22)
        l.elipse(42, -33, 34, 34, .white)
        l.elipse(42, -33, 29, 29, .rosa)
    }
}

/// El dibujito de cada tema en el índice del libro, en un cuadro de 40.
struct Dibujito: View {
    let id: String

    var body: some View {
        Canvas { gc, tam in
            var c = gc
            c.scaleBy(x: tam.width / 40, y: tam.width / 40)
            Self.dibujar(id, Lienzo(gc: c))
        }
        .accessibilityHidden(true)
    }

    private static func dibujar(_ id: String, _ l: Lienzo) {
        switch id {
        case "signos":
            l.linea("M3 20H37M10 14V26M20 14V26M30 14V26", .tinta, 3, redonda: true)
            l.elipse(10, 20, 5.5, 5.5, .rosa)
        case "fracciones":
            l.elipse(20, 20, 15, 15, .rosa)
            l.forma("M20 20V5C28.3 5 35 11.7 35 20Z", .white)
            l.linea("M20 5V20H35", .tinta, 3)
            l.aro(20, 20, 15, .tinta, 3)
        case "jerarquia":
            l.linea("M6 12H16M11 7V17M24 12H34M7 24L15 32M15 24L7 32M24 28H34", .tinta, 3.4, redonda: true)
            l.elipse(29, 22.5, 2, 2, .tinta)
            l.elipse(29, 33.5, 2, 2, .tinta)
        case "sucesiones":
            l.rect(3, 27, 7, 8, .rosa, radio: 2)
            l.rect(12, 21, 7, 14, .rosa, radio: 2)
            l.rect(21, 14, 7, 21, .rosa, radio: 2)
            l.rect(30, 7, 7, 28, .rosa, radio: 2)
        case "algebra":
            l.linea("M9 14Q14 8 18 15L22 26Q26 33 31 26M30 11Q25 10 20 20Q15 31 9 29", .tinta, 3.6, redonda: true)
        case "ecuaciones":
            l.linea("M7 11L2 23M7 11L12 23M33 11L28 23M33 11L38 23", .tinta, 1.6)
            l.linea("M20 7V33M12 33H28M7 11H33", .tinta, 3, redonda: true)
            l.forma("M0 22H14Q13 29 7 29Q1 29 0 22Z", .rosa)
            l.forma("M26 22H40Q39 29 33 29Q27 29 26 22Z", .rosa)
        case "proporciones":
            l.linea("M31 7L9 33", .tinta, 3.4, redonda: true)
            l.aro(11, 12, 5.5, .rosa, 3.6)
            l.aro(29, 28, 5.5, .rosa, 3.6)
        case "graficas":
            l.linea("M6 5V34H36", .tinta, 3.2, redonda: true)
            l.linea("M12 27L32 10", .rosa, 3.6, redonda: true)
        case "angulos":
            l.linea("M35 32H6L28 7", .tinta, 3.4, redonda: true)
            l.linea("M20 31Q20 25 16 21", .rosa, 3.4, redonda: true)
        case "triangulos":
            l.forma("M6 34V7L36 34Z", .rosaClaro)
            l.linea("M6 26H14V34", .rosa, 2.6)
            l.linea("M6 34V7L36 34Z", .tinta, 3.2)
        case "circulo":
            l.elipse(20, 20, 15, 15, .rosaClaro)
            l.aro(20, 20, 15, .tinta, 3.2)
            l.linea("M20 20H34", .rosa, 3.2)
            l.elipse(20, 20, 2.8, 2.8, .tinta)
        case "datos":
            l.marco(6, 6, 28, 28, .tinta, 3.2, radio: 7)
            for (x, y) in [(13.5, 13.5), (26.5, 13.5), (20, 20), (13.5, 26.5), (26.5, 26.5)] { l.elipse(x, y, 2.7, 2.7, .rosa) }
        default: break
        }
    }
}
