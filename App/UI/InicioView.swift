import SwiftUI

/// Lo primero que se ve: seguir donde se quedó, practicar, experimentar y repasar.
struct InicioView: View {
    @Environment(Tienda.self) private var tienda
    @State private var ajustes = false

    private var progreso: Progreso { tienda.progreso }
    private var grado: Int { progreso.grado }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                cabecera.zIndex(1)
                continuar
                VStack(alignment: .leading, spacing: 26) {
                    estudiar
                    avance
                    if let repaso = progreso.repasos.first { recomendado(repaso.tema, repaso.clase) }
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white)
            }
        }
        .background {
            // Amarillo arriba, para la barra de estado y al jalar hacia abajo.
            VStack(spacing: 0) {
                Color.amarillo
                Color.white
            }
            .ignoresSafeArea()
        }
        .toolbar(.hidden, for: .navigationBar)
        .barraDeSecciones()
        .sheet(isPresented: $ajustes) { AjustesView() }
    }

    // MARK: Saludo

    private var cabecera: some View {
        HStack(alignment: .top, spacing: 0) {
            VStack(alignment: .leading, spacing: 0) {
                LogoAxonauta.enAmarillo.frame(height: 21)
                Text("¡Hola!").font(.titulo(38, .largeTitle)).accessibilityAddTraits(.isHeader)
            }
            .padding(.top, 8)
            .padding(.bottom, 14)
            Spacer(minLength: 8)
            Button { ajustes = true } label: {
                Image(systemName: "gearshape.fill").font(.system(size: 24, weight: .bold)).frame(width: 44, height: 44).contentShape(.rect)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Ajustes")
            .padding(.top, 8)
        }
        .padding(.leading, 20)
        .padding(.trailing, 12)
        .background(alignment: .bottomTrailing) {
            // Gis se asoma detrás del bloque azul: los dedos lo tapan un poco.
            GisView(figura: .asomado)
                .frame(width: 134)
                .offset(y: 134 * (180 - GisView.orilla) / 240)
                .padding(.trailing, 66)
        }
        .background(Color.amarillo)
    }

    // MARK: Continuar

    @ViewBuilder
    private var continuar: some View {
        VStack(alignment: .leading, spacing: 0) {
            if let parada = progreso.actual(grado: grado), let tema = parada.tema {
                let hechas = progreso[tema.id].hechas, clase = progreso.siguienteClase(tema), total = tema.clases.count
                Text("\(progreso.clasesHechas(grado: grado) == 0 ? "Empieza aquí" : "Continúa aprendiendo") · \(grado).º").font(.texto(15, .subheadline))
                Text(tema.nombre).font(.titulo(28, .title)).accessibilityAddTraits(.isHeader)
                HStack(spacing: 4) {
                    Tramos(colores: (0..<total).map { hechas.contains($0) ? .amarillo : .white.opacity(0.3) }, alto: 10)
                    Image(systemName: "flag.fill")
                        .font(.system(size: 12, weight: .bold))
                        .frame(width: 34, height: 26)
                        .overlay { RoundedRectangle(cornerRadius: 9).strokeBorder(.white, lineWidth: 2) }
                        .padding(.leading, 3)
                }
                .accessibilityHidden(true)
                .padding(.vertical, 8)
                Text(clase == nil ? "\(total) de \(total) clases · Falta el examen" : "\(hechas.count) de \(total) clases").font(.texto(15, .subheadline))
                Button(progreso.clasesHechas(grado: grado) == 0 ? "Empezar" : "Continuar") { tienda.continuar(tema) }
                    .buttonStyle(BotonGrande())
                    .padding(.top, 12)
            } else {
                Text("Matemáticas · \(grado).º").font(.texto(15, .subheadline))
                Text(progreso.dominados(grado: grado) == 12 ? "¡Terminaste \(grado).º!" : "Más temas en preparación").font(.titulo(28, .title)).accessibilityAddTraits(.isHeader)
                Button("Ver mi camino") { tienda.irAlCamino() }.buttonStyle(BotonGrande()).padding(.top, 12)
            }
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 20)
        .background(Color.azul)
    }

    // MARK: Estudiar

    private var estudiar: some View {
        VStack(alignment: .leading, spacing: 10) {
            subtitulo("Estudiar ahora")
            // Con letra muy grande, los dos botones se acomodan uno debajo del otro.
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 10) { botones }
                VStack(spacing: 10) { botones }
            }
        }
    }

    @ViewBuilder
    private var botones: some View {
        acceso("Practicar", .amarillo, .practica) { Ilustracion.lapiz($0) }
        acceso("Experimentar", Color(hex: 0xBFE3FA), .experimentos) { Ilustracion.matraz($0) }
    }

    private func acceso(_ nombre: String, _ fondo: Color, _ ruta: Ruta, dibujo: @escaping (Lienzo) -> Void) -> some View {
        Button { tienda.ruta.append(ruta) } label: {
            HStack(spacing: 9) {
                Ilustracion(dibujo: dibujo).frame(width: 42, height: 42).background(fondo, in: .rect(cornerRadius: 11))
                Text(nombre).font(.titulo(16, .callout)).lineLimit(1).fixedSize()
            }
            .padding(9)
            .frame(maxWidth: .infinity, alignment: .leading)
            .overlay { RoundedRectangle(cornerRadius: 16).strokeBorder(Color.linea, lineWidth: 1.5) }
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
    }

    // MARK: Avance

    private var avance: some View {
        let dominados = progreso.dominados(grado: grado), clases = progreso.clasesHechas(grado: grado)
        return VStack(alignment: .leading, spacing: 10) {
            subtitulo("Tu progreso")
            Tramos(colores: Temario.grados[grado - 1].map { parada in
                switch progreso.estado(parada) {
                case .dominado: .azul
                case .abierto: .amarillo
                case .cerrado, .enPreparacion: .linea
                }
            }, alto: 14)
            .accessibilityHidden(true)
            (Text("\(dominados) de 12 temas dominados").font(.fuerte(15, .subheadline)) + Text(" · \(clases) \(clases == 1 ? "clase" : "clases")").font(.texto(15, .subheadline)))
        }
    }

    private func recomendado(_ tema: any Tema, _ clase: Int) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            subtitulo("Repaso recomendado")
            Button { tienda.ruta = [.tema(tema.id), .clase(tema.id, clase)] } label: {
                HStack(spacing: 14) {
                    Image(systemName: tema.icono)
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(width: 50, height: 50)
                        .background(Color.violeta, in: .circle)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(tema.clases[clase].titulo).font(.titulo(18, .headline))
                        Text(tema.nombre).font(.texto(14, .footnote))
                    }
                    .multilineTextAlignment(.leading)
                    Spacer(minLength: 4)
                    Image(systemName: "chevron.right").font(.system(size: 17, weight: .bold))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color.lila, in: .rect(cornerRadius: 18))
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("repaso")
        }
    }

    private func subtitulo(_ t: String) -> some View { Text(t).font(.titulo(21)).accessibilityAddTraits(.isHeader) }
}

/// Una barra partida en tramos iguales, uno por clase o por tema.
struct Tramos: View {
    let colores: [Color]
    let alto: CGFloat

    var body: some View {
        HStack(spacing: 4) {
            ForEach(colores.indices, id: \.self) { RoundedRectangle(cornerRadius: min(5, alto / 2)).fill(colores[$0]).frame(height: alto) }
        }
    }
}

/// Lo que se puede cambiar de la app.
private struct AjustesView: View {
    @Environment(Tienda.self) private var tienda
    @Environment(\.dismiss) private var cerrar
    @State private var preguntarBorrar = false

    private var version: String { Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "" }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("Ajustes").font(.titulo(28, .title)).accessibilityAddTraits(.isHeader)
                    Spacer()
                    BotonBarra(icono: "xmark", nombre: "Cerrar") { cerrar() }
                }
                Text("Tu avance se guarda solo en este teléfono.")
                if tienda.progreso != Progreso() {
                    Button("Borrar mi avance") { preguntarBorrar = true }.buttonStyle(BotonGrande(fondo: .crema, letra: .rosa))
                }
                Button("Ver la bienvenida") {
                    cerrar()
                    tienda.bienvenida = true
                }
                .buttonStyle(BotonGrande(fondo: .crema, letra: .tinta))
                Text("Axonauta \(version)").font(.texto(14, .footnote))
            }
            .padding(20)
        }
        .foregroundStyle(Color.tinta)
        .font(.texto())
        .background(.white)
        .presentationDetents([.medium, .large])
        .confirmationDialog("¿Borrar todo tu avance?", isPresented: $preguntarBorrar, titleVisibility: .visible) {
            Button("Borrar mi avance", role: .destructive) {
                tienda.borrarTodo()
                cerrar()
            }
            Button("Cancelar", role: .cancel) {}
        } message: {
            Text("Se borran clases, exámenes y apuntes. No se puede deshacer.")
        }
    }
}
