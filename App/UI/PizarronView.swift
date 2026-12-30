import SwiftUI

/// Pizarrón donde los trazos aparecen poco a poco, como si alguien los dibujara.
struct PizarronView: View {
    let trazos: [Trazo]
    /// Lo que ya estaba dibujado. Se atenúa para que resalte lo nuevo, menos lo fijo.
    var previos: [Trazo] = []
    let descripcion: String
    var ancho = 342.0
    var alto = 410.0
    /// Falso para mostrarlo ya terminado, como en los apuntes.
    var animado = true
    /// Verdadero para acabar de golpe lo que falte por dibujar.
    var terminado = false
    var toque: Paso.Toque?
    var elegido: Int?
    var tocar: (Int) -> Void = { _ in }

    @State private var tiempo = 0.0
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var fin: Double { trazos.map(\.fin).max() ?? 0 }
    private var completo: Bool { !animado || sinMovimiento || Pruebas.quietas }

    var body: some View {
        GeometryReader { g in
            let k = g.size.width / ancho
            ZStack(alignment: .topLeading) {
                if !previos.isEmpty { DibujoGis(trazos: previos, ancho: ancho, tiempo: .greatestFiniteMagnitude, atenuado: true) }
                // Un segundo de más distingue «terminado» del final normal, y así la animación en curso se corta.
                DibujoGis(trazos: trazos, ancho: ancho, tiempo: completo || terminado ? fin + 1 : tiempo)
                if let toque {
                    // Un poco más chicos si están muy juntos, para que no se encimen.
                    let tam = min(50, toque.separacion * k - 3)
                    ForEach(toque.lugares.indices, id: \.self) { i in
                        Button { tocar(i) } label: { lugar(i, toque, tam: tam) }
                            .buttonStyle(.plain)
                            .accessibilityLabel("Lugar vacío \(i + 1), de arriba abajo")
                            .marcaCorrecta(i == toque.correcto)
                            .position(x: toque.lugares[i].x * k, y: toque.lugares[i].y * k)
                    }
                }
            }
        }
        .aspectRatio(ancho / alto, contentMode: .fit)
        .background(Color(hex: 0x1D5948))
        .clipShape(.rect(cornerRadius: 6))
        .padding(9)
        .background(Color(hex: 0xB5793F), in: .rect(cornerRadius: 14))
        .accessibilityElement(children: toque == nil ? .ignore : .contain)
        .accessibilityLabel("Pizarrón. \(descripcion)")
        .onAppear {
            guard !completo else { return }
            withAnimation(.linear(duration: fin)) { tiempo = fin }
        }
    }

    private func lugar(_ i: Int, _ toque: Paso.Toque, tam: Double) -> some View {
        let puesto = elegido == i
        return Text(puesto ? toque.marca : " ")
            .font(.gis(30))
            .foregroundStyle(Color.tinta)
            .lineLimit(1)
            .minimumScaleFactor(0.5)
            .padding(.horizontal, 5)
            .frame(width: tam, height: tam)
            .background(puesto ? (i == toque.correcto ? Color.amarillo : Color(hex: 0xFF8FAB)) : Color.white.opacity(0.001), in: .circle)
            .overlay { Circle().strokeBorder(Color.amarillo, style: StrokeStyle(lineWidth: 3, dash: [7, 5])) }
            .contentShape(.circle)
    }
}

private struct DibujoGis: View, Animatable {
    let trazos: [Trazo]
    let ancho: Double
    var tiempo: Double
    var atenuado = false
    var papel = false

    var animatableData: Double {
        get { tiempo }
        set { tiempo = newValue }
    }

    var body: some View {
        Canvas { gc, tam in
            var c = gc
            c.scaleBy(x: tam.width / ancho, y: tam.width / ancho)
            for trazo in trazos where tiempo > trazo.inicio || tiempo >= trazo.fin {
                c.opacity = atenuado && !trazo.fijo ? 0.4 : 1
                pintar(trazo, c, avance: trazo.duracion == 0 ? 1 : min(1, (tiempo - trazo.inicio) / trazo.duracion))
            }
        }
    }

    /// En papel, el amarillo solo sirve para rellenar: escrito no se lee.
    private func color(_ tinta: Trazo.Tinta, relleno: Bool) -> Color {
        if papel {
            return switch tinta {
            case .gis: .tinta
            case .amarillo: relleno ? .amarillo : .azul
            case .rosa: relleno ? Color(hex: 0xFF8FAB) : .rosa
            case .tenue: .tinta.opacity(0.3)
            }
        }
        return switch tinta {
        case .gis: Color(hex: 0xFBF7E6)
        case .amarillo: .amarillo
        case .rosa: Color(hex: 0xFF8FAB)
        case .tenue: Color(hex: 0xFBF7E6).opacity(0.3)
        }
    }

    private func pintar(_ trazo: Trazo, _ gc: GraphicsContext, avance: Double) {
        var c = gc
        var relleno = false
        if case .relleno = trazo.forma { relleno = true }
        let tinta = color(trazo.tinta, relleno: relleno)
        switch trazo.forma {
        case let .linea(svg, grosor):
            c.stroke(Lienzo.camino(svg).trimmedPath(from: 0, to: avance), with: .color(tinta), style: StrokeStyle(lineWidth: grosor, lineCap: .round, lineJoin: .round))
        case let .puntos(svg):
            c.opacity *= avance
            c.stroke(Lienzo.camino(svg), with: .color(tinta), style: StrokeStyle(lineWidth: 4, lineCap: .round, dash: [3, 13]))
        case let .relleno(svg):
            c.opacity *= avance
            c.fill(Lienzo.camino(svg), with: .color(tinta))
        case let .texto(t, x, y, tam, ancla):
            c.opacity *= avance
            let texto = c.resolve(Text(t).font(.gis(tam)).foregroundStyle(tinta))
            let limite = CGSize(width: 1000, height: 300), medida = texto.measure(in: limite)
            let inicio = switch ancla {
            case .inicio: x
            case .centro: x - medida.width / 2
            case .fin: x - medida.width
            }
            c.draw(texto, at: CGPoint(x: inicio, y: y - texto.firstBaseline(in: limite)), anchor: .topLeading)
        }
    }
}

/// Un dibujo del pizarrón pasado a la hoja: sin marco y con tinta.
struct LapizView: View {
    let trazos: [Trazo]
    let ancho: Double
    let alto: Double

    var body: some View {
        DibujoGis(trazos: trazos, ancho: ancho, tiempo: .greatestFiniteMagnitude, papel: true).aspectRatio(ancho / alto, contentMode: .fit)
    }
}

/// Lo que se lleva de una clase al terminarla.
struct ApunteView: View {
    let apunte: Apunte

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            PizarronView(trazos: apunte.trazos, descripcion: apunte.descripcion, ancho: 334, alto: 138, animado: false)
            ForEach(apunte.ideas.indices, id: \.self) { i in
                tarjeta(apunte.ideas[i].titulo, apunte.ideas[i].detalle, i.isMultiple(of: 2) ? .crema : .azul, i.isMultiple(of: 2) ? .tinta : .white)
            }
            tarjeta("Error común", apunte.errorComun, .tinta, .white)
        }
    }

    private func tarjeta(_ titulo: String, _ detalle: String, _ fondo: Color, _ letra: Color) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(titulo).font(.titulo(19))
            Text(detalle).font(.fuerte(16))
        }
        .foregroundStyle(letra)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16)
        .padding(.vertical, 11)
        .background(fondo, in: .rect(cornerRadius: 16))
        .accessibilityElement(children: .combine)
    }
}
