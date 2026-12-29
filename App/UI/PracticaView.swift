import SwiftUI

/// Ejercicios mezclados de las clases que ya se tomaron. No hay calificación ni cambia el avance.
struct PracticaView: View {
    @Environment(Tienda.self) private var tienda
    @State private var retos: [Reto] = []
    @State private var actual = 0
    /// Cambia en cada vuelta, para que los ejercicios empiecen limpios.
    @State private var vuelta = 0

    var body: some View {
        Group {
            if retos.indices.contains(actual) {
                let reto = retos[actual]
                EjercicioView(leccion: reto.leccion, indice: reto.ejercicio, titulo: "Práctica \(actual + 1) de \(retos.count)", detalle: reto.tema.nombre, salir: salir,
                              verClase: { tienda.ruta.append(.clase(reto.tema.id, reto.clase)) }) { actual += 1 }
                    .id([vuelta, actual])
            } else {
                cierre
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .toolbar(.hidden, for: .tabBar)
        .dynamicTypeSize(...DynamicTypeSize.accessibility1)
        .onAppear { if retos.isEmpty { retos = Practica.retos(tienda.progreso) } }
    }

    private func salir() { if !tienda.ruta.isEmpty { tienda.ruta.removeLast() } }

    /// Lo mismo sirve para el final y para cuando todavía no hay clases terminadas.
    private var cierre: some View {
        VStack(spacing: 20) {
            Spacer(minLength: 0)
            GisView(cara: .risa, pose: retos.isEmpty ? .saluda : .arriba).frame(maxWidth: 230)
            Text(retos.isEmpty ? "Primero, una clase" : "¡Buena práctica!").font(.titulo(32, .largeTitle)).accessibilityAddTraits(.isHeader)
            Text(retos.isEmpty ? "Cuando termines tu primera clase, aquí vas a encontrar ejercicios para practicar." : "Resolviste \(retos.count) ejercicios de lo que ya sabes.")
                .font(.texto(17))
            Spacer(minLength: 0)
        }
        .multilineTextAlignment(.center)
        .padding(.horizontal, 28)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.amarillo.ignoresSafeArea())
        .pie(fondo: .amarillo) {
            if !retos.isEmpty {
                Button("Otros \(Practica.cuantos) ejercicios") {
                    retos = Practica.retos(tienda.progreso)
                    (actual, vuelta) = (0, vuelta + 1)
                }
                .buttonStyle(BotonGrande())
            }
            Button("Volver", action: salir).buttonStyle(BotonGrande(fondo: .crema, letra: .tinta))
        }
    }
}

/// Los experimentos de los temas que ya se abrieron, para jugar sin ninguna meta.
struct ExperimentosView: View {
    @Environment(Tienda.self) private var tienda

    private var abiertos: [any Tema] {
        Temario.construidos.filter { tema in
            let estado = tienda.progreso.estado(Temario.parada(tema.id)!)
            return estado == .abierto || estado == .dominado
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("Aquí no hay metas ni calificación. Elige uno y muévele a todo.").font(.texto(17))
                ForEach(abiertos, id: \.id) { tema in
                    Button { tienda.ruta.append(.libre(tema.id)) } label: {
                        HStack(spacing: 14) {
                            Escena(tema: tema, valores: tema.libre, vista: .vacia).frame(width: 120).clipShape(.rect(cornerRadius: 12)).accessibilityHidden(true)
                            Text(tema.nombre).font(.titulo(19, .headline)).multilineTextAlignment(.leading)
                            Spacer(minLength: 0)
                            Image(systemName: "chevron.right").font(.system(size: 17, weight: .bold)).foregroundStyle(Color.rosa)
                        }
                        .padding(10)
                        .padding(.trailing, 6)
                        .overlay { RoundedRectangle(cornerRadius: 18).strokeBorder(Color.linea, lineWidth: 1.5) }
                        .contentShape(.rect)
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("experimento-\(tema.id)")
                }
                if abiertos.count < Temario.construidos.count {
                    Text("Con cada tema que abras aparece uno nuevo.").font(.texto(15, .subheadline)).padding(.top, 4)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20)
        }
        .background(.white)
        .barra("Experimentar")
    }
}
