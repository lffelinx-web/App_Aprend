import SwiftUI

/// Una misión: predecir, experimentar y entender por qué. Las de práctica saltan la predicción.
struct MisionView: View {
    private enum Fase { case predice, experimenta, porque }

    let tema: any Tema
    let indice: Int
    @Environment(Tienda.self) private var tienda
    @State private var fase: Fase
    @State private var valores: Valores
    @State private var eleccion: Int?
    @State private var intentos: [Valores] = []
    @State private var comprobado = false
    @State private var mensaje: String?

    private var mision: Mision { tema.misiones[indice] }

    init(tema: any Tema, indice: Int) {
        self.tema = tema
        self.indice = indice
        let mision = tema.misiones[indice]
        _fase = State(initialValue: mision.prediccion == nil ? .experimenta : .predice)
        _valores = State(initialValue: mision.inicio)
    }

    /// En práctica y reto el resultado se esconde hasta comprobar.
    private var vista: Vista { mision.meta != nil && !comprobado ? .oculta : .completa }

    var body: some View {
        ScrollViewReader { lector in
            ScrollView {
                VStack(spacing: 0) {
                    avance
                    Escena(tema: tema, valores: valores, vista: vista, meta: mision.meta)
                    VStack(alignment: .leading, spacing: 14) {
                        switch fase {
                        case .predice: predice
                        case .experimenta: experimenta
                        case .porque: porque
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                }
                .id("arriba")
            }
            .onChange(of: fase) { withAnimation { lector.scrollTo("arriba", anchor: .top) } }
        }
        .background(.white)
        .pie(visible: fase != .predice) { pie }
        .barra("Misión \(indice + 1): \(mision.titulo)")
        .sensoryFeedback(.success, trigger: fase) { _, nueva in nueva == .porque }
        .onChange(of: valores) {
            comprobado = false
            mensaje = nil
        }
    }

    private var avance: some View {
        HStack(spacing: 4) {
            ForEach(tema.misiones.indices, id: \.self) { i in
                Capsule().fill(tienda.progreso[tema.id].hechas.contains(i) ? Color.tinta : Color(hex: 0xE0AA00)).frame(height: 9)
            }
            Image(systemName: "flag.fill").font(.system(size: 15, weight: .bold)).padding(.leading, 4)
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
        .background(Color.amarillo)
        .accessibilityElement()
        .accessibilityLabel("\(tienda.progreso[tema.id].hechas.count) de \(tema.misiones.count) misiones cumplidas")
    }

    @ViewBuilder
    private var predice: some View {
        if let p = mision.prediccion {
            Text(p.pregunta).font(.titulo(27, .title)).accessibilityAddTraits(.isHeader)
            ForEach(p.opciones.indices, id: \.self) { i in
                Button(p.opciones[i]) {
                    eleccion = i
                    fase = .experimenta
                }
                .buttonStyle(BotonOpcion(alto: 50, tam: 20))
                .marcaCorrecta(i == p.correcta)
            }
            Text("Elige lo que crees. Aquí equivocarse no resta nada: sirve para descubrir.").font(.texto(15, .subheadline))
        }
    }

    @ViewBuilder
    private var experimenta: some View {
        if let p = mision.prediccion, let eleccion {
            let lectura = tema.lectura(valores)
            HStack(alignment: .top, spacing: 10) {
                Dato(nombre: "Tu predicción", valor: p.opciones[eleccion])
                Dato(nombre: lectura.nombre, valor: lectura.valor, oscuro: true)
            }
        }
        Text(mision.tarea).font(.titulo(mision.tipo == .reto ? 20 : 23)).accessibilityAddTraits(.isHeader)
        if mision.meta != nil {
            Operacion(texto: tema.operacion(valores, oculto: vista == .oculta))
            if mensaje == nil { Text("El resultado se ve cuando compruebes.").font(.texto(15, .subheadline)) }
        }
        if let mensaje {
            Text(mensaje).font(.fuerte(16)).frame(maxWidth: .infinity, alignment: .leading).padding(14).background(Color.amarillo, in: .rect(cornerRadius: 14))
        }
    }

    @ViewBuilder
    private var porque: some View {
        if let p = mision.prediccion {
            Text(eleccion == p.correcta ? "¡Lo predijiste!" : "¡Sorpresa!").font(.titulo(32, .largeTitle)).accessibilityAddTraits(.isHeader)
            if let eleccion, eleccion != p.correcta { Text("Pensabas «\(p.opciones[eleccion])», pero es «\(p.opciones[p.correcta])».") }
        } else {
            Text("¡Bien hecho!").font(.titulo(32, .largeTitle)).accessibilityAddTraits(.isHeader)
        }
        Text(mision.porque).font(.texto(17))
        Operacion(texto: tema.operacion(valores, oculto: false))
        if let p = mision.prediccion {
            VStack(alignment: .leading, spacing: 8) {
                Label("Idea guardada en tu cuaderno", systemImage: "book.closed.fill").font(.fuerte(14, .footnote))
                Text(p.idea).font(.titulo(23))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(Color.amarillo, in: .rect(cornerRadius: 18))
        }
    }

    @ViewBuilder
    private var pie: some View {
        switch fase {
        case .predice: EmptyView()
        case .experimenta:
            Controles(tema: tema, fijos: mision.fijos, valores: $valores)
            Button("Comprobar", action: comprobar).buttonStyle(BotonGrande())
        case .porque: Button(siguiente.texto, action: siguiente.accion).buttonStyle(BotonGrande())
        }
    }

    private func comprobar() {
        intentos.append(valores)
        comprobado = true
        let llega = mision.meta.map { igual(tema.resultado(valores), $0) } ?? true
        if llega, mision.listo(valores, intentos) {
            mensaje = nil
            tienda.progreso.cumplir(indice, de: tema.id)
            fase = .porque
        } else if mision.meta == nil {
            mensaje = "Todavía falta. Mueve el control y fíjate qué cambia."
        } else {
            mensaje = llega ? mision.mitad : "Todavía no. \(mision.pista)"
        }
    }

    private var siguiente: (texto: String, accion: () -> Void) {
        if tienda.vieneDelExamen { return ("Volver al examen", { tienda.ruta.removeLast() }) }
        if let proxima = tienda.progreso.siguienteMision(tema) {
            return ("Siguiente misión", { tienda.reemplazar(por: .mision(tema.id, proxima)) })
        }
        if tienda.progreso[tema.id].aprobado { return ("Volver al tema", { tienda.ruta = [.tema(tema.id)] }) }
        return ("Ir al examen", { tienda.reemplazar(por: .examen(tema.id)) })
    }
}
