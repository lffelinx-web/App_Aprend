import SwiftUI

/// Dibuja las escenas en un espacio fijo de 600 × 400, sin importar el tamaño de la pantalla.
struct Lienzo {
    let gc: GraphicsContext

    static func camino(_ svg: String) -> Path {
        Path { p in
            for paso in TrazoSVG.leer(svg) {
                switch paso {
                case let .mover(x, y): p.move(to: CGPoint(x: x, y: y))
                case let .linea(x, y): p.addLine(to: CGPoint(x: x, y: y))
                case let .cuadratica(cx, cy, x, y): p.addQuadCurve(to: CGPoint(x: x, y: y), control: CGPoint(x: cx, y: cy))
                case let .cubica(ax, ay, bx, by, x, y):
                    p.addCurve(to: CGPoint(x: x, y: y), control1: CGPoint(x: ax, y: ay), control2: CGPoint(x: bx, y: by))
                case .cerrar: p.closeSubpath()
                }
            }
        }
    }

    func forma(_ svg: String, _ color: Color) { gc.fill(Self.camino(svg), with: .color(color)) }

    func linea(_ svg: String, _ color: Color, _ ancho: CGFloat, guiones: [CGFloat] = [], redonda: Bool = false) {
        gc.stroke(Self.camino(svg), with: .color(color),
                  style: StrokeStyle(lineWidth: ancho, lineCap: redonda ? .round : .butt, lineJoin: .round, dash: guiones))
    }

    /// Figura de lados rectos. El borde, del mismo color, le redondea las esquinas.
    func poligono(_ puntos: [CGPoint], _ color: Color, borde: CGFloat) {
        let p = Path { p in
            p.addLines(puntos)
            p.closeSubpath()
        }
        gc.fill(p, with: .color(color))
        gc.stroke(p, with: .color(color), style: StrokeStyle(lineWidth: borde, lineJoin: .round))
    }

    func rect(_ x: Double, _ y: Double, _ w: Double, _ h: Double, _ color: Color, radio: Double = 0) {
        gc.fill(Path(roundedRect: CGRect(x: x, y: y, width: w, height: h), cornerRadius: radio), with: .color(color))
    }

    func marco(_ x: Double, _ y: Double, _ w: Double, _ h: Double, _ color: Color, _ ancho: CGFloat, radio: Double = 0, guiones: [CGFloat] = []) {
        gc.stroke(Path(roundedRect: CGRect(x: x, y: y, width: w, height: h), cornerRadius: radio), with: .color(color),
                  style: StrokeStyle(lineWidth: ancho, dash: guiones))
    }

    func elipse(_ cx: Double, _ cy: Double, _ rx: Double, _ ry: Double, _ color: Color) {
        gc.fill(Path(ellipseIn: CGRect(x: cx - rx, y: cy - ry, width: rx * 2, height: ry * 2)), with: .color(color))
    }

    func aro(_ cx: Double, _ cy: Double, _ r: Double, _ color: Color, _ ancho: CGFloat) {
        gc.stroke(Path(ellipseIn: CGRect(x: cx - r, y: cy - r, width: r * 2, height: r * 2)), with: .color(color), lineWidth: ancho)
    }

    /// `y` es el centro vertical del texto. Si se pasa `ancho`, se encoge hasta caber.
    func texto(_ t: String, _ x: Double, _ y: Double, _ tam: CGFloat = 24, _ color: Color = .tinta, ancla: UnitPoint = .center, ancho: Double? = nil) {
        func resolver(_ tam: CGFloat) -> GraphicsContext.ResolvedText {
            gc.resolve(Text(t).font(.custom("Lexend-SemiBold", fixedSize: tam)).foregroundStyle(color))
        }
        var texto = resolver(tam)
        if let ancho {
            let real = texto.measure(in: CGSize(width: 2000, height: 200)).width
            if real > ancho { texto = resolver(tam * ancho / real) }
        }
        gc.draw(texto, at: CGPoint(x: x, y: y), anchor: ancla)
    }

    func estrella(_ x: Double, _ y: Double, _ r: Double = 15) {
        let p = Path { p in
            for i in 0..<10 {
                let k = i.isMultiple(of: 2) ? r : r * 0.45, a = Double(i) * .pi / 5 - .pi / 2
                let punto = CGPoint(x: x + k * cos(a), y: y + k * sin(a))
                if i == 0 { p.move(to: punto) } else { p.addLine(to: punto) }
            }
            p.closeSubpath()
        }
        gc.fill(p, with: .color(.amarillo))
        gc.stroke(p, with: .color(.tinta), style: StrokeStyle(lineWidth: 2, lineJoin: .round))
    }

    /// Mueve, gira y escala lo que se dibuje dentro.
    func en(_ x: Double, _ y: Double, escala: Double = 1, giro: Double = 0, espejo: Bool = false, _ dibujar: (Lienzo) -> Void) {
        var copia = gc
        copia.translateBy(x: x, y: y)
        copia.rotate(by: .degrees(giro))
        copia.scaleBy(x: espejo ? -escala : escala, y: escala)
        dibujar(Lienzo(gc: copia))
    }

    func agave(_ x: Double, _ y: Double, _ escala: Double = 1) {
        en(x, y, escala: escala) { l in
            l.elipse(0, 2, 34, 7, Color(hex: 0x0F3A7E))
            for (i, giro) in [-75.0, 75, -48, 48, -22, 22, 0].enumerated() {
                l.en(0, 0, giro: giro) { $0.forma("M-7 0Q-9-26 0-44Q9-26 7 0z", Color(hex: i.isMultiple(of: 2) ? 0x3F8F80 : 0x5FB3A2)) }
            }
        }
    }

    /// `apertura` va de 0 (cerrada) a 1 (levantada).
    func barrera(_ x: Double, _ y: Double, apertura: Double, escala: Double = 0.78) {
        en(x, y, escala: escala) { l in
            l.rect(-13, 22, 26, 22, .tinta, radio: 5)
            l.en(0, 28, giro: -72 * apertura) { b in
                b.rect(-6, -62, 12, 62, .white, radio: 5)
                b.rect(-6, -50, 12, 12, .rosa)
                b.rect(-6, -26, 12, 12, .rosa)
            }
            l.elipse(0, 33, 5, 5, .amarillo)
        }
    }
}

/// Qué deja ver la escena mientras se resuelve un ejercicio.
enum Vista: Equatable {
    /// Se ve todo.
    case completa
    /// Se ve lo que se está armando, pero no el resultado.
    case oculta
    /// Solo el experimento, sin operación.
    case vacia
}

/// El experimento de un tema. `posicion` se anima sola cuando cambia el resultado.
struct Escena: View {
    let tema: any Tema
    let valores: Valores
    var vista = Vista.completa
    var meta: Double?
    var aciertos: [Int]?

    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var posicion: Double { vista == .completa ? tema.resultado(valores) : tema.salida(valores) }

    var body: some View {
        EscenaAnimada(tema: tema, valores: valores, vista: vista, meta: meta, aciertos: aciertos, posicion: posicion)
            .animation(sinMovimiento ? nil : .easeInOut(duration: 0.7), value: posicion)
            .aspectRatio(1.5, contentMode: .fit)
            .accessibilityElement()
            .accessibilityLabel(vista == .vacia ? tema.nombre : tema.operacion(valores, oculto: vista == .oculta))
            .accessibilityAddTraits(.isImage)
    }
}

private struct EscenaAnimada: View, Animatable {
    let tema: any Tema
    let valores: Valores
    let vista: Vista
    let meta: Double?
    let aciertos: [Int]?
    var posicion: Double

    var animatableData: Double {
        get { posicion }
        set { posicion = newValue }
    }

    var body: some View {
        Canvas { gc, tam in
            var escalado = gc
            escalado.scaleBy(x: tam.width / 600, y: tam.width / 600)
            let l = Lienzo(gc: escalado)
            switch tema.id {
            case "signos": EscenaSignos.dibujar(l, valores, vista, meta, posicion)
            case "fracciones": EscenaFracciones.dibujar(l, valores, vista, meta, posicion)
            case "jerarquia": EscenaJerarquia.dibujar(l, valores, vista)
            case "sucesiones": EscenaSucesiones.dibujar(l, valores, vista)
            case "algebra": EscenaAlgebra.dibujar(l, valores, vista)
            case "ecuaciones": EscenaEcuaciones.dibujar(l, valores, vista, posicion)
            case "proporciones": EscenaProporciones.dibujar(l, valores, vista)
            case "graficas": EscenaGraficas.dibujar(l, valores, vista, posicion)
            default: l.rect(0, 0, 600, 400, .azul)
            }
            if let aciertos { luces(l, aciertos) }
        }
    }

    /// Las tres piezas del examen, abajo a la derecha.
    private func luces(_ l: Lienzo, _ aciertos: [Int]) {
        let apagada = Color(hex: 0x6D5A82)
        // Un solo fondo oscuro, para que los nombres se lean sobre cualquier dibujo.
        l.rect(282, 246, 312, 120, .tinta, radio: 16)
        for (i, nombre) in Pieza.allCases.map(\.nombre).enumerated() {
            let x = 338 + Double(i) * 104, lista = aciertos[i] >= Progreso.aciertosPorPieza
            l.rect(x - 22, 258, 44, 62, .morado, radio: 8)
            l.elipse(x, 284, 14, 14, lista ? .amarillo : apagada)
            if lista { l.aro(x, 284, 21, .amarillo, 3) }
            for j in 0..<2 { l.elipse(x - 7 + Double(j) * 14, 309, 4, 4, aciertos[i] > j ? .amarillo : apagada) }
            l.texto(nombre, x, 344, 24, .white)
        }
    }
}

enum Pieza: Int, CaseIterable, Identifiable {
    case arma, corrige, explica
    var id: Int { rawValue }
    var nombre: String { ["Arma", "Corrige", "Explica"][rawValue] }
    var icono: String { ["wrench.adjustable.fill", "pencil.and.scribble", "bubble.left.fill"][rawValue] }
}
