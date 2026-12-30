import SwiftUI

/// Un ángulo o un acordeón, centrado en el espacio que le toque.
struct FiguraAnguloView: View {
    let figura: FiguraAngulo
    /// Lo que mide un lado de largo 1.
    var largo = 240.0

    var body: some View {
        Canvas { gc, tam in EscenaAngulos.figura(Lienzo(gc: gc), figura, en: tam, largo: largo) }
            .accessibilityHidden(true)
    }
}

/// Tres tarjetas con ángulos: se toca uno, o todos en orden.
struct AngulosTactil: View {
    let angulos: Angulos
    let ayuda: Apunte?
    @Binding var partida: Partida

    var body: some View {
        VStack(spacing: 10) {
            ForEach(angulos.figuras.indices, id: \.self) { i in tarjeta(i) }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }

    private func tarjeta(_ i: Int) -> some View {
        let turno = partida.turno(delAngulo: i), mal = partida.estado == .casi && partida.elegida == i
        return Button { partida.tocarAngulo(i) } label: {
            FiguraAnguloView(figura: angulos.figuras[i])
                .frame(maxWidth: .infinity, minHeight: 70, maxHeight: 150)
                .background(turno != nil ? Color(hex: 0xD6E8FF) : .crema, in: .rect(cornerRadius: 18))
                .overlay { RoundedRectangle(cornerRadius: 18).strokeBorder(mal ? Color.rosa : turno != nil ? .azul : .clear, lineWidth: 4) }
                .overlay(alignment: .topLeading) {
                    if let turno {
                        // Si solo se toca uno, no hace falta decir en qué lugar.
                        Group { if angulos.toques.count > 1 { Text("\(turno)").font(.titulo(22)) } else { Image(systemName: "checkmark").font(.system(size: 18, weight: .bold)) } }
                            .foregroundStyle(.white)
                            .frame(width: 36, height: 36)
                            .background(Color.azul, in: .circle)
                            .padding(10)
                    }
                }
                .contentShape(.rect(cornerRadius: 18))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(angulos.figuras[i].descripcion)
        .accessibilityValue(turno.map { "Tocado, lugar \($0)" } ?? "")
        .marcaCorrecta(angulos.toques.first == i)
    }
}

/// El acordeón se abre arrastrando su lado de arriba, hasta que queda como el modelo.
struct AbrirTactil: View {
    let abertura: Abertura
    @Binding var partida: Partida
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var listo: Bool { partida.estado == .listo }
    private var regla: Bool { abertura.ayuda == .transportador }

    var body: some View {
        VStack(spacing: 6) {
            if let modelo = abertura.modelo {
                FiguraAnguloView(figura: modelo, largo: 220)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 90, maxHeight: 150)
                    .background(Color.crema, in: .rect(cornerRadius: 18))
                    .overlay(alignment: .topLeading) { Text("Este").font(.titulo(20)).foregroundStyle(Color.tinta).padding(.horizontal, 14).padding(.vertical, 10) }
                    .accessibilityElement()
                    .accessibilityLabel("Modelo. \(modelo.descripcion)")
            } else if abertura.ayuda == .lectura || (abertura.ayuda == .nada && listo) {
                Text("\(partida.abierto)°").font(.titulo(64)).foregroundStyle(Color.tinta).monospacedDigit()
            }
            GeometryReader { g in
                let lado = min(g.size.width / 2 - 26, (g.size.height - 34) / (1 + 2 * EscenaAngulos.grueso), 190) * (regla ? 0.8 : 1), punta = CGPoint(x: g.size.width / 2, y: g.size.height - lado * EscenaAngulos.grueso - 8)
                AcordeonDibujo(grados: Double(partida.abierto), lado: lado, punta: punta, mango: !listo, regla: regla)
                    .animation(listo && !sinMovimiento ? .snappy(duration: 0.3) : nil, value: partida.abierto)
                    .overlay {
                        if partida.abierto == abertura.inicio, !listo {
                            let p = EscenaAngulos.polar(punta.x, punta.y, lado, Double(partida.abierto))
                            Mano().position(x: p.x + 14, y: p.y + 24)
                        }
                    }
                    .contentShape(.rect)
                    .gesture(DragGesture(minimumDistance: 0).onChanged { mover($0.location, punta) })
            }
            .accessibilityElement()
            .accessibilityIdentifier("acordeon")
            .accessibilityLabel("Acordeón")
            .accessibilityValue("Abierto \(partida.abierto) grados")
            .accessibilityAdjustableAction { partida.abrir(a: partida.abierto + ($0 == .increment ? 5 : -5)) }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        // Un golpecito cada 10 grados, como los pliegues.
        .sensoryFeedback(.selection, trigger: partida.abierto / 10)
    }

    private func mover(_ dedo: CGPoint, _ punta: CGPoint) {
        let (x, y) = (dedo.x - punta.x, punta.y - dedo.y)
        // Cerca de la punta, el dedo no dice hacia dónde abrir.
        guard hypot(x, y) > 24 else { return }
        // Si el dedo se pasa hacia abajo, se queda en el tope de ese lado.
        partida.abrir(a: y < 0 ? (x < 0 ? 180 : 0) : Int((atan2(y, x) * 180 / .pi).rounded()))
    }
}

private struct AcordeonDibujo: View, Animatable {
    var grados: Double
    let lado: Double
    let punta: CGPoint
    /// El círculo azul de donde se jala.
    let mango: Bool
    /// Con el transportador alrededor.
    let regla: Bool

    var animatableData: Double {
        get { grados }
        set { grados = newValue }
    }

    var body: some View {
        Canvas { gc, _ in
            let l = Lienzo(gc: gc)
            if regla { EscenaAngulos.grados(l, punta.x, punta.y, lado * 1.16) }
            EscenaAngulos.acordeon(l, punta.x, punta.y, lado, grados)
            guard mango else { return }
            let p = EscenaAngulos.polar(punta.x, punta.y, lado, grados)
            l.elipse(p.x, p.y, 25, 25, .azul.opacity(0.18))
            l.elipse(p.x, p.y, 16, 16, .white)
            l.elipse(p.x, p.y, 13, 13, .azul)
        }
    }
}
