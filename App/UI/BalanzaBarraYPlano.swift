import SwiftUI

// Lo que se toca en Ecuaciones, Proporciones y Gráficas.

// MARK: Balanza

/// Cada botón hace lo mismo de los dos lados. La ecuación cambia al mismo tiempo que el dibujo.
struct BalanzaTactil: View {
    let balanza: Balanza
    @Binding var partida: Partida
    @Environment(\.isEnabled) private var activo
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var actual: Balanza { partida.balanza ?? balanza }

    var body: some View {
        GeometryReader { g in
            ScrollView { contenido.frame(minHeight: g.size.height) }
                .scrollBounceBehavior(.basedOnSize)
        }
        .sensoryFeedback(.selection, trigger: actual)
    }

    private var contenido: some View {
        VStack(spacing: 12) {
            BalanzaDibujo(balanza: actual, giro: partida.volcada ? 8 : 0)
                .animation(sinMovimiento ? nil : .bouncy(duration: 0.5), value: partida.volcada)
                .aspectRatio(350.0 / 160, contentMode: .fit)
                .accessibilityElement()
                .accessibilityLabel(partida.volcada ? "La balanza se fue de lado" : "Balanza en equilibrio: \(actual.texto)")
            VStack(spacing: 6) {
                ForEach(partida.pasos.indices, id: \.self) { i in
                    Text(partida.pasos[i].texto).font(.titulo(23)).opacity(0.6)
                }
                Text(actual.texto)
                    .font(.titulo(40, .largeTitle))
                    .contentTransition(.numericText())
                    .padding(.horizontal, 22)
                    .padding(.vertical, 2)
                    .background(actual.resuelta ? Color.amarillo : .clear, in: .rect(cornerRadius: 16))
            }
            if activo, !actual.resuelta {
                HStack(spacing: 8) { ForEach(actual.acciones, id: \.self) { boton($0) } }
            }
        }
        .foregroundStyle(Color.tinta)
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .animation(sinMovimiento ? nil : .snappy(duration: 0.3), value: actual)
    }

    private func texto(_ a: Balanza.Accion) -> (String, String) {
        switch a {
        case .soloIzquierda: ("Quitar 1 ficha", "solo de la izquierda")
        case .ficha: ("Quitar 1 ficha", "de los dos lados")
        case .caja: ("Quitar 1 caja", "de los dos lados")
        case .repartir(let n): ("Repartir", "entre \(n)")
        }
    }

    private func boton(_ a: Balanza.Accion) -> some View {
        let (arriba, abajo) = texto(a)
        return Button { partida.pesar(a) } label: {
            VStack(spacing: 1) {
                Text(arriba).font(.fuerte(16)).lineLimit(1)
                Text(abajo).font(.texto(14, .footnote))
            }
            .multilineTextAlignment(.center)
            .minimumScaleFactor(0.8)
            .padding(.horizontal, 7)
            .frame(maxWidth: .infinity, minHeight: 62)
            .background(Color.crema, in: .rect(cornerRadius: 14))
            .overlay { RoundedRectangle(cornerRadius: 14).strokeBorder(Color.amarillo, lineWidth: 3) }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(arriba) \(abajo)")
    }
}

private struct BalanzaDibujo: View, Animatable {
    let balanza: Balanza
    var giro: Double

    var animatableData: Double {
        get { giro }
        set { giro = newValue }
    }

    var body: some View {
        Canvas { gc, tam in
            var c = gc
            c.scaleBy(x: tam.width / 350, y: tam.width / 350)
            let l = Lienzo(gc: c)
            EscenaEcuaciones.apoyo(l, 175, 122, 34)
            l.en(175, 122, giro: giro) { b in
                EscenaEcuaciones.viga(b, 330)
                Self.lado(b, balanza.izquierda, x: -158)
                Self.lado(b, balanza.derecha, x: 18)
            }
        }
    }

    private static func lado(_ l: Lienzo, _ lado: Balanza.Lado, x: Double) {
        for i in 0..<lado.cajas { EscenaAlgebra.caja(l, x + 2 + Double(i) * 38, -40, 34, equis) }
        let inicio = x + Double(lado.cajas) * 38 + 11, columnas = max(1, min(5, Int((144 - Double(lado.cajas) * 38) / 19)))
        for i in 0..<lado.fichas { EscenaAlgebra.ficha(l, inicio + Double(i % columnas) * 19, -15 - Double(i / columnas) * 19, 8.5) }
    }
}

// MARK: Barra doble

/// Se pintan partes de una barra que vale dos cosas a la vez.
struct BarraTactil: View {
    let barra: BarraDoble
    /// En el examen no se dice cuánto llevas pintado.
    let examen: Bool
    @Binding var partida: Partida
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var llenas: Int { partida.llenas }
    /// La raya que lleva letrero: la última pintada, o la primera si todavía no hay.
    private var raya: Int { examen ? 1 : max(1, llenas) }

    var body: some View {
        VStack(spacing: 22) {
            Spacer(minLength: 0)
            GeometryReader { g in
                let parte = g.size.width / CGFloat(barra.partes)
                VStack(spacing: 8) {
                    letrero(barra.textoArriba(raya), .amarillo, parte, g.size.width)
                    HStack(spacing: 0) {
                        ForEach(1...barra.partes, id: \.self) { i in
                            Button { partida.tocarParte(i) } label: {
                                Rectangle()
                                    .fill(i <= llenas ? Color.amarillo : .white)
                                    .overlay { Rectangle().strokeBorder(Color.tinta, lineWidth: 2) }
                                    .contentShape(.rect)
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel("Parte \(i) de \(barra.partes)")
                            .accessibilityValue(i <= llenas ? "pintada" : "vacía")
                        }
                    }
                    .frame(height: 92)
                    .clipShape(.rect(cornerRadius: 12))
                    .overlay { RoundedRectangle(cornerRadius: 12).strokeBorder(Color.tinta, lineWidth: 4) }
                    letrero(barra.textoAbajo(raya), Color(hex: 0xFFB9CF), parte, g.size.width)
                }
                .animation(sinMovimiento ? nil : .snappy(duration: 0.25), value: llenas)
            }
            .frame(height: 196)
            HStack(spacing: 10) {
                Dato(nombre: "Cada parte", valor: "\(barra.textoArriba(1)) · \(barra.textoAbajo(1))")
                if !examen { Dato(nombre: llenas == 0 ? "Para empezar" : "Llevas", valor: llenas == 0 ? "Toca la barra" : "\(barra.textoArriba(llenas)) · \(barra.textoAbajo(llenas))", oscuro: true) }
            }
            Spacer(minLength: 0)
        }
        .foregroundStyle(Color.tinta)
        .padding(.horizontal, 16)
        .sensoryFeedback(.selection, trigger: llenas)
    }

    private func letrero(_ texto: String, _ fondo: Color, _ parte: CGFloat, _ ancho: CGFloat) -> some View {
        let mitad: CGFloat = 42
        return Text(texto)
            .font(.custom("Fredoka-SemiBold", fixedSize: 22))
            .contentTransition(.numericText())
            .frame(width: mitad * 2, height: 40)
            .background(fondo, in: .rect(cornerRadius: 11))
            .offset(x: min(max(0, parte * CGFloat(raya) - mitad), ancho - mitad * 2))
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityHidden(true)
    }
}

// MARK: Cuadrícula

/// La cuadrícula con sus ejes. Cada punto cae al centro de una casilla.
private struct Cuadricula {
    let anchos: ClosedRange<Int>
    let altos: ClosedRange<Int>
    let paso: CGSize
    /// Cada cuántos se escribe un número en y.
    var cadaY = 1

    func lugar(_ x: Double, _ y: Double) -> CGPoint {
        CGPoint(x: (x - Double(anchos.lowerBound) + 0.5) * paso.width, y: (Double(altos.upperBound) - y + 0.5) * paso.height)
    }

    func dibujar(_ gc: GraphicsContext) {
        let l = Lienzo(gc: gc)
        for x in anchos {
            let a = lugar(Double(x), Double(altos.lowerBound)), b = lugar(Double(x), Double(altos.upperBound))
            l.linea("M\(a.x) \(a.y)V\(b.y)", x == 0 ? .tinta : Color(hex: 0xC9D6E8), x == 0 ? 3.5 : 1.5)
            if x != 0 { l.texto(num(x), a.x, lugar(0, 0).y + 13, 14) }
        }
        for y in altos {
            let a = lugar(Double(anchos.lowerBound), Double(y)), b = lugar(Double(anchos.upperBound), Double(y))
            l.linea("M\(a.x) \(a.y)H\(b.x)", y == 0 ? .tinta : Color(hex: 0xC9D6E8), y == 0 ? 3.5 : 1.5)
            if y != 0, y.isMultiple(of: cadaY) { l.texto(num(y), lugar(0, 0).x - 8, a.y, 14, ancla: .trailing) }
        }
    }

    func recta(_ gc: GraphicsContext, de a: CGPoint, a b: CGPoint, _ color: Color) {
        gc.stroke(Path { $0.move(to: a); $0.addLine(to: b) }, with: .color(color), style: StrokeStyle(lineWidth: 5, lineCap: .round))
    }

    func punto(_ gc: GraphicsContext, _ p: CGPoint, _ color: Color, _ r: CGFloat = 10) {
        let marco = CGRect(x: p.x - r, y: p.y - r, width: r * 2, height: r * 2)
        gc.fill(Path(ellipseIn: marco), with: .color(color))
        gc.stroke(Path(ellipseIn: marco), with: .color(.tinta), lineWidth: 3)
    }
}

/// Se tocan los puntos en la cuadrícula.
struct PlanoTactil: View {
    let plano: Plano
    @Binding var partida: Partida

    private var completo: Bool { partida.marcados.count == plano.puntos.count }

    var body: some View {
        VStack(spacing: 8) {
            if plano.ejes.count == 2 { eje("↑ " + plano.ejes[1], .leading) }
            GeometryReader { g in
                let cuantos = plano.rango.count, paso = min(g.size.width, g.size.height) / CGFloat(cuantos)
                cuadricula(Cuadricula(anchos: plano.rango, altos: plano.rango, paso: CGSize(width: paso, height: paso)))
                    .frame(width: paso * CGFloat(cuantos), height: paso * CGFloat(cuantos))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            if plano.ejes.count == 2 { eje(plano.ejes[0] + " →", .trailing) }
            if plano.tabla { tabla }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .accessibilityElement(children: .contain)
        .accessibilityLabel(plano.camino.isEmpty ? "Cuadrícula" : "Gráfica que pasa por \(plano.camino.map(\.texto).joined(separator: ", "))")
        .sensoryFeedback(.selection, trigger: partida.marcados.count)
    }

    /// Lo que cuenta un eje, junto a él.
    private func eje(_ t: String, _ lado: Alignment) -> some View {
        Text(t).font(.fuerte(15)).foregroundStyle(Color.tinta).frame(maxWidth: .infinity, alignment: lado).padding(.horizontal, 14)
    }

    private func cuadricula(_ c: Cuadricula) -> some View {
        ZStack(alignment: .topLeading) {
            Canvas { gc, _ in
                c.dibujar(gc)
                for (a, b) in zip(plano.camino, plano.camino.dropFirst()) {
                    c.recta(gc, de: c.lugar(Double(a.x), Double(a.y)), a: c.lugar(Double(b.x), Double(b.y)), .azul)
                }
                if completo, plano.tabla, let a = plano.puntos.first, let b = plano.puntos.last {
                    c.recta(gc, de: c.lugar(Double(a.x), Double(a.y)), a: c.lugar(Double(b.x), Double(b.y)), .azul)
                }
                for p in partida.marcados { c.punto(gc, c.lugar(Double(p.x), Double(p.y)), .amarillo) }
                if let p = partida.desviado { c.punto(gc, c.lugar(Double(p.x), Double(p.y)), Color(hex: 0xFF8FAB)) }
            }
            .accessibilityHidden(true)
            ForEach(Array(c.altos.reversed()), id: \.self) { y in
                ForEach(Array(c.anchos), id: \.self) { x in
                    let p = Punto(x, y)
                    Button { partida.marcar(p) } label: { Color.white.opacity(0.001).frame(width: c.paso.width, height: c.paso.height).contentShape(.rect) }
                        .buttonStyle(.plain)
                        .accessibilityLabel(p.texto)
                        .accessibilityValue(partida.marcados.contains(p) ? "marcado" : "")
                        .position(c.lugar(Double(x), Double(y)))
                }
            }
        }
    }

    private var tabla: some View {
        VStack(spacing: 4) {
            fila(equis, plano.puntos.map(\.x), .crema)
            fila("y", plano.puntos.map(\.y), Color(hex: 0xFFB9CF))
        }
        .frame(maxWidth: 320)
    }

    private func fila(_ nombre: String, _ numeros: [Int], _ fondo: Color) -> some View {
        HStack(spacing: 4) {
            Text(nombre).font(.titulo(22)).frame(width: 40)
            ForEach(numeros.indices, id: \.self) { i in
                Text(num(numeros[i])).font(.titulo(20)).frame(maxWidth: .infinity, minHeight: 32).background(fondo, in: .rect(cornerRadius: 9))
            }
        }
        .foregroundStyle(Color.tinta)
        .accessibilityElement()
        .accessibilityLabel("\(nombre): \(numeros.map(num).joined(separator: ", "))")
    }
}

/// Dos perillas mueven una recta hasta que pasa por los puntos.
struct RectaTactil: View {
    let recta: Recta
    /// En el examen no se ve la recta que vas armando.
    let examen: Bool
    @Binding var partida: Partida
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var sube: Int { partida.perillas.first ?? 0 }
    private var empieza: Int { partida.perillas.last ?? 0 }

    var body: some View {
        VStack(spacing: 10) {
            GeometryReader { g in
                GraficaDibujo(puntos: recta.puntos, sube: Double(sube), empieza: Double(empieza), conRecta: !examen,
                              cuadricula: Cuadricula(anchos: Recta.anchos, altos: Recta.altos,
                                                     paso: CGSize(width: g.size.width / CGFloat(Recta.anchos.count), height: (g.size.height - 14) / CGFloat(Recta.altos.count)), cadaY: 2))
                    .animation(sinMovimiento ? nil : .snappy(duration: 0.35), value: partida.perillas)
            }
            .accessibilityElement()
            .accessibilityLabel("Gráfica con los puntos \(recta.puntos.map(\.texto).joined(separator: ", "))")
            HStack(spacing: 8) {
                Text("y =").font(.titulo(30))
                Perilla(nombre: "lo que sube la recta", i: 0, fondo: Color(hex: 0xFFB9CF), partida: $partida)
                Text("\(equis) +").font(.titulo(30))
                Perilla(nombre: "el inicio de la recta", i: 1, fondo: .amarillo, partida: $partida)
            }
        }
        .foregroundStyle(Color.tinta)
        .padding(.horizontal, 14)
        .padding(.vertical, 6)
    }
}

private struct GraficaDibujo: View, Animatable {
    let puntos: [Punto]
    var sube: Double
    var empieza: Double
    let conRecta: Bool
    let cuadricula: Cuadricula

    var animatableData: AnimatablePair<Double, Double> {
        get { .init(sube, empieza) }
        set { (sube, empieza) = (newValue.first, newValue.second) }
    }

    var body: some View {
        Canvas { gc, tam in
            cuadricula.dibujar(gc)
            if conRecta {
                var recorte = gc
                recorte.clip(to: Path(CGRect(x: 0, y: cuadricula.paso.height * 0.3, width: tam.width, height: tam.height)))
                cuadricula.recta(recorte, de: cuadricula.lugar(0, empieza), a: cuadricula.lugar(5.4, empieza + sube * 5.4), .azul)
            }
            for p in puntos { cuadricula.punto(gc, cuadricula.lugar(Double(p.x), Double(p.y)), .amarillo, 8) }
        }
    }
}
