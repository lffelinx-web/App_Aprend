import SwiftUI

/// Un ejercicio de la clase. La instrucción va arriba, se toca el dibujo y Gis acompaña abajo.
struct EjercicioView: View {
    let leccion: Leccion
    let indice: Int
    let titulo: String
    /// En la práctica, el tema del que salió.
    let detalle: String?
    let salir: () -> Void
    let verClase: () -> Void
    let seguir: () -> Void
    @State private var partida: Partida
    /// La instrucción se ve primero; lo demás aparece un instante después.
    @State private var leida = false
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    init(leccion: Leccion, indice: Int, titulo: String? = nil, detalle: String? = nil, salir: @escaping () -> Void, verClase: @escaping () -> Void, seguir: @escaping () -> Void) {
        self.leccion = leccion
        self.indice = indice
        self.titulo = titulo ?? "Ejercicio \(indice + 1) de \(leccion.ejercicios.count)"
        self.detalle = detalle
        self.salir = salir
        self.verClase = verClase
        self.seguir = seguir
        _partida = State(initialValue: Partida(leccion.ejercicios[indice]))
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                BotonBarra(icono: "xmark", nombre: detalle == nil ? "Salir de la clase" : "Salir de la práctica", accion: salir)
                VStack(alignment: .leading, spacing: 0) {
                    Text(titulo).font(.fuerte(16))
                    if let detalle { Text(detalle).font(.texto(13, .caption)).lineLimit(1).minimumScaleFactor(0.8) }
                }
                Spacer()
                BotonResolver(partida: $partida)
                Button(action: verClase) { Label("Ver la clase", systemImage: "play.rectangle.fill").font(.fuerte(15, .subheadline)).frame(minHeight: 44) }
                    .foregroundStyle(Color.tinta)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 6)
            .background(Color.amarillo.ignoresSafeArea(edges: .top))
            InstruccionView(partida: partida)
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .background(Color(hex: 0x7FD0F5))
            Group {
                ContenidoEjercicio(partida: $partida, apunte: leccion.apunte).deslizaSiNoCabe()
                pie
            }
            .opacity(leida ? 1 : 0)
        }
        .background(Color.white.ignoresSafeArea())
        .onAppear {
            if sinMovimiento || Pruebas.activas { leida = true } else { withAnimation(.easeOut(duration: 0.4).delay(0.5)) { leida = true } }
        }
        .sensoryFeedback(trigger: partida.estado) { _, nuevo in nuevo == .listo ? .success : nuevo == .casi ? .warning : nil }
        .sensoryFeedback(.success, trigger: partida.hechos)
    }

    private var pie: some View {
        let listo = partida.estado == .listo
        return VStack(spacing: 10) {
            HStack(spacing: 10) {
                GisView(cara: listo ? .risa : .anima, pose: listo ? .arriba : .baja).frame(width: Pantalla.chica ? 58 : 84)
                Text(partida.mensaje.pegado)
                    .accessibilityLabel(partida.mensaje)
                    .font(.fuerte(17))
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(minHeight: Pantalla.chica ? 58 : 84)
            if partida.necesitaComprobar, !listo {
                BotonComprobar(partida: $partida)
            } else if !partida.buscandoError {
                Button("Seguir", action: seguir)
                    .buttonStyle(BotonGrande())
                    .disabled(!listo)
                    .opacity(listo ? 1 : 0.35)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }
}

struct BotonComprobar: View {
    @Binding var partida: Partida

    var body: some View {
        Button("Comprobar") { partida.comprobar() }
            .buttonStyle(BotonGrande())
            .disabled(!partida.puedeComprobar)
            .opacity(partida.puedeComprobar ? 1 : 0.35)
    }
}

/// Resuelve el ejercicio en las pruebas de interfaz. No existe en la versión que se publica.
struct BotonResolver: View {
    @Binding var partida: Partida

    var body: some View {
        #if DEBUG
        if Pruebas.activas {
            // Las cuentas van de una en una, para revisar también las pantallas de en medio.
            Button { if partida.cuentaActual != nil { partida.resolverCuenta() } else { partida.resolver() } } label: { Color.white.opacity(0.01).frame(width: 24, height: 24) }
                .accessibilityIdentifier("resolver")
        }
        #endif
    }
}

/// La parte que se toca, según el tipo de ejercicio. La usan las clases y el examen.
struct ContenidoEjercicio: View {
    @Binding var partida: Partida
    /// Dibujo de ayuda que aparece si se equivoca. En el examen no hay.
    var apunte: Apunte?
    var bloqueado = false
    var examen = false

    private var conLamina: Bool { partida.lamina != nil }
    private var ayuda: Apunte? { partida.estado == .casi && !conLamina ? apunte : nil }

    var body: some View {
        VStack(spacing: 0) {
            if let l = partida.lamina {
                PizarronView(trazos: l.trazos, descripcion: l.ve, ancho: Lamina.ancho, alto: Lamina.alto, animado: false)
                    .frame(minHeight: Pantalla.chica ? 80 : 90, idealHeight: Pantalla.chica ? 80 : nil, maxHeight: 178)
                    .padding(.horizontal, 16)
                    .padding(.top, Pantalla.chica ? 6 : 10)
            }
            // Con dibujo, los botones miden lo que necesitan y el dibujo se queda con el resto: así cabe en pantallas chicas.
            pregunta
                .fixedSize(horizontal: false, vertical: conLamina)
                .layoutPriority(conLamina ? 1 : 0)
        }
        .frame(maxHeight: conLamina ? .infinity : nil)
        .disabled(bloqueado)
    }

    private var pregunta: some View {
        Group {
            switch partida.tipo {
            case .elevador(let e): ElevadorTactil(elevador: e, partida: $partida)
            case .jarra(let j): JarraTactil(jarra: j, partida: $partida)
            case .ordenar(let numeros): OrdenarTactil(numeros: numeros, ayuda: ayuda, partida: $partida)
            case .comparar(let pares): CompararTactil(pares: pares, ayuda: ayuda, partida: $partida)
            case .elegir(let opciones, let correcta): ElegirTactil(opciones: opciones, correcta: correcta, ayuda: ayuda, compacto: conLamina, partida: $partida)
            case .escribir(let cuentas): EscribirTactil(cuentas: cuentas, teclado: !bloqueado, compacto: conLamina || Pantalla.chica, partida: $partida)
            case .reducir(let r): ReducirTactil(reduccion: r, partida: $partida)
            case .mesas(let m): MesasTactil(mesas: m, partida: $partida)
            case .regla(let r): ReglaTactil(regla: r, examen: examen, partida: $partida)
            case .caja(let c): CajaTactil(caja: c, partida: $partida)
            case .barras(let b): BarrasTactil(barras: b, examen: examen, partida: $partida)
            case .casita(let c): CasitaTactil(casita: c, teclado: !bloqueado, partida: $partida)
            case .balanza(let b): BalanzaTactil(balanza: b, partida: $partida)
            case .barra(let b): BarraTactil(barra: b, examen: examen, partida: $partida)
            case .plano(let p): PlanoTactil(plano: p, partida: $partida)
            case .recta(let r): RectaTactil(recta: r, examen: examen, partida: $partida)
            case .abrir(let a): AbrirTactil(abertura: a, partida: $partida)
            case .angulos(let a): AngulosTactil(angulos: a, ayuda: ayuda, partida: $partida)
            case .traducir(let t): TraducirTactil(traduccion: t, partida: $partida)
            case .razon(let r): RazonTactil(razon: r, partida: $partida)
            case .corregir(let c): CorregirTactil(correccion: c, partida: $partida)
            case .construir(let c): ConstruirTactil(construccion: c, partida: $partida)
            case .cerrar(let p): PalitosTactil(palitos: p, partida: $partida)
            case .patio: PatioTactil(partida: $partida)
            case .rodar: RuedaTactil(partida: $partida)
            case .sacar(let s): SacarTactil(sorteo: s, partida: $partida)
            case .mezclar: MezclarTactil(partida: $partida)
            case .emparejar: TorresTactil(partida: $partida)
            case .levantar(let c): ColumnasTactil(columnas: c, partida: $partida)
            case .mira: EmptyView()
            }
        }
    }
}

// MARK: Números y texto

/// Escribe un número; las fracciones van con su raya.
struct NumeroView: View {
    let texto: String
    let tam: CGFloat
    /// Letra de lo que no es fracción, si no es la de los títulos.
    var letra: Font?

    static func partes(_ t: String) -> (String, String)? {
        let p = t.split(separator: "/", omittingEmptySubsequences: false)
        guard p.count == 2, !p[0].isEmpty, !p[1].isEmpty, p.allSatisfy({ $0 == "▢" || $0.allSatisfy(\.isNumber) }) else { return nil }
        return (String(p[0]), String(p[1]))
    }

    var body: some View {
        if let (a, b) = Self.partes(texto) {
            FraccionView(tam: tam) { Text(a) } abajo: { Text(b) }
                .accessibilityElement()
                .accessibilityLabel(texto)
        } else {
            Text(texto).font(letra ?? .titulo(tam))
        }
    }
}

struct FraccionView<Arriba: View, Abajo: View>: View {
    let tam: CGFloat
    @ViewBuilder let arriba: Arriba
    @ViewBuilder let abajo: Abajo

    var body: some View {
        VStack(spacing: 2) {
            arriba
            Capsule().frame(height: max(2, tam * 0.08))
            abajo
        }
        .font(.titulo(tam * 0.8))
        .fixedSize()
    }
}

/// La instrucción, en una tarjeta. Los números llevan el mismo aspecto que su lugar en el dibujo:
/// rosa para la salida y borde punteado para la llegada, si está marcada.
struct InstruccionView: View {
    private enum Papel { case texto, salida, llegada }

    let partida: Partida

    private var palabras: [(texto: String, papel: Papel)] {
        var pendientes: [(String, Papel)] = []
        if case let .elevador(e) = partida.tipo {
            pendientes.append((num(e.inicio), .salida))
            if e.marca { pendientes.append((num(e.meta), .llegada)) }
        }
        if pendientes.isEmpty { return partida.instruccion.pegado.split(separator: " ").map { (String($0), .texto) } }
        return partida.instruccion.split(separator: " ").map { palabra in
            guard let i = pendientes.firstIndex(where: { $0.0 == palabra }) else { return (String(palabra), .texto) }
            return (String(palabra), pendientes.remove(at: i).1)
        }
    }

    var body: some View {
        RenglonesLayout(espacio: 7, entreRenglones: 4) {
            ForEach(Array(palabras.enumerated()), id: \.offset) { _, palabra in
                switch palabra.papel {
                case .texto: PalabraView(texto: palabra.texto, tam: 26)
                case .salida: ficha(palabra.texto).background(Color(hex: 0xFFB9CF), in: .rect(cornerRadius: 9))
                    .overlay { RoundedRectangle(cornerRadius: 9).strokeBorder(Color(hex: 0xE0336D), lineWidth: 3) }
                case .llegada: ficha(palabra.texto).foregroundStyle(.white).background(Color.tinta, in: .rect(cornerRadius: 9))
                    .overlay { RoundedRectangle(cornerRadius: 9).strokeBorder(Color.amarillo, style: StrokeStyle(lineWidth: 3, dash: [6, 4])) }
                }
            }
        }
        .foregroundStyle(Color.tinta)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        // La sombra va solo en la tarjeta: puesta sobre todo, también ensuciaba las letras.
        .background { RoundedRectangle(cornerRadius: 18).fill(.white).shadow(color: .tinta.opacity(0.22), radius: 5, y: 3) }
        .accessibilityElement()
        .accessibilityLabel(partida.instruccion)
        .accessibilityAddTraits(.isHeader)
    }

    private func ficha(_ t: String) -> some View { Text(t).font(.titulo(26)).padding(.horizontal, 10).padding(.vertical, 1) }
}

/// Una palabra; si es una fracción, con su raya aunque lleve un signo de puntuación pegado.
struct PalabraView: View {
    let texto: String
    let tam: CGFloat
    var letra: Font?

    var body: some View {
        let mixto = texto.split(separator: "\u{A0}").map(String.init)
        if mixto.count == 2, NumeroView.partes(mixto[1]) != nil {
            HStack(spacing: 3) {
                NumeroView(texto: mixto[0], tam: tam, letra: letra)
                NumeroView(texto: mixto[1], tam: tam)
            }
        } else if let final = texto.last, "?.,:".contains(final), NumeroView.partes(String(texto.dropLast())) != nil {
            HStack(spacing: 2) {
                NumeroView(texto: String(texto.dropLast()), tam: tam)
                Text(String(final)).font(letra ?? .titulo(tam))
            }
        } else {
            NumeroView(texto: texto, tam: tam, letra: letra)
        }
    }
}

/// Una frase con fracciones bien escritas.
struct FraseView: View {
    let texto: String
    let tam: CGFloat
    var letra: Font?


    var body: some View {
        RenglonesLayout(espacio: tam * 0.27, entreRenglones: 3) {
            ForEach(Array(texto.enPalabras.enumerated()), id: \.offset) { _, p in PalabraView(texto: p, tam: tam, letra: letra) }
        }
        .accessibilityElement()
        .accessibilityLabel(texto)
    }
}

/// Acomoda palabras y fichas en renglones, como un párrafo.
struct RenglonesLayout: Layout {
    var espacio: CGFloat = 8
    var entreRenglones: CGFloat = 6

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        acomodar(subviews, ancho: proposal.width ?? .infinity).tamano
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let lugares = acomodar(subviews, ancho: bounds.width).lugares
        for (vista, lugar) in zip(subviews, lugares) {
            vista.place(at: CGPoint(x: bounds.minX + lugar.minX, y: bounds.minY + lugar.minY), proposal: ProposedViewSize(lugar.size))
        }
    }

    private func acomodar(_ vistas: Subviews, ancho: CGFloat) -> (lugares: [CGRect], tamano: CGSize) {
        var lugares: [CGRect] = [], renglon: [Int] = [], x: CGFloat = 0, y: CGFloat = 0, alto: CGFloat = 0, maximo: CGFloat = 0
        func cerrar() {
            for i in renglon { lugares[i].origin.y = y + (alto - lugares[i].height) / 2 }
            y += alto + entreRenglones
            (x, alto, renglon) = (0, 0, [])
        }
        for (i, vista) in vistas.enumerated() {
            let t = vista.sizeThatFits(.unspecified)
            if x > 0, x + t.width > ancho + 0.5 { cerrar() }
            lugares.append(CGRect(origin: CGPoint(x: x, y: 0), size: t))
            renglon.append(i)
            x += t.width + espacio
            alto = max(alto, t.height)
            maximo = max(maximo, x - espacio)
        }
        cerrar()
        return (lugares, CGSize(width: maximo, height: max(0, y - entreRenglones)))
    }
}

struct AyudaView: View {
    let apunte: Apunte?

    var body: some View {
        if let apunte { PizarronView(trazos: apunte.trazos, descripcion: apunte.descripcion, ancho: 334, alto: 138, animado: false).frame(maxWidth: 360) }
    }
}

// MARK: Elevador

/// El elevador en grande: cada toque pone o quita un globo o una pesa.
private struct ElevadorTactil: View {
    /// Piezas puestas al empezar cuando se trata de quitarlas.
    private static let disponibles = 6

    let elevador: Elevador
    @Binding var partida: Partida
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento
    /// Falso cuando el examen ya calificó.
    @Environment(\.isEnabled) private var activo

    private var piezas: Int { partida.piezas }
    private var piso: Int { elevador.piso(piezas) }
    private var quita: Bool { elevador.accion == .quitar }
    private var una: String { elevador.pieza == .globo ? "un globo" : "una pesa" }

    var body: some View {
        GeometryReader { g in
            let p = g.size.height / CGFloat(elevador.rango.count)
            let y = { (k: Int) in CGFloat(elevador.rango.upperBound - k) * p }
            ZStack(alignment: .topLeading) {
                Color(hex: 0x7FD0F5)
                Color(hex: 0xA5623D).padding(.top, y(-1))
                Color(hex: 0x5FA845).frame(height: 7).offset(y: y(-1) - 4)
                edificio(p, y)
                VStack(spacing: 10) {
                    tarjeta
                    movidas.frame(maxHeight: .infinity, alignment: .top)
                    if activo { bandeja }
                }
                .padding(.vertical, 12)
                .padding(.trailing, 12)
                .padding(.leading, 192)
            }
            .frame(width: g.size.width, height: g.size.height, alignment: .topLeading)
        }
        .clipped()
    }

    private func edificio(_ p: CGFloat, _ y: @escaping (Int) -> CGFloat) -> some View {
        ZStack(alignment: .topLeading) {
            ForEach(Array(elevador.rango), id: \.self) { k in
                Text(num(k))
                    .font(.custom("Lexend-SemiBold", fixedSize: min(20, p * 0.55)))
                    .foregroundStyle(k < 0 ? .white : Color.tinta)
                    .padding(.leading, 12)
                    .frame(width: 164, height: p, alignment: .leading)
                    .background(k < 0 ? Color(hex: 0x5B3A63) : Color(hex: 0xFFF4D6))
                    .overlay(alignment: .bottom) { Color.tinta.opacity(0.25).frame(height: 2) }
                    .offset(y: y(k))
            }
            Color.tinta.frame(width: 88).offset(x: 58)
            if elevador.marca {
                RoundedRectangle(cornerRadius: 8)
                    .strokeBorder(Color.amarillo, style: StrokeStyle(lineWidth: 3, dash: [8, 5]))
                    .frame(width: 84, height: max(0, p - 4))
                    .offset(x: 60, y: y(elevador.meta) + 2)
            }
            Color(hex: 0xB9B7C6).frame(width: 3, height: max(0, y(piso) + 4)).offset(x: 100)
            HStack(spacing: 5) {
                Color(hex: 0xFFD9E5).clipShape(.rect(cornerRadius: 3))
                Color(hex: 0xFFB9CF).clipShape(.rect(cornerRadius: 3))
            }
            .padding(5)
            .frame(width: 80, height: max(0, p - 8))
            .background(Color(hex: 0xE0336D), in: .rect(cornerRadius: 7))
            .offset(x: 62, y: y(piso) + 4)
        }
        .frame(width: 164, alignment: .topLeading)
        .offset(x: 14)
        .animation(sinMovimiento ? nil : .easeInOut(duration: 0.45), value: piso)
        .accessibilityElement()
        .accessibilityLabel("Elevador en el piso \(num(piso))" + (elevador.marca ? ". Meta: \(num(elevador.meta))" : ""))
    }

    private var tarjeta: some View {
        let operacion = elevador.escribe && piezas > 0
        return VStack(spacing: 2) {
            Text(operacion ? "Así se escribe" : "Vas en el piso").font(.fuerte(14, .footnote))
            Text(operacion ? elevador.operacion(piezas) : num(piso))
                .font(.titulo(28))
                .lineLimit(1)
                .minimumScaleFactor(0.5)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 9)
        .padding(.horizontal, 8)
        .background(.white, in: .rect(cornerRadius: 16))
        .accessibilityElement(children: .combine)
    }

    /// Las piezas ya puestas, o tachadas si se quitaron. Tocarlas deshace una.
    private var movidas: some View {
        Button { partida.mover(-1) } label: {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 2), count: 4), spacing: 4) {
                ForEach(0..<piezas, id: \.self) { _ in
                    PiezaView(pieza: elevador.pieza).frame(width: 30, height: 42).opacity(quita ? 0.55 : 1)
                        .overlay { if quita { Image(systemName: "xmark").font(.system(size: 24, weight: .bold)).foregroundStyle(Color.rosa) } }
                }
            }
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .top)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .disabled(piezas == 0)
        .accessibilityLabel(quita ? "Regresar \(una)" : "Quitar \(una)")
        .accessibilityHidden(piezas == 0)
    }

    private var bandeja: some View {
        let quedan = Self.disponibles - piezas, cabe = partida.cabeOtra(elevador) && (!quita || quedan > 0)
        return Button { partida.mover(1) } label: {
            VStack(spacing: 5) {
                Text(quita ? "Toca \(una) para quitar\(elevador.pieza == .globo ? "lo" : "la")" : "Toca \(una) para \(elevador.sube ? "subir" : "bajar") un piso")
                    .font(.fuerte(15, .subheadline))
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                if quita {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 0), count: 3), spacing: 4) {
                        ForEach(0..<max(quedan, 0), id: \.self) { _ in PiezaView(pieza: elevador.pieza).frame(width: 36, height: 50) }
                    }
                    .frame(height: 104, alignment: .top)
                } else {
                    PiezaView(pieza: elevador.pieza).frame(width: 54, height: 75)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(9)
            .background(Color.crema, in: .rect(cornerRadius: 18))
            .overlay(alignment: .bottomTrailing) { if piezas == 0 { Mano().padding(.trailing, 10).padding(.bottom, 4) } }
            .opacity(cabe ? 1 : 0.5)
        }
        .buttonStyle(.plain)
        .disabled(!cabe)
        .accessibilityLabel(quita ? "Quitar \(una)" : "Poner \(una)")
        .sensoryFeedback(.selection, trigger: piezas)
    }
}

/// Un globo o una pesa.
private struct PiezaView: View {
    let pieza: Elevador.Pieza

    var body: some View {
        Canvas { gc, tam in
            var c = gc
            c.scaleBy(x: tam.width / 40, y: tam.width / 40)
            c.translateBy(x: 20, y: 22)
            if pieza == .globo { EscenaSignos.globo(Lienzo(gc: c)) } else { EscenaSignos.pesa(Lienzo(gc: c)) }
        }
        .accessibilityHidden(true)
    }
}

/// La mano que enseña dónde tocar la primera vez.
struct Mano: View {
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento
    @State private var toca = false

    var body: some View {
        Image(systemName: "hand.point.up.left.fill")
            .font(.system(size: 38))
            .foregroundStyle(.white)
            .shadow(color: .tinta, radius: 0.5)
            .shadow(color: .tinta, radius: 1)
            .offset(x: toca ? -8 : 0, y: toca ? -10 : 0)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
            .onAppear {
                guard !sinMovimiento, !Pruebas.activas else { return }
                withAnimation(.easeInOut(duration: 0.6).repeatForever()) { toca = true }
            }
    }
}

// MARK: Jarra

/// Una jarra de 1 litro: se tocan sus partes para llenarla.
private struct JarraTactil: View {
    let jarra: Jarra
    @Binding var partida: Partida
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var partes: Int { partida.partes }
    private var nivel: Double { Double(partida.llenas) / Double(partes) }

    var body: some View {
        GeometryReader { g in
            let alto = max(0, g.size.height - 56)
            ZStack(alignment: .topLeading) {
                Color(hex: 0xFFB8A1)
                Color(hex: 0x7A3B69).padding(.top, g.size.height * 0.62)
                HStack(alignment: .bottom, spacing: 0) {
                    vaso(alto)
                    if jarra.regla { regla(alto) }
                    Spacer(minLength: 12)
                    VStack(spacing: 12) {
                        tarjeta
                        if jarra.libre { cortes }
                        Spacer(minLength: 0)
                        if partida.llenas == 0 {
                            Text(jarra.libre && Pantalla.chica ? "Toca la jarra" : "Toca las partes de la jarra")
                                .font(.fuerte(15, .subheadline))
                                .multilineTextAlignment(.center)
                                .padding(10)
                                .frame(maxWidth: .infinity)
                                .background(Color.crema, in: .rect(cornerRadius: 14))
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 28)
                .padding(.bottom, 24)
            }
            .frame(width: g.size.width, height: g.size.height)
        }
        .clipped()
        .sensoryFeedback(.selection, trigger: partida.llenas)
        .sensoryFeedback(.selection, trigger: partes)
    }

    private func vaso(_ alto: CGFloat) -> some View {
        let parte = alto / CGFloat(partes)
        return ZStack(alignment: .bottom) {
            Color(hex: 0xE8F7FF)
            Color(hex: 0x4AA3E0)
                .overlay(alignment: .top) { Color(hex: 0x8FD0F5).frame(height: 7) }
                .frame(height: alto * nivel)
                .animation(sinMovimiento ? nil : .easeInOut(duration: 0.4), value: nivel)
            VStack(spacing: 0) {
                ForEach((1...partes).reversed(), id: \.self) { i in
                    Button { partida.tocarParte(i) } label: {
                        Color.white.opacity(0.001)
                            .frame(height: parte)
                            .overlay(alignment: .top) { if i < partes { Raya().stroke(Color.tinta, style: StrokeStyle(lineWidth: 3, dash: [9, 6])).frame(height: 3) } }
                            .contentShape(.rect)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Parte \(i) de \(partes)")
                    .accessibilityValue(i <= partida.llenas ? "llena" : "vacía")
                }
            }
        }
        .frame(width: 136, height: alto)
        .clipShape(UnevenRoundedRectangle(bottomLeadingRadius: 20, bottomTrailingRadius: 20))
        .overlay { UnevenRoundedRectangle(bottomLeadingRadius: 22, bottomTrailingRadius: 22).stroke(.white, lineWidth: 7) }
        .overlay(alignment: .top) { Capsule().fill(.white).frame(width: 160, height: 10).offset(y: -6) }
        .padding(.horizontal, 8)
    }

    private func regla(_ alto: CGFloat) -> some View {
        ZStack(alignment: .topLeading) {
            Color(hex: 0xFFF4D6)
            ForEach(0...10, id: \.self) { i in
                let y = alto * CGFloat(10 - i) / 10
                Color.tinta.frame(width: i.isMultiple(of: 5) ? 16 : 9, height: 2.5).offset(y: min(max(0, y - 1), alto - 3))
                if i.isMultiple(of: 5) {
                    Text(i == 0 ? "0" : i == 5 ? "0.5" : "1").font(.custom("Lexend-SemiBold", fixedSize: 14)).offset(x: 19, y: min(max(0, y - 9), alto - 18))
                }
            }
        }
        .frame(width: 48, height: alto)
        .clipShape(.rect(cornerRadius: 6))
        .accessibilityHidden(true)
    }

    private var tarjeta: some View {
        HStack(spacing: 10) {
            NumeroView(texto: "\(partida.llenas)/\(partes)", tam: 34)
            if jarra.regla {
                Text("= \(decimal(nivel))").font(.titulo(25)).lineLimit(1).minimumScaleFactor(0.6)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(10)
        .background(.white, in: .rect(cornerRadius: 16))
    }

    private var cortes: some View {
        VStack(spacing: 6) {
            Text("Partida en \(partes)").font(.fuerte(15, .subheadline))
            HStack(spacing: 10) {
                boton("minus", "Menos partes", partes - 1)
                boton("plus", "Más partes", partes + 1)
            }
        }
        .padding(10)
        .frame(maxWidth: .infinity)
        .background(Color.crema, in: .rect(cornerRadius: 16))
    }

    private func boton(_ icono: String, _ nombre: String, _ nuevas: Int) -> some View {
        Button { partida.partir(en: nuevas) } label: {
            Image(systemName: icono).font(.system(size: 19, weight: .bold)).frame(maxWidth: .infinity, minHeight: 46).background(.white, in: .rect(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .disabled(!(1...10).contains(nuevas))
        .opacity((1...10).contains(nuevas) ? 1 : 0.4)
        .accessibilityLabel(nombre)
    }
}

private struct Raya: Shape {
    func path(in r: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: r.minX, y: r.midY))
            p.addLine(to: CGPoint(x: r.maxX, y: r.midY))
        }
    }
}

// MARK: Ordenar, comparar y elegir

/// Tocar los números del menor al mayor.
private struct OrdenarTactil: View {
    let numeros: [Numero]
    let ayuda: Apunte?
    @Binding var partida: Partida

    var body: some View {
        let orden = partida.orden, hechos = partida.hechos
        VStack(spacing: 18) {
            Spacer(minLength: 0)
            VStack(spacing: 8) {
                HStack(spacing: 8) {
                    ForEach(orden.indices, id: \.self) { i in
                        NumeroView(texto: i < hechos ? orden[i].texto : " ", tam: 28)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity, minHeight: 78)
                            .background(i < hechos ? Color.azul : .clear, in: .rect(cornerRadius: 16))
                            .overlay { if i >= hechos { RoundedRectangle(cornerRadius: 16).strokeBorder(Color.azul, style: StrokeStyle(lineWidth: 3, dash: [8, 6])) } }
                    }
                }
                HStack {
                    Text("menor")
                    Spacer()
                    Text("mayor")
                }
                .font(.fuerte(15, .subheadline))
            }
            .accessibilityElement(children: .combine)
            HStack(spacing: 8) {
                ForEach(numeros, id: \.self) { n in
                    let puesto = orden.prefix(hechos).contains(n)
                    Button { partida.colocar(n) } label: {
                        NumeroView(texto: n.texto, tam: 30)
                            .foregroundStyle(Color.tinta)
                            .frame(maxWidth: .infinity, minHeight: 86)
                            .background(Color.crema, in: .rect(cornerRadius: 18))
                    }
                    .buttonStyle(.plain)
                    .disabled(puesto)
                    .opacity(puesto ? 0.15 : 1)
                    .accessibilityLabel(n.texto)
                }
            }
            AyudaView(apunte: ayuda)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .frame(maxHeight: .infinity)
    }
}

/// Elegir el signo entre dos números, ya sin dibujo.
private struct CompararTactil: View {
    let pares: [Par]
    let ayuda: Apunte?
    @Binding var partida: Partida

    var body: some View {
        let hechos = partida.hechos
        VStack(spacing: 14) {
            Spacer(minLength: 0)
            ForEach(pares.indices.filter { $0 <= hechos }, id: \.self) { i in
                let grande: CGFloat = i == hechos ? 42 : 28
                HStack(spacing: 14) {
                    NumeroView(texto: pares[i].a.texto, tam: grande).frame(maxWidth: .infinity, alignment: .trailing)
                    Text(i < hechos ? pares[i].signo : "?")
                        .font(.titulo(grande))
                        .foregroundStyle(i < hechos ? .white : Color.azul)
                        .frame(width: 60, height: 54)
                        .background(i < hechos ? Color.azul : .clear, in: .rect(cornerRadius: 14))
                        .overlay { if i == hechos { RoundedRectangle(cornerRadius: 14).strokeBorder(Color.azul, style: StrokeStyle(lineWidth: 3, dash: [8, 6])) } }
                    NumeroView(texto: pares[i].b.texto, tam: grande).frame(maxWidth: .infinity, alignment: .leading)
                }
                .accessibilityElement(children: .combine)
            }
            AyudaView(apunte: ayuda)
            Spacer(minLength: 0)
            HStack(spacing: 10) {
                ForEach([("<", "menor que"), (">", "mayor que"), ("=", "igual a")], id: \.0) { signo, nombre in
                    Button { partida.signo(signo) } label: {
                        VStack(spacing: 0) {
                            Text(signo).font(.titulo(36))
                            Text(nombre).font(.fuerte(14, .footnote))
                        }
                        .foregroundStyle(Color.tinta)
                        .frame(maxWidth: .infinity, minHeight: 78)
                        .background(Color.crema, in: .rect(cornerRadius: 18))
                    }
                    .buttonStyle(.plain)
                    .disabled(hechos == pares.count)
                    .accessibilityLabel(nombre)
                }
            }
        }
        .padding(16)
    }
}

/// Elegir una de tres respuestas.
private struct ElegirTactil: View {
    let opciones: [String]
    let correcta: Int
    let ayuda: Apunte?
    /// Con un dibujo arriba queda menos lugar.
    var compacto = false
    @Binding var partida: Partida

    /// Las respuestas largas van con letra más chica, todas igual.
    private var tam: CGFloat { compacto ? 26 : (opciones.map(\.count).max() ?? 0) > 18 ? 25 : 34 }

    var body: some View {
        VStack(spacing: compacto ? 9 : 14) {
            Spacer(minLength: 0)
            ForEach(opciones.indices, id: \.self) { i in
                let elegida = partida.elegida == i
                Button { partida.elegir(i) } label: {
                    PalabraView(texto: opciones[i].llevaFraccion ? opciones[i].enPalabras.joined(separator: " ") : opciones[i], tam: tam)
                        .foregroundStyle(elegida ? .white : Color.tinta)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 12)
                        .frame(maxWidth: .infinity, minHeight: compacto ? (Pantalla.chica ? 50 : 58) : 88)
                        .background(elegida ? (i == correcta ? Color.azul : .rosa) : .crema, in: .rect(cornerRadius: 18))
                }
                .buttonStyle(.plain)
                .accessibilityLabel(opciones[i])
                .marcaCorrecta(i == correcta)
            }
            AyudaView(apunte: ayuda)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .frame(maxHeight: .infinity)
    }
}

// MARK: Escribir

/// Resolver sin dibujo, con un teclado propio.
private struct EscribirTactil: View {
    let cuentas: [Cuenta]
    let teclado: Bool
    /// Con un dibujo arriba o en un teléfono chico queda menos lugar: lo resuelto va en un solo renglón.
    var compacto = false
    @Binding var partida: Partida

    /// Con dibujo y teclado en un teléfono chico, hasta las teclas se aprietan.
    private var justo: Bool { Pantalla.chica && partida.lamina != nil }
    /// Una fracción ocupa dos pisos: en un teléfono chico también se aprietan un poco las teclas.
    private var alta: Bool { Pantalla.chica && cuentas.contains { ($0.antes + $0.despues).contains("/") } }
    private var juntas: Bool { !compacto && cuentas.count > 2 && partida.hechos > 0 && partida.hechos < cuentas.count && cuentas.contains { ($0.antes + $0.despues).contains("/") } }

    var body: some View {
        let hechos = partida.hechos
        VStack(spacing: Pantalla.chica ? 4 : compacto ? 8 : 12) {
            Spacer(minLength: 0)
            if compacto, hechos > 0, hechos < cuentas.count {
                HStack(spacing: 18) {
                    ForEach(0..<hechos, id: \.self) { i in Text("\(cuentas[i].antes) \(cuentas[i].texto)\(cuentas[i].unidad)").font(.titulo(Pantalla.chica ? 18 : 21)).foregroundStyle(Color.azul) }
                }
            }
            // Tres cuentas con fracciones no caben una debajo de otra con el teclado: las resueltas van juntas arriba.
            if juntas {
                // Lado a lado si caben; si no, una debajo de otra y más chicas. Nunca más anchas que la pantalla.
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 28) { resueltas(hechos, tam: 25) }
                    HStack(spacing: 20) { resueltas(hechos, tam: 21) }
                    VStack(spacing: 6) { resueltas(hechos, tam: 19) }
                }
            }
            ForEach(cuentas.indices.filter { (compacto || juntas) && hechos < cuentas.count ? $0 == hechos : $0 <= hechos }, id: \.self) { i in
                CuentaView(cuenta: cuentas[i], escrito: i < hechos ? cuentas[i].texto : partida.escrito, resuelta: i < hechos, casi: i == hechos && partida.estado == .casi)
            }
            Spacer(minLength: 0)
            if teclado, let cuenta = partida.cuentaActual { teclas(cuenta) }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, justo || alta ? 2 : Pantalla.chica ? 4 : 10)
        .frame(maxHeight: .infinity)
    }

    private func resueltas(_ hechos: Int, tam: CGFloat) -> some View {
        ForEach(0..<hechos, id: \.self) { i in CuentaView(cuenta: cuentas[i], escrito: cuentas[i].texto, resuelta: true, casi: false, tamano: tam).fixedSize() }
    }

    private func teclas(_ cuenta: Cuenta) -> some View {
        let extra = switch cuenta.teclas {
        case .naturales: ""
        case .enteros: "−"
        case .decimales: "."
        }
        return Teclado(filas: [["1", "2", "3"], ["4", "5", "6"], ["7", "8", "9"], [extra, "0", Partida.borrar]], alto: justo ? 34 : alta ? 38 : compacto ? 42 : 48, entre: justo ? 5 : alta ? 7 : 8, partida: $partida)
    }
}

/// Una cuenta con su hueco. Si el hueco es parte de una fracción, se dibuja con su raya.
private struct CuentaView: View {
    let cuenta: Cuenta
    let escrito: String
    let resuelta: Bool
    let casi: Bool
    var tamano: CGFloat?

    /// En un teléfono chico, una cuenta con muchas palabras se escribe menos grande: así el hueco no se va solo al otro renglón.
    private var larga: Bool { Pantalla.chica && cuenta.antes.count + cuenta.despues.count > 16 && !cuenta.antes.contains("/") }
    private var tam: CGFloat { tamano ?? (resuelta ? 25 : larga ? 28 : 34) }

    var body: some View {
        RenglonesLayout(espacio: 9) {
            let palabras = cuenta.antes.split(separator: " ").map(String.init)
            ForEach(Array(palabras.enumerated()), id: \.offset) { _, p in
                if p.hasSuffix("/") {
                    FraccionView(tam: tam) { Text(p.dropLast()) } abajo: { hueco }
                } else {
                    NumeroView(texto: p, tam: tam)
                }
            }
            if cuenta.despues.hasPrefix("/") {
                FraccionView(tam: tam) { hueco } abajo: { Text(cuenta.despues.dropFirst()) }
            } else if !cuenta.antes.hasSuffix("/") {
                HStack(spacing: 4) {
                    hueco
                    if !cuenta.despues.isEmpty { Text(cuenta.despues).font(.titulo(tam)) }
                }
                .fixedSize()
            }
        }
        .foregroundStyle(Color.tinta)
        .accessibilityElement(children: .combine)
    }

    private var hueco: some View {
        Text(escrito.isEmpty ? " " : escrito)
            .font(.titulo(tam))
            .foregroundStyle(resuelta ? .white : Color.tinta)
            .padding(.horizontal, 12)
            .frame(minWidth: tam * 1.9, minHeight: tam * 1.4)
            .background(resuelta ? Color.azul : casi ? Color(hex: 0xFFC9D6) : .white, in: .rect(cornerRadius: 11))
            .overlay { if !resuelta { RoundedRectangle(cornerRadius: 11).strokeBorder(casi ? Color.rosa : .azul, lineWidth: 3) } }
    }
}

// MARK: Corregir

/// Lo que hizo Estela y tres posibles errores. Al encontrarlo, la pantalla cambia para arreglarlo.
private struct CorregirTactil: View {
    let correccion: Correccion
    @Binding var partida: Partida

    var body: some View {
        ScrollView {
            VStack(spacing: Pantalla.chica ? 7 : 10) {
                HStack(alignment: .bottom, spacing: 10) {
                    Estela().frame(width: Pantalla.chica ? 54 : 70)
                    FraseView(texto: correccion.dice, tam: 20)
                        .foregroundStyle(Color.tinta)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(Pantalla.chica ? 10 : 14)
                        .background(Color.amarillo, in: UnevenRoundedRectangle(topLeadingRadius: 18, bottomLeadingRadius: 4, bottomTrailingRadius: 18, topTrailingRadius: 18))
                }
                if let d = correccion.dibujo, let tema = Temario.tema(d.tema) {
                    Escena(tema: tema, valores: d.valores).frame(maxWidth: Pantalla.chica ? 176 : 258).clipShape(.rect(cornerRadius: 16))
                }
                ForEach(correccion.opciones.indices, id: \.self) { i in
                    let elegida = partida.elegida == i
                    Button { partida.elegir(i) } label: {
                        Text(correccion.opciones[i])
                            .font(.fuerte(17))
                            .multilineTextAlignment(.leading)
                            .foregroundStyle(elegida ? .white : Color.tinta)
                            .frame(maxWidth: .infinity, minHeight: Pantalla.chica ? 46 : correccion.dibujo == nil && partida.lamina == nil ? 68 : 52, alignment: .leading)
                            .padding(.horizontal, 16)
                            .background(elegida ? Color.rosa : .crema, in: .rect(cornerRadius: 14))
                    }
                    .buttonStyle(.plain)
                    .marcaCorrecta(i == correccion.correcta)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
        }
        .scrollBounceBehavior(.basedOnSize)
    }
}

/// Estela afirma algo: ¿tiene razón, y por qué? Hacen falta las dos respuestas.
private struct RazonTactil: View {
    let razon: Razon
    @Binding var partida: Partida

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                HStack(alignment: .bottom, spacing: 10) {
                    // Siempre con la misma cara: si se viera preocupada, daría la respuesta.
                    Estela(sonrie: true).frame(width: 70)
                    FraseView(texto: razon.dice, tam: 21)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(14)
                        .background(Color.amarillo, in: UnevenRoundedRectangle(topLeadingRadius: 18, bottomLeadingRadius: 4, bottomTrailingRadius: 18, topTrailingRadius: 18))
                }
                titulo("¿Tiene razón?")
                HStack(spacing: 10) {
                    opcion("Sí", partida.dijoSi == true, centro: true) { partida.opinar(true) }.marcaRazon(razon.cierto)
                    opcion("No", partida.dijoSi == false, centro: true) { partida.opinar(false) }.marcaRazon(!razon.cierto)
                }
                titulo("¿Por qué?")
                ForEach(razon.motivos.indices, id: \.self) { i in
                    opcion(razon.motivos[i], partida.elegida == i) { partida.elegir(i) }.marcaCorrecta(i == razon.correcto)
                }
            }
            .foregroundStyle(Color.tinta)
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
        }
        .scrollBounceBehavior(.basedOnSize)
    }

    private func titulo(_ t: String) -> some View { Text(t).font(.titulo(21)).padding(.top, 8).accessibilityAddTraits(.isHeader) }

    private func opcion(_ texto: String, _ elegida: Bool, centro: Bool = false, _ accion: @escaping () -> Void) -> some View {
        Button(action: accion) {
            Text(texto.pegado)
                .font(.fuerte(17))
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, minHeight: 54, alignment: centro ? .center : .leading)
                .padding(.horizontal, centro ? 0 : 16)
                .background(elegida ? Color(hex: 0xE7EFFC) : .crema, in: .rect(cornerRadius: 14))
                .overlay { if elegida { RoundedRectangle(cornerRadius: 14).strokeBorder(Color.azul, lineWidth: 3) } }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(texto)
        .accessibilityAddTraits(elegida ? .isSelected : [])
    }
}

private extension View {
    /// Marca el sí o el no correcto para las pruebas de interfaz.
    @ViewBuilder
    func marcaRazon(_ correcta: Bool) -> some View {
        #if DEBUG
        if correcta, Pruebas.activas { accessibilityIdentifier("razon-correcta") } else { self }
        #else
        self
        #endif
    }
}
