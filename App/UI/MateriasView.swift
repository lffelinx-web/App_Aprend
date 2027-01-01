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
                        Text(materia.nombre).font(.custom("Fredoka-SemiBold", fixedSize: ancho / 8.2)).foregroundStyle(materia.letra)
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

/// El índice de Matemáticas: un capítulo por grado y dónde se quedó.
struct LibroView: View {
    @Environment(Tienda.self) private var tienda
    @Environment(\.espacioDeLibros) private var espacio

    private var progreso: Progreso { tienda.progreso }
    private let materia = Materia.matematicas

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(materia.nombre).font(.titulo(31, .largeTitle)).accessibilityAddTraits(.isHeader)
                        Text("Índice").font(.texto(17))
                    }
                    Spacer(minLength: 8)
                    Ilustracion { materia.dibujar($0) }.frame(width: 62, height: 62).padding(5).background(materia.tapa, in: .rect(cornerRadius: 14))
                }
                .padding(.bottom, 10)
                ForEach(1...3, id: \.self) { grado in
                    capitulo(grado)
                    Color(hex: 0xE9E0CB).frame(height: 1.5)
                }
                if let (tema, detalle) = donde {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(nuevo ? "Empiezas en" : "Te quedaste en").font(.titulo(18, .headline))
                        Text("\(tema.nombre) · \(detalle)").fixedSize(horizontal: false, vertical: true)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(14)
                    .background(Color.crema, in: .rect(cornerRadius: 14))
                    .padding(.top, 20)
                    Button(nuevo ? "Empezar" : "Continuar") {
                        tienda.continuar(tema)
                        tienda.ruta.insert(.libro, at: 0)
                    }
                    .buttonStyle(BotonGrande())
                    .padding(.top, 14)
                }
            }
            .padding(EdgeInsets(top: 22, leading: 24, bottom: 24, trailing: 18))
        }
        .scrollBounceBehavior(.basedOnSize)
        .foregroundStyle(Color.tinta)
        .font(.texto(16))
        .background(alignment: .leading) {
            // La sombra del doblez.
            LinearGradient(colors: [.black.opacity(0.13), .clear], startPoint: .leading, endPoint: .trailing).frame(width: 14)
        }
        .background(Color(hex: 0xFFFDF5))
        .clipShape(.rect(topLeadingRadius: 4, bottomLeadingRadius: 4, bottomTrailingRadius: 14, topTrailingRadius: 14))
        .padding(EdgeInsets(top: 10, leading: 20, bottom: 10, trailing: 10))
        .background(materia.tapa, in: .rect(cornerRadius: 18))
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .background { Color(hex: 0xEFE3D2).ignoresSafeArea() }
        .toolbarBackground(Color(hex: 0xEFE3D2), for: .navigationBar)
        .navigationBarTitleDisplayMode(.inline)
        .barraDeSecciones()
        .llegaDe(espacio)
    }

    private var nuevo: Bool { progreso.clasesHechas(grado: progreso.grado) == 0 }

    /// El tema y la clase que siguen en el grado elegido.
    private var donde: (any Tema, String)? {
        guard let tema = progreso.actual(grado: progreso.grado)?.tema else { return nil }
        return (tema, progreso.siguienteClase(tema).map { "Clase \($0 + 1) de \(tema.clases.count)" } ?? "Falta el examen")
    }

    private func capitulo(_ grado: Int) -> some View {
        let dominados = progreso.dominados(grado: grado), listo = Temario.grados[grado - 1].contains { $0.tema != nil }
        return Button {
            tienda.progreso.grado = grado
            tienda.irAlCamino()
        } label: {
            HStack(spacing: 12) {
                Text("\(grado).º")
                    .font(.titulo(20))
                    .foregroundStyle(.white)
                    .frame(width: 50, height: 50)
                    .background(listo ? materia.tapa : Color(hex: 0x8D849F), in: .rect(cornerRadius: 13))
                VStack(alignment: .leading, spacing: 5) {
                    Text("\(grado).º de secundaria").font(.titulo(19, .headline))
                    Text(listo ? "\(dominados) de 12 temas dominados" : "En preparación").font(.texto(14, .footnote))
                    if listo {
                        GeometryReader { g in
                            Capsule().fill(Color.linea)
                            Capsule().fill(Color.rosa).frame(width: g.size.width * Double(dominados) / 12)
                        }
                        .frame(height: 8)
                        .accessibilityHidden(true)
                    }
                }
                Spacer(minLength: 0)
                Image(systemName: "chevron.right").font(.system(size: 16, weight: .bold)).foregroundStyle(listo ? Color.rosa : Color(hex: 0x8D849F))
            }
            .multilineTextAlignment(.leading)
            .padding(.vertical, 13)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("grado-\(grado)")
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
