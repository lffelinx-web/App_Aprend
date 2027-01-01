import SwiftUI

/// Lo primero que se ve al instalar: quién es Gis, cómo se aprende y por dónde se empieza. No pide ningún dato.
struct BienvenidaView: View {
    @Environment(Tienda.self) private var tienda
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento
    @State private var pantalla = 0

    /// Quien la abre desde Ajustes ya tiene clases hechas.
    private var nuevo: Bool { tienda.progreso == Progreso() }

    var body: some View {
        ZStack {
            switch pantalla {
            case 0: saludo.transition(.opacity)
            case 1: metodo.transition(.opacity)
            default: camino.transition(.opacity)
            }
        }
        .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
        .contentShape(.rect)
        // También se pasa con el dedo.
        .simultaneousGesture(DragGesture(minimumDistance: 40).onEnded { d in
            guard abs(d.translation.width) > 60, abs(d.translation.width) > abs(d.translation.height) * 1.5 else { return }
            ir(d.translation.width < 0 ? 1 : -1)
        })
        .sensoryFeedback(.selection, trigger: pantalla)
    }

    private func ir(_ cuanto: Int) {
        let nueva = min(max(pantalla + cuanto, 0), 2)
        withAnimation(sinMovimiento ? nil : .easeInOut(duration: 0.3)) { pantalla = nueva }
    }

    private func puntos(_ encendido: Color) -> some View {
        HStack(spacing: 8) {
            ForEach(0..<3, id: \.self) { i in
                Capsule().fill(i == pantalla ? encendido : Color(hex: 0xB9AFCB)).frame(width: i == pantalla ? 24 : 9, height: 9)
            }
        }
        .accessibilityElement()
        .accessibilityLabel("Pantalla \(pantalla + 1) de 3")
    }

    // MARK: 1. Gis se presenta

    private var saludo: some View {
        VStack(spacing: 0) {
            LogoAxonauta.deNoche.frame(maxWidth: 312).padding(.top, 22)
            Text("Aprende desde cero, paso a paso").font(.texto(17)).padding(.top, 10)
            VStack(spacing: 2) {
                Text("¡Hola! Soy Gis.").font(.titulo(25)).accessibilityAddTraits(.isHeader)
                Text("Voy a ser tu guía.").font(.texto(18))
            }
            .foregroundStyle(Color.tinta)
            .padding(.horizontal, 28)
            .padding(.vertical, 13)
            .background(alignment: .bottom) {
                Pico().fill(.white).frame(width: 26, height: 13).offset(y: 12)
            }
            .background(.white, in: .rect(cornerRadius: 20))
            .padding(.top, 18)
            GisEnOrbita().padding(.top, 20)
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .foregroundStyle(.white)
        .pie(fondo: .clear) {
            promesas
            Button("¡Hola, Gis!") { ir(1) }.buttonStyle(BotonGrande())
            puntos(.amarillo)
        }
        .background { Cielo(despejado: 0.06...0.3).ignoresSafeArea() }
    }

    private var promesas: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: 14) { listaDePromesas(14) }
            HStack(spacing: 9) { listaDePromesas(13) }
            VStack(alignment: .leading, spacing: 4) { listaDePromesas(14) }
        }
        .foregroundStyle(.white)
    }

    private func listaDePromesas(_ tam: CGFloat) -> some View {
        ForEach(["Sin cuenta", "Sin anuncios", "Sin internet"], id: \.self) { t in
            HStack(spacing: 5) {
                Image(systemName: "checkmark.circle.fill").font(.system(size: 15, weight: .bold)).foregroundStyle(Color(hex: 0xFF8FA6)).accessibilityHidden(true)
                Text(t).font(.fuerte(tam, .footnote)).fixedSize()
            }
        }
    }

    // MARK: 2. Cómo se aprende

    private var metodo: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .bottom, spacing: 0) {
                    Text("Así vas\na aprender").font(.titulo(33, .largeTitle)).accessibilityAddTraits(.isHeader).padding(.bottom, 26)
                    Spacer(minLength: 8)
                    GisView(cara: .risa, pose: .saluda).frame(width: Pantalla.chica ? 104 : 136).offset(y: 16)
                }
                .padding(.horizontal, 24)
                .padding(.top, Pantalla.chica ? 8 : 24)
                .background { UnevenRoundedRectangle(bottomLeadingRadius: 30, bottomTrailingRadius: 30).fill(Color.amarillo) }
                VStack(alignment: .leading, spacing: 0) {
                    renglon(1, "Mira la clase", "La explico en el pizarrón, sin saltarme pasos.") { pizarron }
                    union
                    renglon(2, "Practica", "Son 5 ejercicios. Si fallas, te doy una pista.") { ejercicio }
                    union
                    renglon(3, "Pasa el examen", "Con él vuelas al siguiente tema.") { meta }
                    VStack(spacing: 2) {
                        Text("¿Ya te sabes un tema?").font(.titulo(18, .headline))
                        Text("Ve directo a su examen.")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(14)
                    .background(Color.lila, in: .rect(cornerRadius: 16))
                    .padding(.top, 24)
                }
                .padding(.horizontal, 20)
                .padding(.top, Pantalla.chica ? 24 : 38)
                .padding(.bottom, 16)
            }
            .background(alignment: .top) { Color.white.padding(.top, 60) }
        }
        .scrollBounceBehavior(.basedOnSize)
        .foregroundStyle(Color.tinta)
        .font(.texto(16))
        .pie {
            Button("Seguir") { ir(1) }.buttonStyle(BotonGrande())
            puntos(.rosa)
        }
        .background {
            // Amarillo arriba, para la barra de estado y al jalar hacia abajo.
            VStack(spacing: 0) {
                Color.amarillo
                Color.white
            }
            .ignoresSafeArea()
        }
    }

    private func renglon(_ n: Int, _ titulo: String, _ detalle: String, @ViewBuilder dibujo: () -> some View) -> some View {
        HStack(spacing: 16) {
            dibujo().frame(width: 104, height: 82).accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 5) {
                HStack(spacing: 8) {
                    Text("\(n)").font(.titulo(15, .subheadline)).foregroundStyle(.white).frame(width: 25, height: 25).background(Color.tinta, in: .circle)
                    Text(titulo).font(.titulo(21))
                }
                Text(detalle).fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .accessibilityElement(children: .combine)
    }

    private var union: some View {
        Path { p in
            p.move(to: CGPoint(x: 52, y: 4))
            p.addLine(to: CGPoint(x: 52, y: Pantalla.chica ? 16 : 30))
        }
        .stroke(Color.amarillo, style: StrokeStyle(lineWidth: 4, lineCap: .round, dash: [6, 8]))
        .frame(height: Pantalla.chica ? 20 : 34)
        .accessibilityHidden(true)
    }

    private var pizarron: some View {
        VStack(spacing: -2) {
            Text("5 − 2").foregroundStyle(Color(hex: 0xFBF7E6))
            Text("= 3").foregroundStyle(Color.amarillo)
        }
        .font(.gis(28))
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(hex: 0x1D5948), in: .rect(cornerRadius: 9))
        .overlay { RoundedRectangle(cornerRadius: 9).strokeBorder(Color(hex: 0xB57A42), lineWidth: 6) }
    }

    private var ejercicio: some View {
        VStack(spacing: 9) {
            HStack(spacing: 5) {
                Text("4 + 3 =")
                Text("7").foregroundStyle(.white).frame(width: 25, height: 27).background(Color.azul, in: .rect(cornerRadius: 7))
            }
            .font(.custom("Fredoka-SemiBold", fixedSize: 18))
            Tramos(colores: (0..<5).map { $0 < 3 ? .rosa : .linea }, alto: 7).padding(.horizontal, 12)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.white, in: .rect(cornerRadius: 12))
        .overlay { RoundedRectangle(cornerRadius: 12).strokeBorder(Color.linea, lineWidth: 3) }
    }

    private var meta: some View {
        Canvas { gc, tam in
            let l = Lienzo(gc: gc)
            Roca.dibujar(l, 1, x: 52, y: 54, ancho: 90, alto: 30, grueso: 13, espejo: false, .rosa)
            l.linea("M50 54V10", .tinta, 4, redonda: true)
            l.forma("M52 9H86L77 19L86 29H52Z", .amarillo)
            l.linea("M52 9H86L77 19L86 29H52", .tinta, 2.5, redonda: true)
        }
    }

    // MARK: 3. El camino

    private var camino: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Este es tu camino").font(.titulo(32, .largeTitle)).accessibilityAddTraits(.isHeader)
            Text("Empezamos con Matemáticas. Después vienen más materias.").font(.texto(17)).fixedSize(horizontal: false, vertical: true)
            PrimerasRocas(nombres: Temario.grados[0].prefix(4).map(\.nombre)).padding(.horizontal, -24)
        }
        .padding(.horizontal, 24)
        .padding(.top, Pantalla.chica ? 10 : 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .foregroundStyle(.white)
        .safeAreaInset(edge: .bottom, spacing: 0) {
            VStack(spacing: 11) {
                if nuevo {
                    Text("\(Text("Empiezas aquí.").font(.titulo(20))) ¿Despegamos?").font(.texto(17))
                    Button("Empezar mi primera clase") { tienda.terminarBienvenida(conClase: true) }.buttonStyle(BotonGrande())
                    Button("Primero quiero ver la app") { tienda.terminarBienvenida(conClase: false) }.font(.titulo(17, .body)).frame(minHeight: 40)
                } else {
                    Button("Volver a la app") { tienda.terminarBienvenida(conClase: false) }.buttonStyle(BotonGrande())
                    puntos(.rosa)
                }
            }
            .foregroundStyle(Color.tinta)
            .padding(.horizontal, 24)
            .padding(.top, 16)
            .padding(.bottom, 6)
            .frame(maxWidth: .infinity)
            .background { UnevenRoundedRectangle(topLeadingRadius: 26, topTrailingRadius: 26).fill(.white).ignoresSafeArea(edges: .bottom) }
        }
        .background { Cielo(despejado: 0.05...0.24).ignoresSafeArea() }
    }
}

// MARK: Dibujos

/// La punta de un globo de diálogo.
private struct Pico: Shape {
    func path(in r: CGRect) -> Path {
        Path { p in
            p.addLines([CGPoint(x: r.minX, y: r.minY), CGPoint(x: r.maxX, y: r.minY), CGPoint(x: r.midX, y: r.maxY)])
            p.closeSubpath()
        }
    }
}

/// Gis en su roca, con los anillos del ícono. Se ajusta al lugar que haya.
private struct GisEnOrbita: View {
    var body: some View {
        GeometryReader { g in
            let k = min(g.size.width / 350, g.size.height / 320)
            ZStack {
                Canvas { gc, tam in
                    var c = gc
                    c.translateBy(x: tam.width / 2, y: tam.height / 2)
                    c.scaleBy(x: k, y: k)
                    let l = Lienzo(gc: c)
                    for giro in [-24.0, 24] {
                        l.en(0, -22, giro: giro) { $0.gc.stroke(Path(ellipseIn: CGRect(x: -172, y: -60, width: 344, height: 120)), with: .color(Color(hex: 0x38D6F5).opacity(0.6)), lineWidth: 3) }
                    }
                    l.elipse(150, -102, 7, 7, Color(hex: 0x7DE9FF))
                    l.elipse(-148, 52, 7, 7, Color(hex: 0x7DE9FF))
                    Roca.dibujar(l, 1, x: 0, y: 106, ancho: 184, alto: 58, grueso: 26, espejo: false, .arena)
                }
                GisView(cara: .risa, figura: .traje).frame(width: 206 * k).offset(y: -22 * k)
            }
            .frame(width: g.size.width, height: g.size.height)
        }
        .frame(minHeight: 170)
        .accessibilityHidden(true)
    }
}

/// Las cuatro primeras rocas del camino, con Gis en la de salida.
private struct PrimerasRocas: View {
    let nombres: [String]
    private static let lugares: [(x: Double, y: Double, ancho: Double)] = [(140, 352, 226), (284, 216, 168), (112, 126, 156), (276, 48, 148)]

    var body: some View {
        GeometryReader { g in
            let k = min(g.size.width / 393, g.size.height / 424)
            ZStack(alignment: .topLeading) {
                Canvas { gc, _ in
                    var c = gc
                    c.scaleBy(x: k, y: k)
                    let l = Lienzo(gc: c)
                    for f in ["M214 298Q262 292 276 262", "M212 200Q150 200 126 166", "M104 86Q116 54 194 50"] { l.linea(f, .amarillo, 4, guiones: [6, 8], redonda: true) }
                    for (i, r) in Self.lugares.enumerated() {
                        if i == 0 { Roca.dibujar(l, 4, x: r.x, y: r.y, ancho: r.ancho, alto: 98, grueso: 22, marco: 0.93, espejo: false, .rosa) } else {
                            Roca.dibujar(l, i, x: r.x, y: r.y, ancho: r.ancho, alto: r.ancho * 0.43, grueso: 15, espejo: !i.isMultiple(of: 2), .gris)
                        }
                    }
                }
                ForEach(Array(zip(Self.lugares, nombres).enumerated()), id: \.offset) { i, r in
                    Text(r.1)
                        .font(.custom("Fredoka-SemiBold", fixedSize: (i == 0 ? 21 : 16) * k))
                        .foregroundStyle(i == 0 ? Color.tinta : Color.morado)
                        .multilineTextAlignment(.center)
                        .lineLimit(2)
                        .minimumScaleFactor(0.7)
                        .frame(width: (i == 0 ? 130 : r.0.ancho - 44) * k)
                        .position(x: r.0.x * k, y: r.0.y * k)
                }
                GisView(cara: .risa, figura: .traje).frame(width: 104 * k).position(x: 304 * k, y: 330 * k)
            }
            .frame(width: 393 * k, height: 424 * k)
            .frame(width: g.size.width, height: g.size.height)
        }
        .accessibilityHidden(true)
    }
}
