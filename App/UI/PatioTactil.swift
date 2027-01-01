import SwiftUI

/// Un patio que se agranda jalando su esquina de arriba a la derecha. Las losetas aparecen solas; no se dice cuántas van.
struct PatioTactil: View {
    @Binding var partida: Partida

    private var listo: Bool { partida.estado == .listo }

    var body: some View {
        GeometryReader { g in
            let lado = min((Double(g.size.width) - 110) / Double(Patio.bases.upperBound), (Double(g.size.height) - 76) / Double(Patio.alturas.upperBound), 44)
            let x = (Double(g.size.width) - Double(Patio.bases.upperBound) * lado) / 2 + 29, y = (Double(g.size.height) + Double(Patio.alturas.upperBound) * lado) / 2 - 8
            let esquina = CGPoint(x: x + Double(partida.patio.base) * lado, y: y - Double(partida.patio.altura) * lado)
            Canvas { gc, tam in
                let l = Lienzo(gc: gc)
                l.rect(0, 0, tam.width, tam.height, EscenaPatio.pasto, radio: 18)
                // Los lugares que todavía no se cubren.
                for f in 0..<Patio.alturas.upperBound { for c in 0..<Patio.bases.upperBound {
                    l.rect(x + Double(c) * lado + 2, y - Double(f + 1) * lado + 2, lado - 4, lado - 4, .white.opacity(0.28), radio: 4)
                } }
                EscenaPatio.patio(l, base: partida.patio.base, altura: partida.patio.altura, x: x, y: y, lado: lado)
                EscenaPatio.medidas(l, base: partida.patio.base, altura: partida.patio.altura, x: x, y: y, lado: lado)
                guard !listo else { return }
                l.elipse(esquina.x, esquina.y, 25, 25, .azul.opacity(0.22))
                l.elipse(esquina.x, esquina.y, 16, 16, .white)
                l.elipse(esquina.x, esquina.y, 13, 13, .azul)
            }
            .accessibilityHidden(true)
            .contentShape(.rect)
            .gesture(DragGesture(minimumDistance: 0).onChanged { v in
                partida.extender(Int(((v.location.x - x) / lado).rounded()), Int(((y - v.location.y) / lado).rounded()))
            }, including: listo ? .subviews : .all)
            .overlay {
                // Para VoiceOver: cada medida se cambia por separado.
                medida("Esquina: largo", partida.patio.base) { partida.extender(partida.patio.base + $0, partida.patio.altura) }.position(esquina)
                medida("Esquina: alto", partida.patio.altura) { partida.extender(partida.patio.base, partida.patio.altura + $0) }.position(x: esquina.x, y: esquina.y + 1)
            }
        }
        .frame(maxHeight: 360)
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("patio")
        .accessibilityLabel("Patio de \(partida.patio.base) por \(partida.patio.altura) metros")
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .frame(maxHeight: .infinity)
        .sensoryFeedback(.selection, trigger: partida.patio.base * 10 + partida.patio.altura)
    }

    private func medida(_ nombre: String, _ valor: Int, cambiar: @escaping (Int) -> Void) -> some View {
        Color.clear
            .frame(width: 44, height: 44)
            .accessibilityElement()
            .accessibilityLabel(nombre)
            .accessibilityValue("\(valor) metros")
            .accessibilityAdjustableAction { cambiar($0 == .increment ? 1 : -1) }
            .allowsHitTesting(false)
    }
}
