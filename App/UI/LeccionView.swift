import SwiftUI

/// Una clase con Gis: portada, pizarrón, ejercicios y apunte.
struct LeccionView: View {
    private enum Fase: Equatable { case portada, paso(Int), ejercicio(Int), apunte }

    let tema: any Tema
    let indice: Int
    @Environment(Tienda.self) private var tienda
    @State private var fase = Pruebas.practicar ? Fase.ejercicio(0) : .portada
    /// Hasta qué ejercicio llegó, para volver ahí si regresa a ver la clase.
    @State private var pendiente = 0

    private var leccion: Leccion { tema.clases[indice] }

    var body: some View {
        Group {
            switch fase {
            case .portada: portada
            case .paso(let i):
                ClaseView(leccion: leccion, indice: i, salir: salir, anterior: { fase = i == 0 ? .portada : .paso(i - 1) }) {
                    fase = i + 1 < leccion.pasos.count ? .paso(i + 1) : .ejercicio(pendiente)
                }
                .id(i)
            case .ejercicio(let i):
                EjercicioView(leccion: leccion, indice: i, salir: salir, verClase: { fase = .paso(0) }) {
                    if i + 1 < leccion.ejercicios.count {
                        pendiente = i + 1
                        fase = .ejercicio(i + 1)
                    } else {
                        pendiente = 0
                        tienda.progreso.terminar(indice, de: tema.id)
                        fase = .apunte
                    }
                }
                .id(i)
            case .apunte: apunte
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .toolbar(.hidden, for: .tabBar)
        .dynamicTypeSize(...DynamicTypeSize.accessibility1)
    }

    /// A media clase de repaso, el examen sigue abierto: de ahí solo se regresa al examen.
    private var enExamen: Bool { if case .examen = tienda.anterior { true } else { false } }

    private func salir() { if !tienda.ruta.isEmpty { tienda.ruta.removeLast() } }

    // MARK: Portada

    private var portada: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                BotonBarra(icono: "chevron.left", nombre: tienda.anterior == .practica ? "Volver a practicar" : "Volver al tema", accion: salir)
                Text("\(tema.nombre) · Clase \(indice + 1) de \(tema.clases.count)").font(.fuerte(16)).lineLimit(1).minimumScaleFactor(0.75)
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            ZStack(alignment: .bottom) {
                Color.azul
                Canvas { gc, tam in
                    let l = Lienzo(gc: gc), w = tam.width, h = tam.height
                    l.forma("M0 \(h * 0.28)Q\(w * 0.28) \(h * 0.1) \(w * 0.56) \(h * 0.3)Q\(w * 0.8) \(h * 0.44) \(w) \(h * 0.2)V\(h)H0z", Color(hex: 0x2A6CD3))
                    l.forma("M0 \(h * 0.8)Q\(w / 2) \(h * 0.68) \(w) \(h * 0.81)V\(h)H0z", Color(hex: 0x174FA8))
                    l.agave(40, h * 0.86, 1.1)
                    l.agave(w - 36, h * 0.88, 1.2)
                }
                .accessibilityHidden(true)
                VStack(spacing: 0) {
                    Text(leccion.saludo)
                        .font(.titulo(Pantalla.chica ? 20 : 23))
                        .fixedSize(horizontal: false, vertical: true)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(16)
                        .background(.white, in: .rect(cornerRadius: 22))
                    Triangulo().fill(.white).frame(width: 30, height: 18).accessibilityHidden(true)
                    GisView(cara: .risa, pose: .saluda).frame(maxWidth: 270)
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 18)
            }
            .clipped()
            VStack(alignment: .leading, spacing: 12) {
                Text(leccion.titulo).font(.titulo(31, .largeTitle)).accessibilityAddTraits(.isHeader)
                Text(leccion.promesa).font(.texto(17))
                Text("Primero el pizarrón; después, \(leccion.ejercicios.count) ejercicios.").font(.texto(15, .subheadline))
                Button("Empezar la clase") { fase = .paso(0) }.buttonStyle(BotonGrande()).padding(.top, 6)
                if !enExamen { BotonInicio() }
            }
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20)
        }
        .background(Color.amarillo.ignoresSafeArea())
    }

    // MARK: Apunte

    private var apunte: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                ApunteView(apunte: leccion.apunte)
                HStack(spacing: 12) {
                    GisView(cara: .risa, pose: .saluda).frame(width: 74)
                    Text(leccion.sigue).font(.fuerte(17))
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 14)
        }
        .background(.white)
        .safeAreaInset(edge: .top, spacing: 0) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Tu apunte de hoy").font(.titulo(31, .largeTitle)).accessibilityAddTraits(.isHeader)
                Text(Cuaderno(tienda.progreso).numero(de: indice, tema.id).map { "Se guardó en la página \($0) de tu cuaderno." } ?? "Se guardó en tu cuaderno.").font(.texto(15, .subheadline))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 20)
            .padding(.vertical, 14)
            .background(Color.amarillo.ignoresSafeArea(edges: .top))
        }
        .pie {
            HStack(spacing: 12) {
                Button("Repetir clase") { fase = .paso(0) }.buttonStyle(BotonGrande(fondo: .crema, letra: .tinta))
                if !enExamen { BotonInicio() }
            }
            Button(siguiente.texto, action: siguiente.accion).buttonStyle(BotonGrande())
        }
    }

    private var siguiente: (texto: String, accion: () -> Void) {
        if case .examen = tienda.anterior { return ("Volver al examen", salir) }
        if case .practica = tienda.anterior { return ("Volver a practicar", salir) }
        if let proxima = tienda.progreso.siguienteClase(tema) { return ("Siguiente clase", { tienda.reemplazar(por: .clase(tema.id, proxima)) }) }
        if tienda.progreso[tema.id].aprobado { return ("Volver al tema", { tienda.ruta = [.tema(tema.id)] }) }
        return ("Ir al examen", { tienda.reemplazar(por: .examen(tema.id)) })
    }
}

private struct Triangulo: Shape {
    func path(in r: CGRect) -> Path {
        Path { p in
            p.move(to: r.origin)
            p.addLine(to: CGPoint(x: r.maxX, y: r.minY))
            p.addLine(to: CGPoint(x: r.midX, y: r.maxY))
            p.closeSubpath()
        }
    }
}

/// Para dejar la clase y descansar. Lleva la misma casita que la pestaña a la que va.
private struct BotonInicio: View {
    @Environment(Tienda.self) private var tienda

    var body: some View {
        Button { tienda.irAInicio() } label: {
            HStack(spacing: 8) {
                Image(systemName: "house.fill").accessibilityHidden(true)
                Text("Ir a inicio")
            }
        }
        .buttonStyle(BotonGrande(fondo: .crema, letra: .tinta))
    }
}

/// Botón cuadrado de las barras propias de la clase.
struct BotonBarra: View {
    let icono: String
    let nombre: String
    var fondo = Color.crema
    var letra = Color.tinta
    let accion: () -> Void

    var body: some View {
        Button(action: accion) {
            Image(systemName: icono)
                .font(.system(size: 17, weight: .bold))
                .foregroundStyle(letra)
                .frame(width: 44, height: 44)
                .background(fondo, in: .rect(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(nombre)
    }
}

/// Un paso de la clase. En cada frase primero se dibuja el pizarrón y, cuando termina, habla Gis:
/// así nunca hay que elegir entre mirar el dibujo y leer.
private struct ClaseView: View {
    private struct Turno: Equatable { var frase = 0, vuelta = 0 }

    let leccion: Leccion
    let indice: Int
    let salir: () -> Void
    let anterior: () -> Void
    let seguir: () -> Void
    @State private var turno = Turno()
    @State private var yaHabla = false
    @State private var elegido: Int?
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento
    @Environment(\.accessibilityVoiceOverEnabled) private var conVoiceOver

    private var paso: Paso { leccion.pasos[indice] }
    private var frase: Frase { paso.frases[turno.frase] }
    private var ultima: Bool { turno.frase == paso.frases.count - 1 }
    private var habla: Bool { yaHabla || Pruebas.quietas }
    private var acerto: Bool { paso.toque.map { $0.correcto == elegido } ?? true }
    private var celebra: Bool { paso.toque != nil && acerto }

    private var texto: String {
        guard let toque = paso.toque, elegido != nil else { return frase.texto }
        return acerto ? toque.bien : toque.casi
    }

    /// Todo lo que se dice en la clase: el globo mide siempre lo que ocupa lo más largo, y el pizarrón no brinca.
    private var textos: [String] { leccion.pasos.flatMap { p in p.frases.map(\.texto) + (p.toque.map { [$0.bien, $0.casi] } ?? []) } }

    var body: some View {
        GeometryReader { g in
            let figura = min(140, g.size.height * 0.185)
            VStack(spacing: 0) {
                barra
                PizarronView(trazos: frase.trazos, previos: paso.previos(turno.frase), descripcion: frase.ve, terminado: yaHabla, toque: habla ? paso.toque : nil, elegido: elegido) { elegido = $0 }
                    .id("\(turno.frase)-\(turno.vuelta)")
                    .padding(.horizontal, 14)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                globo
                    .padding(.horizontal, 14)
                    .padding(.top, 10)
                HStack(alignment: .bottom) {
                    GisView(cara: celebra ? .risa : habla ? paso.cara : .feliz, pose: celebra ? .arriba : habla ? paso.pose : .gis).frame(width: figura)
                    Spacer()
                    if paso.voz == .estela { Estela(sonrie: paso.estelaSonrie).frame(width: figura * 0.95) }
                }
                .padding(.horizontal, 14)
                .padding(.top, 20)
                .background(alignment: .bottom) { Self.piso.frame(height: figura * 0.36) }
                botones
            }
        }
        .background(Color(hex: 0x5B4378).ignoresSafeArea())
        .sensoryFeedback(trigger: elegido) { _, nuevo in nuevo == nil ? nil : acerto ? .success : .warning }
        .task(id: turno) { await esperarAlPizarron() }
    }

    private static let piso = Color(hex: 0x3A2852)

    private func esperarAlPizarron() async {
        let dibujo = frase.trazos.map(\.fin).max() ?? 0
        // Sin animación el dibujo aparece completo, pero de todos modos va antes que la explicación.
        try? await Task.sleep(for: .seconds(conVoiceOver ? 0 : sinMovimiento ? 0.9 : dibujo + 0.35))
        if !Task.isCancelled { hablar() }
    }

    private func hablar() {
        guard !yaHabla else { return }
        withAnimation(.easeOut(duration: 0.25)) { yaHabla = true }
        AccessibilityNotification.Announcement(Frase.limpio(frase.texto)).post()
    }

    private func ir(a frase: Int) {
        yaHabla = false
        elegido = nil
        turno = Turno(frase: frase, vuelta: turno.vuelta + 1)
    }

    private var barra: some View {
        HStack(spacing: 12) {
            BotonBarra(icono: "xmark", nombre: "Salir de la clase", fondo: .morado, letra: .white, accion: salir)
            HStack(spacing: 4) {
                ForEach(leccion.pasos.indices, id: \.self) { i in
                    let avance = i < indice ? 1 : i > indice ? 0 : Double(turno.frase + 1) / Double(paso.frases.count)
                    Color.morado
                        .overlay(alignment: .leading) { Color.amarillo.scaleEffect(x: avance, anchor: .leading) }
                        .clipShape(.capsule)
                        .frame(height: 10)
                }
            }
            .accessibilityElement()
            .accessibilityLabel("Paso \(indice + 1) de \(leccion.pasos.count)")
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
    }

    private var globo: some View {
        ZStack(alignment: .leading) {
            ForEach(textos.indices, id: \.self) { dicho(textos[$0], titulo: " ").hidden() }
            dicho(texto, titulo: paso.toque != nil ? "Te toca" : paso.voz == .estela ? "Estela" : "Gis")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(.white, in: .rect(cornerRadius: 20))
        .overlay(alignment: paso.voz == .estela ? .bottomTrailing : .bottomLeading) {
            Triangulo().fill(.white).frame(width: 28, height: 16).padding(.horizontal, 52).offset(y: 15)
        }
        .opacity(habla ? 1 : 0)
        .accessibilityElement()
        .accessibilityLabel(Frase.limpio(texto))
        .accessibilityAddTraits(.isStaticText)
        .accessibilityHidden(!habla)
    }

    private func dicho(_ texto: String, titulo: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(titulo).font(.titulo(15, .subheadline)).foregroundStyle(paso.voz == .estela ? Color(hex: 0xB3124A) : .morado)
            Text(Self.marcado(texto.pegado)).font(.texto(19, .title3)).foregroundStyle(Color.tinta).lineSpacing(3)
        }
        .fixedSize(horizontal: false, vertical: true)
    }

    /// La palabra clave lleva el color de su dibujo en el pizarrón.
    private static func marcado(_ texto: String) -> AttributedString {
        Frase.partes(texto).reduce(into: AttributedString()) { todo, parte in
            guard let tinta = parte.tinta else { return todo += AttributedString(parte.texto) }
            // Espacios que no se parten: si no, queda una rayita de color al final del renglón.
            var pedazo = AttributedString("\u{202F}\(parte.texto)\u{202F}")
            pedazo.font = .fuerte(19, .title3)
            pedazo.backgroundColor = tinta == .rosa ? Color(hex: 0xFFB9CF) : .amarillo
            todo += pedazo
        }
    }

    private var botones: some View {
        HStack(spacing: 10) {
            boton("chevron.left", "Paso anterior") { turno.frase > 0 ? ir(a: turno.frase - 1) : anterior() }
            boton("arrow.counterclockwise", "Repetir este paso") { ir(a: turno.frase) }
            // Mientras se dibuja, el mismo botón adelanta la explicación.
            Button(ultima ? paso.boton : "Seguir") { !habla ? hablar() : ultima ? seguir() : ir(a: turno.frase + 1) }
                .buttonStyle(BotonGrande(fondo: habla ? .amarillo : .morado, letra: habla ? .tinta : .white))
                .disabled(habla && !acerto)
                .opacity(habla && !acerto ? 0.35 : 1)
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
        .padding(.bottom, 12)
        .background(Self.piso.ignoresSafeArea(edges: .bottom))
    }

    private func boton(_ icono: String, _ nombre: String, _ accion: @escaping () -> Void) -> some View {
        Button(action: accion) {
            Image(systemName: icono)
                .font(.system(size: 19, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 50, height: 54)
                .background(Color.morado, in: .rect(cornerRadius: 14))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(nombre)
    }
}
