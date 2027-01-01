import SwiftUI

extension Color {
    init(hex: UInt32) {
        self.init(.sRGB, red: Double(hex >> 16 & 0xFF) / 255, green: Double(hex >> 8 & 0xFF) / 255, blue: Double(hex & 0xFF) / 255)
    }

    static let tinta = Color(hex: 0x2A1B3D)
    static let amarillo = Color(hex: 0xFFCF33)
    static let crema = Color(hex: 0xFFF1C2)
    static let rosa = Color(hex: 0xD01755)
    static let rosaClaro = Color(hex: 0xFFB9CF)
    static let azul = Color(hex: 0x1B5CC0)
    static let azulOscuro = Color(hex: 0x12438F)
    static let morado = Color(hex: 0x4A3764)
    static let verde = Color(hex: 0x1F7A4D)
    static let violeta = Color(hex: 0x8656C4)
    static let lila = Color(hex: 0xEFE6FB)
    /// El cielo del camino.
    static let noche = Color(hex: 0x12306E)
    /// Contornos y tramos vacíos.
    static let linea = Color(hex: 0xDEDAE8)
}

extension Font {
    static func titulo(_ tam: CGFloat, _ estilo: TextStyle = .title2) -> Font { .custom("Fredoka-SemiBold", size: tam, relativeTo: estilo) }
    static func texto(_ tam: CGFloat = 16, _ estilo: TextStyle = .body) -> Font { .custom("Lexend-Regular", size: tam, relativeTo: estilo) }
    static func fuerte(_ tam: CGFloat = 16, _ estilo: TextStyle = .body) -> Font { .custom("Lexend-SemiBold", size: tam, relativeTo: estilo) }
    /// La letra del pizarrón. Es más grande que otras del mismo tamaño, por eso se reduce.
    static func gis(_ tam: CGFloat) -> Font { .custom("PlaypenSans-SemiBold", fixedSize: tam * 0.82) }
}

/// Botón ancho de las acciones principales.
struct BotonGrande: ButtonStyle {
    var fondo = Color.rosa
    var letra = Color.white

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.fuerte(17))
            .multilineTextAlignment(.center)
            .foregroundStyle(letra)
            .frame(maxWidth: .infinity, minHeight: 54)
            .padding(.horizontal, 16)
            .background(fondo, in: .rect(cornerRadius: 14))
            .opacity(configuration.isPressed ? 0.75 : 1)
    }
}

/// Opción de respuesta: ocupa todo el ancho y crece con el texto.
struct BotonOpcion: ButtonStyle {
    var alto: CGFloat = 72
    var tam: CGFloat = 17

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.fuerte(tam))
            .multilineTextAlignment(.leading)
            .foregroundStyle(Color.tinta)
            .frame(maxWidth: .infinity, minHeight: alto, alignment: .leading)
            .padding(.horizontal, 16)
            .padding(.vertical, 6)
            .background(Color.crema, in: .rect(cornerRadius: 14))
            .opacity(configuration.isPressed ? 0.7 : 1)
    }
}

/// Tarjeta con un dato pequeño arriba y uno grande abajo.
struct Dato: View {
    let nombre: String
    let valor: String
    var oscuro = false

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(nombre).font(.texto(14, .footnote))
            Text(valor).font(.titulo(24)).minimumScaleFactor(0.6).lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .foregroundStyle(oscuro ? .white : Color.tinta)
        .background(oscuro ? Color.tinta : .crema, in: .rect(cornerRadius: 14))
        .accessibilityElement(children: .combine)
    }
}

/// La operación escrita en grande.
struct Operacion: View {
    let texto: String

    var body: some View {
        Text(texto)
            .font(.titulo(42, .largeTitle))
            .lineLimit(1)
            .minimumScaleFactor(0.5)
            .frame(maxWidth: .infinity)
            .padding(16)
            .background(Color.crema, in: .rect(cornerRadius: 18))
    }
}

/// El iPhone SE y otros de menos de 700 puntos de alto: ahí Gis y el teclado se aprietan un poco.
@MainActor enum Pantalla {
    static let chica = UIScreen.main.bounds.height < 700
}

extension View {
    /// En un teléfono chico el botón de abajo siempre se ve: si lo de en medio no cabe, se desliza.
    @ViewBuilder
    func deslizaSiNoCabe() -> some View {
        if Pantalla.chica {
            ViewThatFits(in: .vertical) {
                self
                ScrollView { self }.scrollBounceBehavior(.basedOnSize)
            }
            .frame(maxHeight: .infinity)
        } else { self }
    }
}

extension String {
    /// Une cada signo con sus números para que una cuenta no se parta entre dos renglones.
    /// Las fracciones se dejan igual, porque se dibujan con su raya.
    var pegado: String {
        contains("/") ? self : "+−×÷=".reduce(replacingOccurrences(of: " %", with: "\u{A0}%")) {
            $0.replacingOccurrences(of: " \($1)", with: "\u{A0}\($1)").replacingOccurrences(of: "\($1) ", with: "\($1)\u{A0}")
        }
    }
}

extension ToolbarContent {
    /// iOS 26 pone un fondo de cristal a cada botón de la barra; aquí el botón ya trae el suyo.
    @ToolbarContentBuilder
    func sinFondoDelSistema() -> some ToolbarContent {
        if #available(iOS 26, *) { sharedBackgroundVisibility(.hidden) } else { self }
    }
}

extension View {
    /// Barra de navegación del color de cada sección.
    func barra(_ titulo: String, fondo: Color = .amarillo, clara: Bool = false) -> some View {
        navigationTitle(titulo)
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(fondo, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(clara ? .dark : .light, for: .navigationBar)
            .toolbar(.hidden, for: .tabBar)
    }

    /// La barra de Inicio, Materias, Camino y Cuaderno, siempre sobre blanco.
    func barraDeSecciones() -> some View {
        toolbarBackground(.white, for: .tabBar).toolbarBackground(.visible, for: .tabBar)
    }

    /// Zona fija de abajo, al alcance del pulgar.
    func pie<Contenido: View>(fondo: Color = .white, visible: Bool = true, @ViewBuilder _ contenido: () -> Contenido) -> some View {
        safeAreaInset(edge: .bottom, spacing: 0) {
            if visible {
                VStack(spacing: 12, content: contenido)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .frame(maxWidth: .infinity)
                    .background(fondo)
            }
        }
    }
}
