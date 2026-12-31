import SwiftUI

/// Una rueda que se jala por el piso. Deja pintada su orilla, y debajo aparecen los diámetros que caben en ella.
struct RuedaTactil: View {
    @Binding var partida: Partida

    private var listo: Bool { partida.estado == .listo }

    var body: some View {
        GeometryReader { g in
            let orilla = 22.0, r = (Double(g.size.width) - 2 * orilla) / (2 + 2 * .pi), largo = 2 * .pi * r
            let inicio = orilla + r, piso = Double(g.size.height) * 0.56, x = inicio + partida.vuelta * largo
            Canvas { gc, tam in
                let l = Lienzo(gc: gc)
                l.rect(0, 0, tam.width, tam.height, Color(hex: 0xDFF1FF), radio: 18)
                l.rect(0, piso, tam.width, tam.height - piso, EscenaPatio.pasto, radio: 18)
                l.rect(0, piso, tam.width, 24, EscenaPatio.pasto)
                // La orilla, estirada en el piso.
                l.linea("M\(inicio) \(piso)H\(x)", .rosa, 9, redonda: true)
                // Cada diámetro completo que ya cupo.
                for i in 0..<Int((partida.vuelta * .pi + 0.001).rounded(.down)) {
                    let a = inicio + Double(i) * 2 * r
                    l.rect(a + 2, piso + 18, 2 * r - 4, 26, .amarillo, radio: 7)
                    l.texto("\(i + 1)", a + r, piso + 31, 20)
                }
                if listo {
                    l.rect(inicio + 6 * r + 1, piso + 18, largo - 6 * r - 2, 26, .rosa, radio: 4)
                    l.texto("y un pedacito", inicio + largo, piso + 62, 18, ancla: .trailing)
                }
                rueda(l, x, piso - r - 4, r, giro: partida.vuelta * 360)
            }
            .accessibilityHidden(true)
            .contentShape(.rect)
            .gesture(DragGesture(minimumDistance: 0).onChanged { v in
                // Hay que empezar en la rueda: si no, brincaría hasta el dedo.
                guard abs(v.startLocation.y - (piso - r)) < r + 40 else { return }
                partida.rodar(a: (v.location.x - inicio) / largo)
            }, including: listo ? .subviews : .all)
            .overlay {
                Color.clear
                    .frame(width: 2 * r, height: 2 * r)
                    .accessibilityElement()
                    .accessibilityLabel("Rueda")
                    .accessibilityValue("\(Int((partida.vuelta * 100).rounded())) por ciento de la vuelta")
                    .accessibilityAdjustableAction { partida.rodar(a: partida.vuelta + ($0 == .increment ? 0.1 : -0.1)) }
                    .allowsHitTesting(false)
                    .position(x: x, y: piso - r)
            }
        }
        .frame(maxHeight: 280)
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("rueda")
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .frame(maxHeight: .infinity)
        .sensoryFeedback(.selection, trigger: Int(partida.vuelta * .pi))
    }

    /// Lleva su diámetro pintado y una marca en la orilla, que empieza y termina abajo.
    private func rueda(_ l: Lienzo, _ x: Double, _ y: Double, _ r: Double, giro: Double) {
        l.elipse(x, y, r, r, .white)
        l.aro(x, y, r - 3, .rosa, 7)
        let g = giro * .pi / 180, (dx, dy) = (-(r - 7) * sin(g), (r - 7) * cos(g))
        l.linea("M\(x - dx) \(y - dy)L\(x + dx) \(y + dy)", .amarillo, 7, redonda: true)
        l.elipse(x + dx, y + dy, 8, 8, .azul)
        l.elipse(x, y, 5, 5, .tinta)
    }
}
