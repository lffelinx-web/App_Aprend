import SwiftUI

/// El examen que abre el siguiente tema: 10 preguntas, cada acierto enciende una luz y con todas Gis despega.
struct DespegueView: View {
    private enum Fase { case inicio, pregunta, respuesta, despegue }

    /// Lo que se ve después de contestar.
    private struct Resultado { let bien: Bool, contestado: String?, solucion: String?, repasar: Bool }

    let tema: any Tema
    let evaluacion: Evaluacion
    @Environment(Tienda.self) private var tienda
    @State private var fase = Fase.inicio
    @State private var lugar = 0
    @State private var baraja: Baraja?
    @State private var planteo: Planteo?
    @State private var partida: Partida?
    @State private var resultado: Resultado?
    /// Cambia con cada pregunta, para que la siguiente empiece arriba.
    @State private var vuelta = 0

    private var intento: Intento? { tienda.progreso[tema.id].intento }
    private var luces: Int { intento?.luces ?? 0 }
    private var aMedias: Bool { luces < Evaluacion.cuantas && intento?.actual != nil && (luces > 0 || intento?.fallos.isEmpty == false) }

    var body: some View {
        Group {
            switch fase {
            case .inicio: inicio
            case .pregunta: pregunta
            case .respuesta: respuesta
            case .despegue: DespegadoView(tema: tema, logro: evaluacion.logro)
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .toolbar(.hidden, for: .tabBar)
        .dynamicTypeSize(...DynamicTypeSize.accessibility1)
        .sensoryFeedback(trigger: fase) { _, nueva in nueva == .respuesta ? (resultado?.bien == true ? .success : .warning) : nil }
    }

    private func salir() { if !tienda.ruta.isEmpty { tienda.ruta.removeLast() } }

    // MARK: Inicio

    private var inicio: some View {
        VStack(spacing: 0) {
            Barra(luces: aMedias ? luces : 0, salir: salir).padding(.horizontal, 16).padding(.top, 8)
            ScrollView {
                VStack(alignment: .leading, spacing: 10) {
                    Plataforma().frame(height: 268).frame(maxWidth: .infinity)
                    Text(aMedias ? "Sigue tu despegue" : "Listo para despegar").font(.titulo(31, .largeTitle)).accessibilityAddTraits(.isHeader)
                    Text(aMedias ? "Examen de \(tema.nombre). Ya tienes \(luces) de \(Evaluacion.cuantas) luces."
                         : "Examen de \(tema.nombre). Son \(Evaluacion.cuantas) preguntas y cada acierto enciende una luz.")
                        .fixedSize(horizontal: false, vertical: true)
                    ForEach(Parte.allCases) { renglon($0) }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 12)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .foregroundStyle(.white)
        .background { Cielo().ignoresSafeArea() }
        .pie(fondo: .noche) {
            Text("Si fallas una, vuelve al final con otros números.").font(.texto(14, .footnote)).multilineTextAlignment(.center)
            Button(aMedias ? "Continuar" : "Empezar") {
                if !aMedias { tienda.progreso.empezarExamen(de: tema.id, cola: evaluacion.cola()) }
                siguiente()
            }
            .buttonStyle(BotonGrande(fondo: .amarillo, letra: .tinta))
        }
        .foregroundStyle(.white)
    }

    private func renglon(_ parte: Parte) -> some View {
        HStack(spacing: 13) {
            Group {
                if parte == .ayuda { Estela(sonrie: true).padding(.top, 4) } else {
                    Image(systemName: parte == .resuelve ? "plus.forwardslash.minus" : "globe.americas.fill").font(.system(size: 20, weight: .bold)).foregroundStyle(Color.amarillo)
                }
            }
            .frame(width: 42, height: 42)
            .background(Color(hex: 0x0B1F4B), in: .rect(cornerRadius: 12))
            .clipShape(.rect(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 1) {
                Text(parte.nombre).font(.titulo(18, .headline))
                Text(parte.detalle).font(.texto(14, .footnote))
            }
            Spacer(minLength: 4)
            Text("\(Evaluacion.orden.filter { $0 == parte }.count)").font(.titulo(22)).foregroundStyle(Color.amarillo)
        }
        .padding(.horizontal, 13)
        .padding(.vertical, 9)
        .background(.white.opacity(0.1), in: .rect(cornerRadius: 16))
        .accessibilityElement(children: .combine)
    }

    // MARK: Pregunta

    private func siguiente() {
        guard let actual = intento?.actual else {
            fase = .despegue
            return
        }
        var mazo = baraja ?? Baraja(evaluacion, salieron: intento?.salieron ?? [])
        planteo = mazo.sacar(actual)
        if Pruebas.conDibujo { for _ in 0..<200 where planteo?.muestra == nil { planteo = mazo.sacar(actual) } }
        baraja = mazo
        lugar = actual
        partida = planteo.map { Partida($0.ejercicio) }
        vuelta += 1
        fase = .pregunta
    }

    private var encabezado: some View {
        let parte = evaluacion.lugares[lugar].parte.nombre, faltan = Evaluacion.cuantas - luces
        let contestadas = luces + (intento?.fallos.values.reduce(0, +) ?? 0) + (fase == .respuesta ? 0 : 1)
        return VStack(alignment: .leading, spacing: 9) {
            Barra(luces: luces, salir: salir)
            Text(contestadas > Evaluacion.cuantas ? "\(faltan == 0 ? "Listo" : faltan == 1 ? "Falta 1 luz" : "Faltan \(faltan) luces") · \(parte)" : "Pregunta \(contestadas) de \(Evaluacion.cuantas) · \(parte)")
                .font(.fuerte(15, .subheadline))
                .foregroundStyle(.white)
                .padding(.leading, 4)
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .padding(.bottom, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.tinta.ignoresSafeArea(edges: .top))
    }

    @ViewBuilder
    private var pregunta: some View {
        if let planteo, let partida {
            let atada = Binding(get: { self.partida ?? partida }, set: { self.partida = $0 })
            VStack(spacing: 0) {
                encabezado.overlay(alignment: .bottomTrailing) { BotonResolver(partida: atada) }
                enunciado(planteo, partida)
                ContenidoEjercicio(partida: atada, examen: true).deslizaSiNoCabe()
                VStack(spacing: 10) {
                    if !partida.mensaje.isEmpty { Text(partida.mensaje).font(.fuerte(16)).fixedSize(horizontal: false, vertical: true) }
                    if partida.necesitaComprobar { BotonComprobar(partida: atada) }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
            }
            .foregroundStyle(Color.tinta)
            .background(Color.white.ignoresSafeArea())
            .id(vuelta)
            .onChange(of: partida.estado) { _, estado in
                guard fase == .pregunta, estado == .casi || estado == .listo, let final = self.partida else { return }
                calificar(final, planteo)
            }
        }
    }

    @ViewBuilder
    private func enunciado(_ p: Planteo, _ partida: Partida) -> some View {
        if !p.situacion.isEmpty {
            VStack(alignment: .leading, spacing: 6) {
                Escrito(texto: p.situacion, tam: 21, letra: .titulo(21))
                Text(partida.instruccion.pegado).foregroundStyle(Color.rosa).accessibilityLabel(partida.instruccion).accessibilityAddTraits(.isHeader)
            }
            .font(.titulo(21))
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(Color.crema, in: .rect(cornerRadius: 18))
            .padding(.horizontal, 16)
            .padding(.top, 16)
        } else if case .razon = partida.tipo {
            EmptyView()
        } else {
            Escrito(texto: partida.instruccion, tam: 25, letra: .titulo(25, .title))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .accessibilityAddTraits(.isHeader)
        }
    }

    private func calificar(_ p: Partida, _ planteo: Planteo) {
        let bien = !p.fallo
        tienda.progreso.contestar(bien: bien, clase: planteo.clase, tipo: planteo.tipo, de: tema.id)
        resultado = Resultado(bien: bien, contestado: bien ? nil : p.contestado, solucion: p.solucion, repasar: !bien && intento?.convieneRepasar(lugar) == true)
        fase = .respuesta
    }

    // MARK: Respuesta

    @ViewBuilder
    private var respuesta: some View {
        if let r = resultado, let p = planteo {
            VStack(spacing: 0) {
                encabezado
                ScrollView {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(r.bien ? "¡Luz encendida!" : "No era esa").font(.titulo(30, .title)).accessibilityAddTraits(.isHeader)
                        recordatorio(p)
                        if let contestado = r.contestado { TarjetaRespuesta(quien: "Tú contestaste", texto: contestado, bien: false) }
                        if let solucion = r.solucion { TarjetaRespuesta(quien: r.bien ? "Tú contestaste" : "La respuesta era", texto: solucion, bien: true) }
                        Text("¿Por qué?").font(.titulo(21)).padding(.top, 6).accessibilityAddTraits(.isHeader)
                        Escrito(texto: p.porque, tam: 19, letra: .texto(17))
                        if let l = p.explica { PizarronView(trazos: l.trazos, descripcion: l.ve, ancho: Lamina.ancho, alto: Lamina.alto, animado: false).padding(.top, 4) }
                        if let m = p.muestra { Escena(tema: tema, valores: m).accessibilityIdentifier("dibujo-del-porque").clipShape(.rect(cornerRadius: 18)).padding(.top, 4) }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                }
            }
            .foregroundStyle(Color.tinta)
            .background(Color.white.ignoresSafeArea())
            .pie {
                if !r.bien {
                    Text(r.repasar ? "Esta idea ya costó dos veces. Repásala y sigue: tus luces te esperan." : "Esta pregunta vuelve al final, con otros números.")
                        .font(.texto(14, .footnote))
                        .foregroundStyle(Color.tinta)
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                    if r.repasar {
                        repasar(p).buttonStyle(BotonGrande())
                        seguir.buttonStyle(BotonGrande(fondo: .crema, letra: .tinta))
                    } else {
                        seguir.buttonStyle(BotonGrande())
                        repasar(p).buttonStyle(BotonGrande(fondo: .crema, letra: .tinta))
                    }
                } else {
                    seguir.buttonStyle(BotonGrande())
                }
            }
        }
    }

    private var seguir: some View { Button(intento?.actual == nil ? "¡Despegar!" : "Siguiente pregunta") { siguiente() } }

    private func repasar(_ p: Planteo) -> some View {
        Button("Repasar «\(tema.clases[p.clase].titulo)»") {
            fase = .inicio
            tienda.ruta.append(.clase(tema.id, p.clase))
        }
    }

    /// La pregunta sigue a la vista, para saber de qué se está hablando.
    @ViewBuilder
    private func recordatorio(_ p: Planteo) -> some View {
        switch p.ejercicio.tipo {
        case let .corregir(c): tarjetaDeEstela(c.dice)
        case let .razon(r): tarjetaDeEstela(r.dice)
        case let .escribir(cuentas) where p.situacion.isEmpty: tarjeta { Escrito(texto: cuentas[0].sinResolver, tam: 24, letra: .titulo(24)) }
        default:
            tarjeta {
                if !p.situacion.isEmpty { Escrito(texto: p.situacion, tam: 19, letra: .texto(17)) }
                Escrito(texto: p.ejercicio.instruccion, tam: 19, letra: .fuerte())
                if case let .mira(l, _) = p.ejercicio.tipo { PizarronView(trazos: l.trazos, descripcion: l.ve, ancho: Lamina.ancho, alto: Lamina.alto, animado: false).frame(maxWidth: 260).frame(maxWidth: .infinity).padding(.top, 4) }
            }
        }
    }

    private func tarjeta<C: View>(@ViewBuilder _ contenido: () -> C) -> some View {
        VStack(alignment: .leading, spacing: 4, content: contenido)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 15)
            .padding(.vertical, 12)
            .background(Color.crema, in: .rect(cornerRadius: 18))
    }

    private func tarjetaDeEstela(_ dice: String) -> some View {
        HStack(spacing: 12) {
            Estela(sonrie: true).frame(width: 48, height: 48)
            VStack(alignment: .leading, spacing: 1) {
                Text("Estela dijo").font(.fuerte(14, .footnote))
                Escrito(texto: dice, tam: 19, letra: .texto(17))
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 11)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.amarillo, in: .rect(cornerRadius: 18))
    }
}

/// Un texto del examen. Si trae fracciones, van con su raya.
private struct Escrito: View {
    let texto: String
    let tam: CGFloat
    let letra: Font

    var body: some View {
        if texto.llevaFraccion {
            FraseView(texto: texto, tam: tam, letra: letra)
        } else {
            Text(texto.pegado).font(letra).accessibilityLabel(texto).fixedSize(horizontal: false, vertical: true)
        }
    }
}

/// Una respuesta con su palomita o su tache.
struct TarjetaRespuesta: View {
    let quien: String
    let texto: String
    let bien: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 11) {
            Image(systemName: bien ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 25, weight: .bold))
                .foregroundStyle(bien ? Color.verde : .rosa)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 1) {
                Text(quien).font(.fuerte(14, .footnote))
                Escrito(texto: texto, tam: 19, letra: .texto(17))
            }
        }
        .padding(.horizontal, 13)
        .padding(.vertical, 11)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(bien ? Color(hex: 0xE6F5EC) : Color(hex: 0xFDEEF3), in: .rect(cornerRadius: 16))
        .overlay { RoundedRectangle(cornerRadius: 16).strokeBorder(bien ? Color.verde : Color(hex: 0xF3B4C8), lineWidth: 2) }
        .accessibilityElement(children: .combine)
    }
}

/// El botón para salir y las luces encendidas.
private struct Barra: View {
    let luces: Int
    let salir: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            BotonBarra(icono: "xmark", nombre: "Salir del examen", fondo: .white.opacity(0.14), letra: .white, accion: salir)
            Luces(encendidas: luces)
        }
    }
}

struct Luces: View {
    let encendidas: Int

    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<Evaluacion.cuantas, id: \.self) { i in
                let lista = i < encendidas
                Circle()
                    .fill(lista ? Color.amarillo : .white.opacity(0.15))
                    .overlay { Circle().strokeBorder(lista ? Color(hex: 0xFFE79A) : .white.opacity(0.35), lineWidth: 2) }
                    .shadow(color: lista ? Color.amarillo.opacity(0.7) : .clear, radius: 5)
                    .frame(width: 21, height: 21)
                if i < Evaluacion.cuantas - 1 { Spacer(minLength: 2) }
            }
        }
        .animation(.easeOut(duration: 0.4), value: encendidas)
        .accessibilityElement()
        .accessibilityLabel("\(encendidas) de \(Evaluacion.cuantas) luces encendidas")
    }
}

/// El cielo del camino, con sus estrellas siempre en el mismo sitio.
struct Cielo: View {
    /// Franja sin estrellas, de 0 a 1: entre las letras parecen puntos.
    var despejado: ClosedRange<Double>?

    var body: some View {
        Canvas { gc, tam in
            let l = Lienzo(gc: gc)
            l.rect(0, 0, tam.width, tam.height, .noche)
            var azar: UInt32 = 11
            func siguiente(_ tope: Double) -> Double {
                azar = azar &* 1_664_525 &+ 1_013_904_223
                return Double(azar >> 8) / Double(1 << 24) * tope
            }
            for _ in 0..<70 {
                let x = siguiente(tam.width), y = siguiente(tam.height), r = 1 + siguiente(0.7)
                let brillo = 0.3 + siguiente(0.4)
                if despejado?.contains(y / tam.height) == true { continue }
                l.elipse(x, y, r, r, .white.opacity(brillo))
            }
        }
        .accessibilityHidden(true)
    }
}

/// Gis en su roca, listo para salir.
private struct Plataforma: View {
    var body: some View {
        ZStack {
            Canvas { gc, tam in
                Roca.dibujar(Lienzo(gc: gc), 4, x: tam.width / 2, y: tam.height - 76, ancho: 280, alto: 84, grueso: 24, marco: 0.93, espejo: false, .rosa)
            }
            GisView(figura: .traje).frame(width: 164).offset(y: -33)
        }
        .accessibilityHidden(true)
    }
}

/// Todas las luces encendidas: Gis despega hacia la siguiente roca.
private struct DespegadoView: View {
    let tema: any Tema
    let logro: String
    @Environment(Tienda.self) private var tienda
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento
    @State private var vuelo = 0.0

    private var parada: Parada { Temario.parada(tema.id)! }
    private var siguiente: Parada? { Temario.siguiente(a: parada) }
    /// Con este tema quedaron dominados los 12 del grado.
    private var terminoElGrado: Bool { tienda.progreso.dominados(grado: parada.grado) == 12 }
    private var intento: Intento? { tienda.progreso[tema.id].intento }
    private var repaso: Int? { tienda.progreso[tema.id].repasar.min() }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Vuelo(avance: vuelo, destino: siguiente?.nombre ?? "¡Meta!").aspectRatio(353.0 / 322, contentMode: .fit)
                Text(terminoElGrado ? "¡Terminaste \(parada.grado).º!" : "¡Despegue!").font(.titulo(34, .largeTitle)).accessibilityAddTraits(.isHeader)
                Text("Ya dominas \(tema.nombre): \(logro)").fixedSize(horizontal: false, vertical: true)
                Luces(encendidas: Evaluacion.cuantas).padding(.vertical, 4)
                if let intento {
                    Text("\(intento.aLaPrimera) de \(intento.total) a la primera").font(.fuerte())
                }
                if let repaso {
                    Button { tienda.ruta = [.tema(tema.id), .clase(tema.id, repaso)] } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 1) {
                                Text("Para repasar").font(.fuerte(14, .footnote))
                                Text(tema.clases[repaso].titulo).font(.titulo(18, .headline)).multilineTextAlignment(.leading)
                            }
                            Spacer(minLength: 4)
                            Image(systemName: "chevron.right").font(.system(size: 17, weight: .bold))
                        }
                        .foregroundStyle(Color.tinta)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 11)
                        .background(Color.lila, in: .rect(cornerRadius: 16))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 16)
        }
        .scrollBounceBehavior(.basedOnSize)
        .foregroundStyle(.white)
        .background { Cielo().ignoresSafeArea() }
        .pie(fondo: .noche) {
            if let otro = siguiente?.tema {
                Button("Ir a \(otro.nombre)") { tienda.ruta = [.tema(otro.id)] }.buttonStyle(BotonGrande())
            }
            Button("Ver el camino") { tienda.irAlCamino() }.buttonStyle(BotonGrande(fondo: .azul))
        }
        .onAppear { withAnimation(sinMovimiento || Pruebas.activas ? nil : .easeInOut(duration: 2.2).delay(0.3)) { vuelo = 1 } }
    }
}

/// `avance` va de 0, en la roca de salida, a 1, llegando a la que sigue.
private struct Vuelo: View, Animatable {
    var avance: Double
    let destino: String?

    var animatableData: Double {
        get { avance }
        set { avance = newValue }
    }

    /// La curva por la que sube, en un espacio de 353 × 322.
    private static func punto(_ t: Double) -> CGPoint {
        let a = (x: 96.0, y: 208.0), c = (x: 104.0, y: 118.0), b = (x: 172.0, y: 138.0), s = 1 - t
        return CGPoint(x: s * s * a.x + 2 * s * t * c.x + t * t * b.x, y: s * s * a.y + 2 * s * t * c.y + t * t * b.y)
    }

    var body: some View {
        GeometryReader { g in
            let k = g.size.width / 353, p = Self.punto(avance)
            Canvas { gc, _ in
                var c = gc
                c.scaleBy(x: k, y: k)
                let l = Lienzo(gc: c)
                Roca.dibujar(l, 0, x: 96, y: 266, ancho: 165, alto: 62, grueso: 14, marco: 0.95, espejo: false, .arena)
                Roca.dibujar(l, 1, x: 257, y: 52, ancho: 168, alto: 72, grueso: 15, marco: 0.92, espejo: false, .rosa)
                if avance > 0.05 {
                    let estela = stride(from: 0, through: avance, by: 0.05).map(Self.punto)
                    c.stroke(Path { $0.addLines(estela) }, with: .color(.amarillo), style: StrokeStyle(lineWidth: 4, lineCap: .round, dash: [8, 9]))
                }
            }
            if let destino {
                Text(destino)
                    .font(.custom("Fredoka-SemiBold", fixedSize: 16 * k))
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.7)
                    .foregroundStyle(Color.tinta)
                    .frame(width: 122 * k)
                    .position(x: 257 * k, y: 50 * k)
            }
            GisView(figura: .traje, enVuelo: true).frame(width: 100 * k).rotationEffect(.degrees(avance * 16)).position(x: p.x * k, y: p.y * k)
        }
        .accessibilityHidden(true)
    }
}
