import SwiftUI

/// Las materias, como libros en su repisa. Por ahora solo Matemáticas se puede abrir.
struct MateriasView: View {
    @Environment(Tienda.self) private var tienda
    @Environment(\.espacioDeLibros) private var espacio

    private var empezado: Bool { (1...3).contains { tienda.progreso.clasesHechas(grado: $0) > 0 } }

    var body: some View {
        GeometryReader { g in
            let k = min(g.size.width / 393, 1.25)
            ScrollView {
                VStack(spacing: 0) {
                    repisa(k) {
                        Button { tienda.ruta.append(.libro) } label: {
                            LibroCerrado(materia: .matematicas, ancho: 170 * k, alto: 224 * k, separador: empezado)
                        }
                        .buttonStyle(Apachurra())
                        .accessibilityLabel("Matemáticas")
                        .accessibilityHint("Abre el libro")
                        .accessibilityIdentifier("libro")
                        .saleDe(espacio)
                        GisView(cara: .risa, pose: .saluda).frame(width: 148 * k)
                    }
                    repisa(k) {
                        ForEach([Materia.fisica, .quimica], id: \.self) { m in
                            LibroCerrado(materia: m, ancho: 138 * k, alto: 186 * k, pronto: true)
                                .accessibilityElement()
                                .accessibilityLabel("\(m.nombre), próximamente")
                        }
                        Lomo().frame(width: 18 * k, height: 128 * k).accessibilityHidden(true)
                    }
                }
                .padding(.bottom, 24)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .background { Mueble().ignoresSafeArea() }
        .safeAreaInset(edge: .top, spacing: 0) { Cabecera(titulo: "Tu biblioteca", detalle: "Elige un libro y ábrelo") }
        .toolbar(.hidden, for: .navigationBar)
        .barraDeSecciones()
    }

    /// Lo que va parado en una tabla.
    private func repisa(_ k: CGFloat, @ViewBuilder _ cosas: () -> some View) -> some View {
        VStack(spacing: 0) {
            HStack(alignment: .bottom, spacing: 24 * k, content: cosas)
                .frame(maxWidth: .infinity)
                .padding(.top, 34 * k)
            VStack(spacing: 0) {
                Color(hex: 0xE0A76C).frame(height: 5)
                Color(hex: 0xC98B52).frame(height: 13)
                Color.black.opacity(0.12).frame(height: 8)
            }
            .accessibilityHidden(true)
        }
    }
}

enum Materia: Hashable {
    case matematicas, fisica, quimica

    var nombre: String {
        switch self {
        case .matematicas: "Matemáticas"
        case .fisica: "Física"
        case .quimica: "Química"
        }
    }

    var tapa: Color {
        switch self {
        case .matematicas: .azul
        case .fisica: Color(hex: 0x5B2A8C)
        case .quimica: .amarillo
        }
    }

    /// El lomo va más oscuro.
    var lomo: Color {
        switch self {
        case .matematicas: .azulOscuro
        case .fisica: Color(hex: 0x431D6B)
        case .quimica: Color(hex: 0xDFA80F)
        }
    }

    var letra: Color { self == .quimica ? .tinta : .white }

    func dibujar(_ l: Lienzo) {
        switch self {
        case .matematicas: Ilustracion.triangulo(l)
        case .fisica: Ilustracion.pendulo(l)
        case .quimica: Ilustracion.matraz(l)
        }
    }
}

/// Un libro parado, visto de frente.
private struct LibroCerrado: View {
    let materia: Materia
    let ancho: CGFloat
    let alto: CGFloat
    /// Lo lleva el libro que ya se empezó.
    var separador = false
    var pronto = false

    var body: some View {
        let lomo = ancho * 0.12
        ZStack(alignment: .topLeading) {
            // Las hojas se asoman a la derecha.
            UnevenRoundedRectangle(bottomTrailingRadius: 2, topTrailingRadius: 3)
                .fill(Color(hex: 0xFFFDF5))
                .overlay(alignment: .trailing) {
                    HStack(spacing: 2) { ForEach(0..<2, id: \.self) { _ in Color(hex: 0xD9CFB8).frame(width: 1.5) } }.padding(.trailing, 2)
                }
                .frame(width: ancho + 2, height: alto - 9)
                .offset(x: 8, y: 5)
            materia.tapa.frame(width: ancho, height: alto)
                .overlay(alignment: .leading) { materia.lomo.frame(width: lomo) }
                .overlay {
                    RoundedRectangle(cornerRadius: 6).strokeBorder(materia.letra.opacity(0.35), lineWidth: 2.5)
                        .padding(EdgeInsets(top: 13, leading: lomo + 11, bottom: 13, trailing: 11))
                }
                .overlay {
                    VStack(spacing: alto * 0.04) {
                        Ilustracion { materia.dibujar($0) }.frame(width: ancho * 0.48, height: ancho * 0.48)
                        Text(materia.nombre).font(.custom("Fredoka-SemiBold", fixedSize: ancho / 9.4)).foregroundStyle(materia.letra)
                    }
                    .padding(.leading, lomo)
                    .padding(.bottom, pronto ? alto * 0.1 : 0)
                }
                .overlay(alignment: .bottom) {
                    if pronto {
                        Text("Próximamente")
                            .font(.custom("Fredoka-SemiBold", fixedSize: ancho / 9.4))
                            .foregroundStyle(Color.rosa)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 4)
                            .background(.white, in: .rect(cornerRadius: 7))
                            .rotationEffect(.degrees(-4))
                            .padding(.leading, lomo)
                            .padding(.bottom, alto * 0.05)
                    }
                }
                .clipShape(.rect(cornerRadius: 9))
            if separador { Cinta().fill(Color.rosa).frame(width: 22, height: alto * 0.24).offset(x: ancho * 0.76, y: -4) }
        }
        .frame(width: ancho + 10, height: alto, alignment: .topLeading)
    }
}

/// El separador: una tira con la punta en V.
private struct Cinta: Shape {
    func path(in r: CGRect) -> Path {
        Path { p in
            p.addLines([CGPoint(x: r.minX, y: r.minY), CGPoint(x: r.maxX, y: r.minY), CGPoint(x: r.maxX, y: r.maxY), CGPoint(x: r.midX, y: r.maxY - r.width * 0.45), CGPoint(x: r.minX, y: r.maxY)])
            p.closeSubpath()
        }
    }
}

/// Un librito de canto, de adorno.
private struct Lomo: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 4).fill(Color.verde).overlay {
            VStack(spacing: 5) {
                ForEach(0..<2, id: \.self) { _ in Color.white.opacity(0.45).frame(height: 2.5) }
                Spacer()
                Color.white.opacity(0.45).frame(height: 2.5)
            }
            .padding(.vertical, 14)
        }
    }
}

/// El fondo del librero.
private struct Mueble: View {
    var body: some View {
        HStack(spacing: 0) {
            Color(hex: 0xE6D6BF).frame(width: 12)
            Color(hex: 0xEFE3D2)
            Color(hex: 0xE6D6BF).frame(width: 12)
        }
    }
}

/// Se hunde un poco al tocarlo.
private struct Apachurra: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.scaleEffect(configuration.isPressed ? 0.96 : 1, anchor: .bottom).animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

// MARK: El libro abierto

/// Matemáticas: de la página se levanta el tema en el que se va, y abajo está el índice de cada grado.
struct LibroView: View {
    @Environment(Tienda.self) private var tienda
    @Environment(\.espacioDeLibros) private var espacio
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento
    /// Hojear otro grado no cambia en cuál se va; eso pasa al abrir un tema.
    @State private var grado = 1
    @State private var levantado = false
    @State private var cerrada: Parada?

    private static let papel = Color(hex: 0xFFFDF5), mueble = Color(hex: 0xEFE3D2)

    private var progreso: Progreso { tienda.progreso }
    private var actual: Parada? { progreso.actual(grado: grado) }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                portada
                VStack(spacing: 20) {
                    sigue
                    indice
                }
                .padding(.horizontal, 12)
                .padding(.bottom, 24)
                .background { Self.mueble.padding(.top, 34) }
            }
        }
        .foregroundStyle(Color.tinta)
        .font(.texto(16))
        // Al estirar la lista se ve azul arriba y el librero abajo.
        .background {
            VStack(spacing: 0) {
                Color.azul
                Self.mueble
            }
            .ignoresSafeArea()
        }
        .toolbarBackground(Color.azul, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .navigationBarTitleDisplayMode(.inline)
        .barraDeSecciones()
        .llegaDe(espacio)
        .onAppear { grado = progreso.grado }
        .task(id: grado) { await levantar() }
        .alert(cerrada?.nombre ?? "", isPresented: .init(get: { cerrada != nil }, set: { if !$0 { cerrada = nil } }), presenting: cerrada) { _ in
            Button("Entendido", role: .cancel) {}
        } message: { parada in
            Text(progreso.aviso(parada))
        }
    }

    /// Las figuras se paran al abrir y al cambiar de grado.
    private func levantar() async {
        guard !sinMovimiento, !Pruebas.activas else { return levantado = true }
        levantado = false
        try? await Task.sleep(for: .seconds(0.3))
        guard !Task.isCancelled else { return }
        withAnimation(.spring(duration: 0.55, bounce: 0.35)) { levantado = true }
    }

    // MARK: El libro que se levanta

    private var portada: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("Matemáticas").font(.titulo(32, .largeTitle)).accessibilityAddTraits(.isHeader)
            Text("\(grado).º de secundaria · \(progreso.dominados(grado: grado)) de 12 dominados").font(.texto(15, .subheadline))
            GeometryReader { g in
                let k = g.size.width / 353
                ZStack(alignment: .topLeading) {
                    PaginasAbiertas()
                    Canvas { gc, tam in
                        var c = gc
                        c.scaleBy(x: tam.width / 180, y: tam.width / 180)
                        Levantado.dibujar(actual?.tema?.id, c)
                    }
                    .frame(width: 158 * k, height: 158 * 130 / 180 * k)
                    .parado(levantado)
                    .offset(x: 17 * k, y: 31 * k)
                    GisView(cara: .risa, pose: .saluda).frame(width: 138 * k)
                        .parado(levantado)
                        .offset(x: 200 * k, y: 2 * k)
                }
            }
            .aspectRatio(353 / 172, contentMode: .fit)
            .accessibilityHidden(true)
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
        .padding(.bottom, 8)
        .background(Color.azul)
    }

    // MARK: Lo que sigue

    private var sigue: some View {
        Group {
            if let tema = actual?.tema {
                // Con letra muy grande, el botón pasa abajo del nombre.
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 12) {
                        donde(tema)
                        continuar(tema).fixedSize()
                    }
                    VStack(alignment: .leading, spacing: 10) {
                        donde(tema)
                        continuar(tema)
                    }
                }
            } else {
                VStack(alignment: .leading, spacing: 2) {
                    let dominados = progreso.dominados(grado: grado)
                    Text(dominados == 12 ? "¡Terminaste \(grado).º!" : dominados > 0 ? "Más temas en preparación" : "Este grado viene en camino").font(.titulo(20))
                    Text(dominados == 12 ? "Dominas sus 12 temas. Repásalos cuando quieras." : dominados > 0 ? "Vas al corriente con este libro." : "Aquí abajo puedes ver lo que trae.").font(.texto(15, .subheadline))
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.leading, 18)
        .padding(.trailing, 14)
        .padding(.vertical, 13)
        .background(.white, in: .rect(cornerRadius: 20))
        .shadow(color: Color(hex: 0x3C1E0A).opacity(0.16), radius: 6, y: 4)
        .padding(.horizontal, 4)
    }

    private func donde(_ tema: any Tema) -> some View {
        VStack(alignment: .leading, spacing: 1) {
            Text(tema.nombre).font(.titulo(20)).frame(minWidth: 130, idealWidth: 130, maxWidth: .infinity, alignment: .leading).fixedSize(horizontal: false, vertical: true)
            Text(avance(tema)).font(.texto(15, .subheadline))
        }
    }

    private func avance(_ tema: any Tema) -> String {
        progreso.siguienteClase(tema).map { "Clase \($0 + 1) de \(tema.clases.count)" } ?? "Falta el examen"
    }

    private func continuar(_ tema: any Tema) -> some View {
        Button(progreso.clasesHechas(grado: grado) == 0 ? "Empezar" : "Continuar") {
            tienda.progreso.grado = grado
            tienda.continuar(tema)
            tienda.ruta.insert(.libro, at: 0)
        }
        .buttonStyle(BotonGrande())
    }

    // MARK: El índice

    private var indice: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 6) {
                ForEach(1...3, id: \.self) { g in
                    Button { grado = g } label: {
                        Text("\(g).º")
                            .font(.titulo(19, .headline))
                            .frame(width: 78)
                            .frame(minHeight: 46)
                            .background(g == grado ? Self.papel : Color(hex: 0xDCCBB0), in: UnevenRoundedRectangle(topLeadingRadius: 13, topTrailingRadius: 13))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("\(g).º de secundaria")
                    .accessibilityAddTraits(g == grado ? .isSelected : [])
                    .accessibilityIdentifier("grado-\(g)")
                }
            }
            .padding(.leading, 14)
            VStack(spacing: 0) {
                ForEach(Temario.grados[grado - 1], id: \.numero) { parada in
                    renglon(parada)
                    if parada.numero < 12 { Color(hex: 0xE9E0CB).frame(height: 1.5).padding(.horizontal, 16) }
                }
            }
            .padding(.vertical, 6)
            .background(Self.papel, in: .rect(cornerRadius: 14))
        }
    }

    private func renglon(_ parada: Parada) -> some View {
        let estado = progreso.estado(parada), lista = estado == .dominado || estado == .abierto
        return Button { tocar(parada) } label: {
            HStack(spacing: 12) {
                Group {
                    if let id = parada.tema?.id { Dibujito(id: id).opacity(lista ? 1 : 0.45) } else { Image(systemName: "hourglass").font(.system(size: 18, weight: .semibold)).foregroundStyle(Color(hex: 0x8D849F)) }
                }
                .frame(width: 36, height: 36)
                VStack(alignment: .leading, spacing: 1) {
                    Text("\(parada.numero). \(parada.nombre)").font(.titulo(17, .headline))
                    if estado == .abierto, let tema = parada.tema { Text(avance(tema)).font(.texto(14, .footnote)) }
                    if parada.tema == nil { Text("En preparación").font(.texto(14, .footnote)) }
                }
                .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 4)
                switch estado {
                case .dominado: Canvas { gc, _ in Lienzo(gc: gc).estrella(13, 14, 11) }.frame(width: 26, height: 26)
                case .abierto: Image(systemName: "play.fill").font(.system(size: 18, weight: .bold)).foregroundStyle(Color.rosa).frame(width: 26)
                case .cerrado, .enPreparacion:
                    if parada.tema != nil { Image(systemName: "lock.fill").font(.system(size: 16, weight: .bold)).foregroundStyle(Color(hex: 0x8D849F)).frame(width: 26) }
                }
            }
            .multilineTextAlignment(.leading)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .frame(minHeight: 58)
            .background(estado == .abierto ? Color.crema : .clear)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityAddTraits(.isButton)
        .accessibilityLabel("\(parada.numero). \(parada.nombre)")
        .accessibilityValue(parada.tema == nil ? "en preparación" : estado == .dominado ? "dominado" : estado == .abierto ? "abierto" : "cerrado")
        .accessibilityIdentifier("tema-\(parada.numero)")
    }

    private func tocar(_ parada: Parada) {
        guard let tema = parada.tema, progreso.estado(parada) != .cerrado else { return cerrada = parada }
        tienda.progreso.grado = grado
        tienda.ruta.append(.tema(tema.id))
    }
}

/// Las dos hojas acostadas, vistas de frente. Se dibujan en 353 × 172.
private struct PaginasAbiertas: View {
    var body: some View {
        Canvas { gc, tam in
            var c = gc
            c.scaleBy(x: tam.width / 353, y: tam.width / 353)
            let l = Lienzo(gc: c)
            l.elipse(176, 66, 64, 64, .white.opacity(0.08))
            l.elipse(176, 66, 110, 110, .white.opacity(0.07))
            l.forma("M0 168L30 78Q104 62 176 86Q250 62 323 78L353 168Q260 152 176 172Q92 152 0 168Z", .azulOscuro)
            l.forma("M9 159L36 76Q106 60 176 83V164Q94 144 9 159Z", Color(hex: 0xFFFDF5))
            l.forma("M344 159L317 76Q248 60 176 83V164Q258 144 344 159Z", Color(hex: 0xF6EFDD))
            l.forma("M176 83Q166 78 156 76L150 151Q164 155 176 164Z", .black.opacity(0.06))
            l.linea("M176 83V164", Color(hex: 0xD9CFB8), 2.5)
            l.elipse(270, 133, 46, 7, .black.opacity(0.14))
        }
    }
}

private extension View {
    /// De acostado a parado, con las bisagras abajo.
    func parado(_ arriba: Bool) -> some View {
        rotation3DEffect(.degrees(arriba ? 0 : 88), axis: (x: 1, y: 0, z: 0), anchor: .bottom, perspective: 0.4).opacity(arriba ? 1 : 0)
    }
}

// MARK: Del librero al libro

private struct EspacioDeLibros: EnvironmentKey { static let defaultValue: Namespace.ID? = nil }

extension EnvironmentValues {
    /// Une el libro de la repisa con el abierto, para que uno se vuelva el otro.
    var espacioDeLibros: Namespace.ID? {
        get { self[EspacioDeLibros.self] }
        set { self[EspacioDeLibros.self] = newValue }
    }
}

private extension View {
    // Crecer desde la repisa existe desde iOS 18; antes, la pantalla entra como cualquier otra.
    @ViewBuilder
    func saleDe(_ espacio: Namespace.ID?) -> some View {
        if #available(iOS 18, *), let espacio { matchedTransitionSource(id: "libro", in: espacio) } else { self }
    }

    @ViewBuilder
    func llegaDe(_ espacio: Namespace.ID?) -> some View {
        if #available(iOS 18, *), let espacio { navigationTransition(.zoom(sourceID: "libro", in: espacio)) } else { self }
    }
}

/// El encabezado amarillo de cada sección.
struct Cabecera<Lado: View>: View {
    let titulo: String
    let detalle: String
    @ViewBuilder var lado: Lado

    var body: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 2) {
                Text(titulo).font(.titulo(32, .largeTitle)).accessibilityAddTraits(.isHeader)
                Text(detalle).font(.texto(15, .subheadline))
            }
            Spacer(minLength: 8)
            lado
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(Color.amarillo.ignoresSafeArea(edges: .top))
    }
}

extension Cabecera where Lado == EmptyView {
    init(titulo: String, detalle: String) { self.init(titulo: titulo, detalle: detalle) { EmptyView() } }
}
