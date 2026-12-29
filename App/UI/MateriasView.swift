import SwiftUI

/// Las materias de secundaria. Por ahora solo Matemáticas tiene temas.
struct MateriasView: View {
    @Environment(Tienda.self) private var tienda

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                VStack(spacing: 0) {
                    encabezado("Matemáticas", "1.º, 2.º y 3.º", fondo: .azul, letra: .white) { Ilustracion.triangulo($0) }
                    ForEach(1...3, id: \.self) { grado in
                        if grado > 1 { Color.linea.frame(height: 1.5).padding(.horizontal, 20) }
                        renglon(grado)
                    }
                }
                .clipShape(.rect(cornerRadius: 18))
                .overlay { RoundedRectangle(cornerRadius: 18).strokeBorder(Color.linea, lineWidth: 1.5) }
                encabezado("Física", "2.º de secundaria", pronto: true, fondo: Color(hex: 0x5B2A8C), letra: .white) { Ilustracion.pendulo($0) }
                    .clipShape(.rect(cornerRadius: 18))
                encabezado("Química", "3.º de secundaria", pronto: true, fondo: .amarillo, letra: .tinta) { Ilustracion.matraz($0) }
                    .clipShape(.rect(cornerRadius: 18))
            }
            .padding(16)
        }
        .background(.white)
        .safeAreaInset(edge: .top, spacing: 0) { Cabecera(titulo: "Materias", detalle: "Secundaria") }
        .toolbar(.hidden, for: .navigationBar)
        .barraDeSecciones()
    }

    private func encabezado(_ nombre: String, _ grados: String, pronto: Bool = false, fondo: Color, letra: Color, dibujo: @escaping (Lienzo) -> Void) -> some View {
        HStack(spacing: 8) {
            VStack(alignment: .leading, spacing: 5) {
                Text(nombre).font(.titulo(28, .title)).accessibilityAddTraits(.isHeader)
                Text(grados)
                    .font(.fuerte(14, .footnote))
                    .foregroundStyle(Color.tinta)
                    .padding(.horizontal, 11)
                    .padding(.vertical, 3)
                    .background(.white, in: .rect(cornerRadius: 12))
                if pronto { Text("Próximamente").font(.texto(14, .footnote)) }
            }
            Spacer(minLength: 0)
            Ilustracion(dibujo: dibujo).frame(width: 88, height: 88)
        }
        .foregroundStyle(letra)
        .padding(.leading, 20)
        .padding(.trailing, 18)
        .padding(.vertical, 8)
        .background(fondo)
        .accessibilityElement(children: .combine)
    }

    private func renglon(_ grado: Int) -> some View {
        let dominados = tienda.progreso.dominados(grado: grado), listo = Temario.grados[grado - 1].contains { $0.tema != nil }
        return Button {
            tienda.progreso.grado = grado
            tienda.irAlCamino()
        } label: {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("\(grado).º de secundaria").font(.titulo(19, .headline))
                    if listo {
                        GeometryReader { g in
                            Capsule().fill(Color.linea)
                            Capsule().fill(Color.rosa).frame(width: g.size.width * Double(dominados) / 12)
                        }
                        .frame(maxWidth: 230)
                        .frame(height: 10)
                        .accessibilityHidden(true)
                    }
                    Text(listo ? "\(dominados) de 12 temas dominados" : "En preparación").font(.texto(14, .footnote))
                }
                Spacer(minLength: 0)
                Image(systemName: "chevron.right").font(.system(size: 17, weight: .bold)).foregroundStyle(listo ? Color.rosa : Color(hex: 0x8D849F))
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .frame(minHeight: 64)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("grado-\(grado)")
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
