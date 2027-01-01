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
    @Namespace private var libros

    var body: some View {
        Group {
            if tienda.bienvenida { BienvenidaView().transition(.opacity) } else { secciones }
        }
        .animation(.easeInOut(duration: 0.35), value: tienda.bienvenida)
    }

    private var secciones: some View {
        @Bindable var tienda = tienda
        return TabView(selection: $tienda.pestana) {
            seccion(.inicio, "Inicio", "house.fill") { InicioView() }
            seccion(.materias, "Materias", "book.fill") { MateriasView() }
            seccion(.camino, "Camino", "point.topleft.down.to.point.bottomright.curvepath.fill") { CaminoView() }
            seccion(.cuaderno, "Cuaderno", "book.closed.fill") { CuadernoView() }
        }
    }

    private func seccion<Contenido: View>(_ pestana: Pestana, _ nombre: String, _ icono: String, @ViewBuilder contenido: () -> Contenido) -> some View {
        NavigationStack(path: Binding(get: { tienda.rutas[pestana] ?? [] }, set: { tienda.rutas[pestana] = $0 })) {
            contenido().navigationDestination(for: Ruta.self) { destino($0).id($0) }
        }
        .environment(\.espacioDeLibros, libros)
        .tabItem { Label(nombre, systemImage: icono) }
        .tag(pestana)
    }

    @ViewBuilder
    private func destino(_ ruta: Ruta) -> some View {
        switch ruta {
        case .tema(let id): if let tema = Temario.tema(id) { TemaView(tema: tema) }
        case .clase(let id, let i): if let tema = Temario.tema(id) { LeccionView(tema: tema, indice: i) }
        case .libre(let id): if let tema = Temario.tema(id) { LibreView(tema: tema) }
        case .examen(let id): if let tema = Temario.tema(id) { DespegueView(tema: tema, evaluacion: tema.evaluacion) }
        case .practica: PracticaView()
        case .experimentos: ExperimentosView()
        case .libro: LibroView()
        }
    }
}
