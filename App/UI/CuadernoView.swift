import SwiftUI

/// Los apuntes de cada clase y lo que conviene repasar.
struct CuadernoView: View {
    @Environment(Tienda.self) private var tienda
    @State private var preguntarBorrar = false

    private var conApuntes: [any Tema] { Temario.construidos.filter { !apuntes($0).isEmpty } }

    private func apuntes(_ tema: any Tema) -> [Int] { tema.clases.indices.filter { tienda.progreso[tema.id].hechas.contains($0) } }

    private var repasos: [(tema: any Tema, clase: Int)] {
        Temario.construidos.flatMap { tema in tienda.progreso[tema.id].repasar.sorted().map { (tema, $0) } }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                if conApuntes.isEmpty && repasos.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Image(systemName: "book.closed.fill").font(.system(size: 40)).foregroundStyle(Color.rosa)
                        Text("Aquí se guardan tus apuntes").font(.titulo(24))
                        Text("Al terminar cada clase, Gis te deja un apunte en este cuaderno.")
                        Button("Ir a mi camino") { tienda.pestana = .camino }.buttonStyle(BotonGrande())
                    }
                    .padding(20)
                    .background(Color.crema, in: .rect(cornerRadius: 18))
                }
                if !repasos.isEmpty {
                    Text("Para repasar").font(.titulo(22)).accessibilityAddTraits(.isHeader)
                    ForEach(repasos.indices, id: \.self) { repaso(repasos[$0].tema, repasos[$0].clase) }
                }
                ForEach(conApuntes, id: \.id) { tema in
                    Text(tema.nombre).font(.titulo(22)).padding(.top, 6).accessibilityAddTraits(.isHeader)
                    ForEach(apuntes(tema), id: \.self) { i in
                        DisclosureGroup {
                            ApunteView(apunte: tema.clases[i].apunte).padding(.top, 10)
                        } label: {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(tema.clases[i].titulo).font(.titulo(19))
                                Text(tema.clases[i].idea).font(.texto(15, .subheadline))
                            }
                            .multilineTextAlignment(.leading)
                            .foregroundStyle(Color.tinta)
                        }
                        .padding(14)
                        .background(Color.crema.opacity(0.6), in: .rect(cornerRadius: 18))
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
            Text("Se borran clases, exámenes y apuntes. No se puede deshacer.")
        }
    }

    private func repaso(_ tema: any Tema, _ i: Int) -> some View {
        Button {
            tienda.ruta = [.tema(tema.id), .clase(tema.id, i)]
            tienda.pestana = .camino
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(tema.clases[i].titulo).font(.fuerte())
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
