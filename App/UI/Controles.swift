import SwiftUI

/// Los controles que se pueden mover en este momento.
struct Controles: View {
    let tema: any Tema
    let fijos: Set<Clave>
    @Binding var valores: Valores

    var body: some View {
        ForEach(tema.controles.filter { !fijos.contains($0.clave) }) { control in
            if control.opciones.isEmpty { deslizador(control) } else { opciones(control) }
        }
    }

    private func mover(_ control: Control, a valor: Int) {
        valores = tema.cambiar(control.clave, a: valor, en: valores)
    }

    private func deslizador(_ control: Control) -> some View {
        let actual = valores[control.clave]!, rango = tema.rango(control, valores)
        return VStack(spacing: 0) {
            HStack {
                Text(control.nombre).font(.fuerte(16))
                Spacer()
                Text(num(actual)).font(.titulo(26)).contentTransition(.numericText())
            }
            .accessibilityHidden(true)
            HStack(spacing: 12) {
                paso("minus", "Bajar \(control.nombre)", actual > rango.lowerBound) { mover(control, a: actual - 1) }
                Slider(value: Binding(get: { Double(actual) }, set: { mover(control, a: Int($0.rounded())) }),
                       in: Double(rango.lowerBound)...Double(rango.upperBound), step: 1)
                    .accessibilityLabel(control.nombre)
                    .accessibilityValue(num(actual))
                paso("plus", "Subir \(control.nombre)", actual < rango.upperBound) { mover(control, a: actual + 1) }
            }
        }
        .sensoryFeedback(.selection, trigger: actual)
    }

    private func paso(_ icono: String, _ etiqueta: String, _ activo: Bool, _ accion: @escaping () -> Void) -> some View {
        Button(action: accion) {
            Image(systemName: icono)
                .font(.system(size: 20, weight: .bold))
                .frame(width: 52, height: 48)
                .background(Color.crema, in: .rect(cornerRadius: 14))
                .opacity(activo ? 1 : 0.4)
        }
        .buttonStyle(.plain)
        .disabled(!activo)
        .accessibilityLabel(etiqueta)
    }

    private func opciones(_ control: Control) -> some View {
        HStack(spacing: 8) {
            ForEach(control.opciones.indices, id: \.self) { i in
                let elegida = valores[control.clave] == i
                Button { mover(control, a: i) } label: {
                    Text(control.opciones[i])
                        .font(.fuerte(16))
                        .foregroundStyle(elegida ? .white : Color.tinta)
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .background(elegida ? Color.tinta : .crema, in: .rect(cornerRadius: 12))
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(elegida ? .isSelected : [])
            }
        }
    }
}

/// El experimento sin ninguna meta.
struct LibreView: View {
    let tema: any Tema
    @State private var valores: Valores

    init(tema: any Tema) {
        self.tema = tema
        _valores = State(initialValue: tema.libre)
    }

    var body: some View {
        ScrollView {
            Escena(tema: tema, valores: valores)
            VStack(alignment: .leading, spacing: 14) {
                Text("Modo libre").font(.titulo(28, .title)).accessibilityAddTraits(.isHeader)
                Text("Aquí no hay meta. Mueve lo que quieras, inventa una pregunta y trata de responderla.")
                Operacion(texto: tema.operacion(valores, oculto: false))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20)
        }
        .background(.white)
        .pie { Controles(tema: tema, fijos: [], valores: $valores) }
        .barra(tema.nombre)
    }
}
