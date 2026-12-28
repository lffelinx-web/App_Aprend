import SwiftUI

@main
struct AprendApp: App {
    @State private var tienda = Tienda()

    var body: some Scene {
        WindowGroup {
            Raiz()
                .environment(tienda)
                .font(.texto())
                .foregroundStyle(Color.tinta)
                .tint(.rosa)
        }
    }
}

struct Raiz: View {
    @Environment(Tienda.self) private var tienda

    var body: some View {
        @Bindable var tienda = tienda
        TabView(selection: $tienda.pestana) {
            NavigationStack(path: $tienda.ruta) {
                CaminoView()
                    .navigationDestination(for: Ruta.self) { destino($0).id($0) }
            }
            .tabItem { Label("Camino", systemImage: "point.topleft.down.to.point.bottomright.curvepath.fill") }
            .tag(Pestana.camino)

            CuadernoView()
                .tabItem { Label("Cuaderno", systemImage: "book.closed.fill") }
                .tag(Pestana.cuaderno)
        }
    }

    @ViewBuilder
    private func destino(_ ruta: Ruta) -> some View {
        switch ruta {
        case .tema(let id): if let tema = Temario.tema(id) { TemaView(tema: tema) }
        case .mision(let id, let i):
            if let tema = Temario.tema(id) {
                if let leccion = tema.lecciones[i] { LeccionView(tema: tema, indice: i, leccion: leccion) } else { MisionView(tema: tema, indice: i) }
            }
        case .libre(let id): if let tema = Temario.tema(id) { LibreView(tema: tema) }
        case .examen(let id): if let tema = Temario.tema(id) { ExamenView(tema: tema) }
        }
    }
}
