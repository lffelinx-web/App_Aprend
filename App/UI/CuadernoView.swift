import SwiftUI

/// Las ideas que ya descubrió y las que conviene repasar.
struct CuadernoView: View {
    @Environment(Tienda.self) private var tienda
    @State private var preguntarBorrar = false

    private var conIdeas: [any Tema] {
        Temario.construidos.filter { tema in ideas(tema).isEmpty == false }
    }

    private func ideas(_ tema: any Tema) -> [Int] {
        tema.misiones.indices.filter { tema.misiones[$0].prediccion != nil && tienda.progreso[tema.id].hechas.contains($0) }
    }

    private var repasos: [(tema: any Tema, mision: Int)] {
        Temario.construidos.flatMap { tema in tienda.progreso[tema.id].repasar.sorted().map { (tema, $0) } }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                if conIdeas.isEmpty && repasos.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Image(systemName: "book.closed.fill").font(.system(size: 40)).foregroundStyle(Color.rosa)
                        Text("Aquí se guardan tus ideas").font(.titulo(24))
                        Text("Cada vez que descubras algo en una misión, aparecerá en este cuaderno.")
                        Button("Ir a mi camino") { tienda.pestana = .camino }.buttonStyle(BotonGrande())
                    }
                    .padding(20)
                    .background(Color.crema, in: .rect(cornerRadius: 18))
                }
                if !repasos.isEmpty {
                    Text("Para repasar").font(.titulo(22)).accessibilityAddTraits(.isHeader)
                    ForEach(repasos.indices, id: \.self) { repaso(repasos[$0].tema, repasos[$0].mision) }
                }
                ForEach(conIdeas, id: \.id) { tema in
                    Text(tema.nombre).font(.titulo(22)).padding(.top, 6).accessibilityAddTraits(.isHeader)
                    ForEach(ideas(tema), id: \.self) { i in
                        if let leccion = tema.lecciones[i] { ApunteView(apunte: leccion.apunte) } else { idea(tema.misiones[i].prediccion!, orden: i) }
                    }
                }
                if tienda.progreso != Progreso() {
                    Button("Borrar mi avance") { preguntarBorrar = true }
                        .font(.fuerte(15, .subheadline))
                        .foregroundStyle(Color.rosa)
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .padding(.top, 10)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20)
        }
        .background(.white)
        .safeAreaInset(edge: .top, spacing: 0) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Tu cuaderno").font(.titulo(32, .largeTitle)).accessibilityAddTraits(.isHeader)
                Text("Lo que ya descubriste, para repasar cuando quieras.").font(.texto(15, .subheadline))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 20)
            .padding(.vertical, 14)
            .background(Color.amarillo.ignoresSafeArea(edges: .top))
        }
        .toolbarBackground(.white, for: .tabBar)
        .toolbarBackground(.visible, for: .tabBar)
        .confirmationDialog("¿Borrar todo tu avance?", isPresented: $preguntarBorrar, titleVisibility: .visible) {
            Button("Borrar mi avance", role: .destructive) { tienda.borrarTodo() }
            Button("Cancelar", role: .cancel) {}
        } message: {
            Text("Se borran misiones, exámenes e ideas. No se puede deshacer.")
        }
    }

    private func idea(_ p: Mision.Prediccion, orden: Int) -> some View {
        let fondo: Color = [.crema, .azul, .tinta][orden % 3]
        return VStack(alignment: .leading, spacing: 6) {
            Text(p.idea).font(.titulo(21))
            Text(p.ejemplo).font(.fuerte(18))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .foregroundStyle(orden % 3 == 0 ? Color.tinta : .white)
        .padding(16)
        .background(fondo, in: .rect(cornerRadius: 18))
        .accessibilityElement(children: .combine)
    }

    private func repaso(_ tema: any Tema, _ i: Int) -> some View {
        Button {
            tienda.ruta = [.tema(tema.id), .mision(tema.id, i)]
            tienda.pestana = .camino
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(tema.misiones[i].titulo).font(.fuerte())
                    Text(tema.nombre).font(.texto(14, .footnote))
                }
                Spacer()
                Image(systemName: "chevron.right").font(.system(size: 15, weight: .bold))
            }
            .padding(16)
            .frame(minHeight: 60)
            .overlay { RoundedRectangle(cornerRadius: 18).strokeBorder(Color.rosa, lineWidth: 2) }
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
    }
}
