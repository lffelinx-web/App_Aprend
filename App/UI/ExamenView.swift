import SwiftUI

/// El examen que abre el siguiente tema: tres piezas, dos aciertos seguidos en cada una.
struct ExamenView: View {
    private enum Paso: Equatable { case taller, ejercicio(Pieza), superado }

    private struct Respuesta { let bien: Bool, porque: String, repaso: Int, elegida: Int? }

    let tema: any Tema
    @Environment(Tienda.self) private var tienda
    @State private var paso = Paso.taller
    @State private var reactivo: Reactivo?
    @State private var partida: Partida?
    @State private var pregunta: Pregunta?
    @State private var valores: Valores?
    @State private var respuesta: Respuesta?

    private var examen: Examen { tema.examen }
    private var avance: AvanceTema { tienda.progreso[tema.id] }

    var body: some View {
        Group {
            switch paso {
            case .taller: taller
            case .ejercicio(let pieza): ejercicio(pieza)
            case .superado: SuperadoView(tema: tema)
            }
        }
        .barra(titulo, fondo: .tinta, clara: true)
        .navigationBarBackButtonHidden(paso != .taller)
        .toolbar {
            if case .ejercicio = paso {
                ToolbarItem(placement: .topBarLeading) {
                    Button { paso = .taller } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 44, height: 44)
                            .background(Color.morado, in: .circle)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Volver a las piezas")
                }
                .sinFondoDelSistema()
            }
        }
        .sensoryFeedback(trigger: respuesta?.bien) { _, bien in bien.map { $0 ? .success : .warning } }
    }

    private var titulo: String {
        guard case .ejercicio(let pieza) = paso else { return "Examen" }
        return respuesta == nil ? "\(pieza.nombre) · ejercicio \(min(avance.aciertos[pieza.rawValue] + 1, 2)) de 2" : pieza.nombre
    }

    // MARK: Taller

    private var taller: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Escena(tema: tema, valores: tema.libre, vista: .vacia, aciertos: avance.aciertos)
                VStack(alignment: .leading, spacing: 10) {
                    Text(examen.titulo).font(.titulo(32, .largeTitle)).accessibilityAddTraits(.isHeader)
                    Text("\(examen.roto) Repara sus 3 piezas, sin reloj ni calificación.")
                    ForEach(Pieza.allCases) { tarjeta($0) }
                }
                .foregroundStyle(.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
            }
        }
        .background(Color.tinta)
        .pie(fondo: .tinta) {
            if let i = avance.siguientePieza, let pieza = Pieza(rawValue: i) {
                Button(avance.aciertos == [0, 0, 0] ? "Empezar" : "Seguir con \(pieza.nombre)") { empezar(pieza) }
                    .buttonStyle(BotonGrande(fondo: .amarillo, letra: .tinta))
            } else {
                Button("Repetir el examen") { tienda.progreso.repetirExamen(de: tema.id) }
                    .buttonStyle(BotonGrande(fondo: .amarillo, letra: .tinta))
            }
        }
    }

    private func tarjeta(_ pieza: Pieza) -> some View {
        let lista = avance.reparada(pieza.rawValue)
        return Button { empezar(pieza) } label: {
            HStack(spacing: 14) {
                Image(systemName: pieza.icono)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(lista ? Color.tinta : .amarillo)
                    .frame(width: 52, height: 52)
                    .background(lista ? .white : Color.tinta, in: .rect(cornerRadius: 14))
                VStack(alignment: .leading, spacing: 2) {
                    Text(pieza.nombre).font(.titulo(21))
                    Text(examen.acciones[pieza.rawValue]).font(.texto(15, .subheadline))
                }
                Spacer()
                Text(lista ? "Lista" : "\(avance.aciertos[pieza.rawValue]) de 2").font(.fuerte(14, .footnote))
            }
            .foregroundStyle(lista ? Color.tinta : .white)
            .padding(8)
            .background(lista ? Color.amarillo : .morado, in: .rect(cornerRadius: 18))
        }
        .buttonStyle(.plain)
        .disabled(lista)
        .accessibilityIdentifier("pieza-\(pieza.nombre)")
    }

    // MARK: Ejercicio

    private func empezar(_ pieza: Pieza) {
        respuesta = nil
        let anterior = pregunta?.clase
        let aciertos = avance.aciertos[pieza.rawValue]
        switch pieza {
        case .arma: presentar(examen.arma(aciertos))
        case .corrige: presentar(examen.corrige(aciertos, reactivo?.clase))
        case .explica: pregunta = examen.explica(anterior)
        }
        paso = .ejercicio(pieza)
    }

    private func presentar(_ nuevo: Reactivo) {
        reactivo = nuevo
        partida = Partida(nuevo.ejercicio)
    }

    private func calificar(_ pieza: Pieza, bien: Bool, porque: String, repaso: Int, elegida: Int? = nil) {
        tienda.progreso.responder(pieza: pieza.rawValue, bien: bien, repaso: repaso, de: tema.id)
        respuesta = Respuesta(bien: bien, porque: porque, repaso: repaso, elegida: elegida)
    }

    @ViewBuilder
    private func ejercicio(_ pieza: Pieza) -> some View {
        if pieza != .explica, let reactivo, let partida {
            tactil(pieza, reactivo, Binding(get: { self.partida ?? partida }, set: { self.partida = $0 }))
        } else if let respuesta {
            resultado(pieza, respuesta)
        } else if let pregunta {
            preguntar(pregunta)
        }
    }

    /// Un ejercicio como los de clase, pero solo cuenta el primer intento.
    private func tactil(_ pieza: Pieza, _ reactivo: Reactivo, _ partida: Binding<Partida>) -> some View {
        VStack(spacing: 0) {
            InstruccionView(partida: partida.wrappedValue).padding(12).background(Color.morado)
                .overlay(alignment: .topTrailing) { BotonResolver(partida: partida) }
            ContenidoEjercicio(partida: partida, bloqueado: respuesta != nil, examen: true)
            VStack(alignment: .leading, spacing: 10) {
                if let respuesta {
                    Text(!respuesta.bien ? "Esta vez no salió" : avance.reparada(pieza.rawValue) ? "¡Pieza reparada!" : "¡Correcto! Falta uno más").font(.titulo(23)).accessibilityAddTraits(.isHeader)
                    Text(respuesta.porque.pegado).accessibilityLabel(respuesta.porque).fixedSize(horizontal: false, vertical: true)
                    if !respuesta.bien { aviso }
                    acciones(pieza, respuesta)
                } else {
                    Text(partida.wrappedValue.mensaje.pegado).accessibilityLabel(partida.wrappedValue.mensaje).font(.fuerte(16)).fixedSize(horizontal: false, vertical: true)
                    if partida.wrappedValue.necesitaComprobar { BotonComprobar(partida: partida) }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
        }
        .background(Color.white.ignoresSafeArea())
        .onChange(of: partida.wrappedValue.estado) { _, estado in
            guard respuesta == nil, estado != .jugando else { return }
            calificar(pieza, bien: !partida.wrappedValue.fallo, porque: reactivo.porque, repaso: reactivo.repaso)
        }
    }

    private func preguntar(_ q: Pregunta) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 10) {
                    Text(q.dice.pegado)
                        .accessibilityLabel(q.dice)
                        .font(.titulo(22))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(16)
                        .background(.white, in: UnevenRoundedRectangle(topLeadingRadius: 20, bottomLeadingRadius: 4, bottomTrailingRadius: 20, topTrailingRadius: 20))
                    HStack(alignment: .bottom, spacing: 12) {
                        Estela().frame(width: 130, height: 130)
                        Text("Estela tiene una duda").font(.fuerte()).padding(.bottom, 18)
                    }
                }
                .padding([.horizontal, .top], 20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.amarillo)
                VStack(alignment: .leading, spacing: 12) {
                    Text("¿Qué le respondes?").font(.titulo(25, .title)).accessibilityAddTraits(.isHeader)
                    ForEach(q.opciones.indices, id: \.self) { i in
                        Button(q.opciones[i].pegado) {
                            valores = q.muestra
                            calificar(.explica, bien: i == q.correcta, porque: q.porque, repaso: q.repaso, elegida: i)
                        }
                        .buttonStyle(BotonOpcion())
                        .accessibilityLabel(q.opciones[i])
                        .marcaCorrecta(i == q.correcta)
                    }
                }
                .padding(20)
            }
        }
        .background(.white)
    }

    /// La pregunta y las respuestas siguen a la vista, para saber de qué se está hablando.
    private func resultado(_ pieza: Pieza, _ r: Respuesta) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Text(!r.bien ? "No era esa" : avance.reparada(pieza.rawValue) ? "¡Pieza reparada!" : "¡Correcto! Falta uno más")
                    .font(.titulo(30, .title)).accessibilityAddTraits(.isHeader)
                if let q = pregunta {
                    HStack(spacing: 12) {
                        Estela(sonrie: r.bien).frame(width: 48, height: 48)
                        dicho("Estela dijo", q.dice)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 11)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.amarillo, in: .rect(cornerRadius: 18))
                    if let elegida = r.elegida, !r.bien { opcion("Tú elegiste", q.opciones[elegida], bien: false) }
                    opcion(r.bien ? "Tú le respondiste" : "La respuesta era", q.opciones[q.correcta], bien: true)
                }
                Text("¿Por qué?").font(.titulo(21)).padding(.top, 6).accessibilityAddTraits(.isHeader)
                Text(r.porque.pegado).accessibilityLabel(r.porque).font(.texto(17))
                if let valores { Escena(tema: tema, valores: valores).clipShape(.rect(cornerRadius: 18)).padding(.top, 4) }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20)
        }
        .background(.white)
        .pie {
            if !r.bien { aviso.multilineTextAlignment(.center) }
            acciones(pieza, r)
        }
    }

    private func dicho(_ quien: String, _ texto: String) -> some View {
        VStack(alignment: .leading, spacing: 1) {
            Text(quien).font(.fuerte(14, .footnote))
            Text(texto.pegado).accessibilityLabel(texto).fixedSize(horizontal: false, vertical: true)
        }
    }

    private func opcion(_ quien: String, _ texto: String, bien: Bool) -> some View {
        HStack(alignment: .top, spacing: 11) {
            Image(systemName: bien ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 25, weight: .bold))
                .foregroundStyle(bien ? Color.verde : .rosa)
                .accessibilityHidden(true)
            dicho(quien, texto)
        }
        .padding(.horizontal, 13)
        .padding(.vertical, 11)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(bien ? Color(hex: 0xE6F5EC) : Color(hex: 0xFDEEF3), in: .rect(cornerRadius: 16))
        .overlay { RoundedRectangle(cornerRadius: 16).strokeBorder(bien ? Color.verde : Color(hex: 0xF3B4C8), lineWidth: 2) }
    }

    /// Al fallar, los aciertos de esa pieza vuelven a cero: hay que decirlo.
    private var aviso: some View {
        Text("Cada pieza se repara con \(Progreso.aciertosPorPieza) aciertos seguidos. Vas en 0.").font(.texto(14, .footnote)).fixedSize(horizontal: false, vertical: true)
    }

    /// Qué hacer después de cada respuesta.
    @ViewBuilder
    private func acciones(_ pieza: Pieza, _ r: Respuesta) -> some View {
        if !r.bien {
            Button("Repasar «\(tema.clases[r.repaso].titulo)»") {
                paso = .taller
                respuesta = nil
                tienda.ruta.append(.clase(tema.id, r.repaso))
            }
            .buttonStyle(BotonGrande())
            Button(pieza == .explica ? "Intentar otra pregunta" : "Intentar con otros números") { empezar(pieza) }.buttonStyle(BotonGrande(fondo: .crema, letra: .tinta))
        } else if !avance.reparada(pieza.rawValue) {
            Button("Otro ejercicio") { empezar(pieza) }.buttonStyle(BotonGrande())
        } else if let i = avance.siguientePieza, let proxima = Pieza(rawValue: i) {
            Button("Siguiente pieza: \(proxima.nombre)") { empezar(proxima) }.buttonStyle(BotonGrande())
        } else {
            Button("Ver el resultado") { paso = .superado }.buttonStyle(BotonGrande())
        }
    }
}

/// El tema quedó dominado y se levanta la barrera.
private struct SuperadoView: View {
    let tema: any Tema
    @Environment(Tienda.self) private var tienda
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento
    @State private var abierta = false

    private var siguiente: Parada? { Temario.siguiente(a: Temario.parada(tema.id)!) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Paisaje(apertura: abierta ? 1 : 0)
                    .aspectRatio(390.0 / 330, contentMode: .fit)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 14) {
                    Text(tema.examen.reparado).font(.titulo(36, .largeTitle)).accessibilityAddTraits(.isHeader)
                    Text("Dominaste \(tema.nombre): \(tema.examen.logro)").font(.texto(17))
                    if let siguiente {
                        HStack(spacing: 14) {
                            Text("\(siguiente.numero)").font(.titulo(26)).foregroundStyle(.white).frame(width: 52, height: 52).background(Color.rosa, in: .circle)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(siguiente.tema == nil ? "El siguiente está en preparación" : "Se abrió el tema \(siguiente.numero)").font(.texto(14, .footnote))
                                Text(siguiente.nombre).font(.titulo(21))
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(14)
                        .background(.white, in: .rect(cornerRadius: 18))
                    }
                }
                .padding(20)
            }
        }
        .background(Color.amarillo)
        .pie(fondo: .amarillo) {
            if let otro = siguiente?.tema {
                Button("Abrir \(otro.nombre)") { tienda.ruta = [.tema(otro.id)] }.buttonStyle(BotonGrande())
                Button("Ver el camino") { tienda.irAlCamino() }.buttonStyle(BotonGrande(fondo: .crema, letra: .tinta))
            } else {
                Button("Ver el camino") { tienda.irAlCamino() }.buttonStyle(BotonGrande())
            }
        }
        .onAppear { withAnimation(sinMovimiento ? nil : .bouncy(duration: 0.9).delay(0.4)) { abierta = true } }
    }
}

/// El camino que se abre. La barrera se levanta de forma animada.
private struct Paisaje: View, Animatable {
    var apertura: Double

    var animatableData: Double {
        get { apertura }
        set { apertura = newValue }
    }

    var body: some View {
        Canvas { gc, tam in
            var c = gc
            c.scaleBy(x: tam.width / 390, y: tam.width / 390)
            dibujar(Lienzo(gc: c))
        }
    }

    private func dibujar(_ l: Lienzo) {
        l.rect(0, 0, 390, 330, Color(hex: 0x7FD0F5))
        l.elipse(300, 76, 52, 52, Color(hex: 0xFFF3B0))
        l.forma("M0 190Q70 70 128 90L160 80Q230 130 260 190z", Color(hex: 0x8FA9E0))
        l.forma("M96 112Q112 80 128 90L160 80Q176 92 190 112Q168 104 152 118Q132 100 96 112z", .white)
        l.forma("M0 180Q130 140 230 176Q310 204 390 162V330H0z", .azul)
        l.forma("M0 262Q150 212 390 272V330H0z", Color(hex: 0x174FA8))
        l.forma("M106 330C116 280 262 270 246 222C240 202 224 190 218 176H228C240 190 274 198 280 222C294 280 206 286 204 330z", Color(hex: 0x0F3A7E))
        l.forma("M96 330C106 280 252 270 238 222C233 202 219 190 214 176H222C233 190 264 198 270 222C284 280 194 286 194 330z", .amarillo)
        l.agave(318, 250, 0.95)
        l.agave(340, 314, 1.3)
        l.agave(34, 240, 0.8)
        l.barrera(76, 246, apertura: apertura, escala: 1.7)
    }
}
