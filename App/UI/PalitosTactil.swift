import SwiftUI

/// Tres palitos: el de abajo está quieto y los otros dos giran. Se jalan de la punta hasta que se tocan.
struct PalitosTactil: View {
    let palitos: Palitos
    @Binding var partida: Partida
    @State private var jalando: Palitos.Lado?
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var listo: Bool { partida.estado == .listo }

    var body: some View {
        VStack(spacing: 12) {
            GeometryReader { g in
                let alto = Double(max(palitos.izquierdo, palitos.derecho))
                let unidad = min((Double(g.size.width) - 60) / Double(palitos.base), (Double(g.size.height) - 70) / alto, 56)
                let x = (Double(g.size.width) - Double(palitos.base) * unidad) / 2, y = Double(g.size.height) - 34
                PalitosDibujo(palitos: palitos, izquierdo: partida.palitos.izquierdo, derecho: partida.palitos.derecho, x: x, y: y, unidad: unidad, mangos: !listo)
                    .animation(listo && !sinMovimiento ? .snappy(duration: 0.3) : nil, value: partida.palitos.izquierdo + partida.palitos.derecho * 1000)
                    .contentShape(.rect)
                    .gesture(DragGesture(minimumDistance: 0).onChanged { mover($0, x, y, unidad) }.onEnded { _ in jalando = nil })
                    .overlay {
                        punta(.izquierdo, "Punta izquierda", x, y, unidad)
                        punta(.derecho, "Punta derecha", x, y, unidad)
                    }
            }
            .accessibilityElement(children: .contain)
            .accessibilityIdentifier("palitos")
            .accessibilityLabel("Palitos de \(palitos.base), \(palitos.izquierdo) y \(palitos.derecho)")
            if !listo {
                Button("No alcanza a cerrar") { partida.noCierra() }.buttonStyle(BotonGrande(fondo: .crema, letra: .tinta))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .sensoryFeedback(.selection, trigger: Int(partida.palitos.izquierdo / 10) * 100 + Int(partida.palitos.derecho / 10))
    }

    private func lugar(_ lado: Palitos.Lado, _ x: Double, _ y: Double, _ unidad: Double) -> CGPoint {
        let p = palitos.punta(lado, lado == .izquierdo ? partida.palitos.izquierdo : partida.palitos.derecho)
        return CGPoint(x: x + p.x * unidad, y: y - p.y * unidad)
    }

    /// Para VoiceOver y las pruebas: cada punta se abre o se cierra de 5 en 5 grados.
    private func punta(_ lado: Palitos.Lado, _ nombre: String, _ x: Double, _ y: Double, _ unidad: Double) -> some View {
        let grados = lado == .izquierdo ? partida.palitos.izquierdo : partida.palitos.derecho
        return Color.clear
            .frame(width: 44, height: 44)
            .accessibilityElement()
            .accessibilityLabel(nombre)
            .accessibilityValue("Abierta \(Int(grados)) grados")
            .accessibilityAdjustableAction { partida.girar(lado, a: grados + ($0 == .increment ? 5 : -5)) }
            .position(lugar(lado, x, y, unidad))
            .allowsHitTesting(false)
    }

    private func mover(_ v: DragGesture.Value, _ x: Double, _ y: Double, _ unidad: Double) {
        func lejos(_ lado: Palitos.Lado) -> Double {
            let p = lugar(lado, x, y, unidad)
            return hypot(v.startLocation.x - p.x, v.startLocation.y - p.y)
        }
        // Se mueve el palito cuya punta quedó más cerca del dedo.
        if jalando == nil { jalando = lejos(.izquierdo) <= lejos(.derecho) ? .izquierdo : .derecho }
        guard let lado = jalando else { return }
        let dx = lado == .izquierdo ? v.location.x - x : x + Double(palitos.base) * unidad - v.location.x, dy = y - v.location.y
        guard hypot(dx, dy) > 20 else { return }
        partida.girar(lado, a: dy < 0 ? (dx < 0 ? 180 : 0) : atan2(dy, dx) * 180 / .pi)
    }
}

private struct PalitosDibujo: View, Animatable {
    let palitos: Palitos
    var izquierdo: Double
    var derecho: Double
    let x: Double
    let y: Double
    let unidad: Double
    /// Los círculos azules de donde se jala.
    let mangos: Bool

    var animatableData: AnimatablePair<Double, Double> {
        get { .init(izquierdo, derecho) }
        set { (izquierdo, derecho) = (newValue.first, newValue.second) }
    }

    var body: some View {
        Canvas { gc, _ in
            let l = Lienzo(gc: gc)
            EscenaTriangulos.palitos(l, palitos, izquierdo: izquierdo, derecho: derecho, x: x, y: y, unidad: unidad, grueso: 17)
            guard mangos else { return }
            for p in [palitos.punta(.izquierdo, izquierdo), palitos.punta(.derecho, derecho)] {
                let (cx, cy) = (x + p.x * unidad, y - p.y * unidad)
                l.elipse(cx, cy, 25, 25, .azul.opacity(0.18))
                l.elipse(cx, cy, 16, 16, .white)
                l.elipse(cx, cy, 13, 13, .azul)
            }
        }
        .accessibilityHidden(true)
    }
}
