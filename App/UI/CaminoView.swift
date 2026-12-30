import SwiftUI

/// Los 12 temas del grado, de roca en roca. Gis espera en la que toca.
struct CaminoView: View {
    @Environment(Tienda.self) private var tienda
    @State private var cerrada: Parada?

    /// Las esquinas redondas de la tarjeta, por donde se asoma el mapa.
    private static let esquina: CGFloat = 22

    private var progreso: Progreso { tienda.progreso }

    var body: some View {
        // El mapa termina donde empieza la tarjeta: así, debajo de la barra de secciones solo hay blanco
        // y el cristal no se oscurece con el cielo.
        VStack(spacing: -Self.esquina) {
            GeometryReader { g in
                ScrollViewReader { lector in
                    ScrollView {
                        Mapa(paradas: Temario.grados[progreso.grado - 1], progreso: progreso, ancho: g.size.width, tocar: tocar)
                    }
                    .contentMargins(.bottom, Self.esquina, for: .scrollContent)
                    .scrollBounceBehavior(.basedOnSize)
                    .defaultScrollAnchor(.bottom)
                    .onAppear { centrar(lector) }
                    .onChange(of: progreso.grado) { centrar(lector) }
                }
            }
            .background(Color.noche, ignoresSafeAreaEdges: [])
            continuar
        }
        .background(.white)
        .safeAreaInset(edge: .top, spacing: 0) { cabecera }
        .toolbar(.hidden, for: .navigationBar)
        .barraDeSecciones()
        .alert(cerrada?.nombre ?? "", isPresented: .init(get: { cerrada != nil }, set: { if !$0 { cerrada = nil } }), presenting: cerrada) { _ in
            Button("Entendido", role: .cancel) {}
        } message: { parada in
            Text(aviso(parada))
        }
    }

    private var cabecera: some View {
        Cabecera(titulo: "Tu camino", detalle: "Matemáticas · \(progreso.dominados(grado: progreso.grado)) de 12 dominados") {
            Menu {
                Picker("Grado", selection: Binding(get: { progreso.grado }, set: { tienda.progreso.grado = $0 })) {
                    ForEach(1...3, id: \.self) { Text("\($0).º de secundaria").tag($0) }
                }
            } label: {
                HStack(spacing: 7) {
                    Text("\(progreso.grado).º").font(.titulo(18, .headline))
                    Image(systemName: "chevron.down").font(.system(size: 13, weight: .heavy))
                }
                .foregroundStyle(Color.tinta)
                .padding(.horizontal, 14)
                .frame(minHeight: 44)
                .background(Color.crema, in: .rect(cornerRadius: 13))
            }
            .accessibilityLabel("Grado")
            .accessibilityValue("\(progreso.grado).º de secundaria")
            .accessibilityIdentifier("grado")
        }
    }

    private var continuar: some View {
        Group {
            if let parada = progreso.actual(grado: progreso.grado), let tema = parada.tema {
                let clase = progreso.siguienteClase(tema)
                // Con letra muy grande, el botón pasa abajo del nombre.
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 12) {
                        sigue(tema, clase)
                        boton(tema).fixedSize()
                    }
                    VStack(alignment: .leading, spacing: 10) {
                        sigue(tema, clase)
                        boton(tema)
                    }
                }
            } else {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Más temas en preparación").font(.titulo(21))
                    Text(progreso.dominados(grado: progreso.grado) > 0 ? "Vas al corriente. Mientras tanto, repasa en tu cuaderno." : "Este grado todavía no tiene temas listos.")
                        .font(.texto(15, .subheadline))
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background { UnevenRoundedRectangle(topLeadingRadius: Self.esquina, topTrailingRadius: Self.esquina).fill(.white).ignoresSafeArea(edges: .bottom) }
    }

    private func sigue(_ tema: any Tema, _ clase: Int?) -> some View {
        VStack(alignment: .leading, spacing: 1) {
            Text(tema.nombre).font(.titulo(20)).frame(minWidth: 130, idealWidth: 130, maxWidth: .infinity, alignment: .leading).fixedSize(horizontal: false, vertical: true)
            Text(clase.map { "Clase \($0 + 1) de \(tema.clases.count)" } ?? "Falta el examen").font(.texto(15, .subheadline))
        }
    }

    private func boton(_ tema: any Tema) -> some View { Button("Continuar") { tienda.continuar(tema) }.buttonStyle(BotonGrande()) }

    private func centrar(_ lector: ScrollViewProxy) {
        let numero = progreso.actual(grado: progreso.grado)?.numero ?? 12
        DispatchQueue.main.async { lector.scrollTo(Mapa.marca(numero), anchor: numero < 2 ? .bottom : .center) }
    }

    private func tocar(_ parada: Parada) {
        switch progreso.estado(parada) {
        case .abierto, .dominado: if let tema = parada.tema { tienda.ruta = [.tema(tema.id)] }
        case .cerrado, .enPreparacion: cerrada = parada
        }
    }

    private func aviso(_ parada: Parada) -> String {
        if progreso.estado(parada) == .enPreparacion { return "Este tema está en preparación." }
        return "Se abre cuando apruebes el examen de «\(Temario.anterior(a: parada)?.nombre ?? "")»."
    }
}

/// El camino se dibuja en un espacio de 852 de ancho y crece con la pantalla.
private struct Mapa: View {
    let paradas: [Parada]
    let progreso: Progreso
    let ancho: CGFloat
    let tocar: (Parada) -> Void

    private static let paso = 250.0, orilla = 185.0, alto = 250.0 * 11 + 365

    /// Con nombre propio: un número suelto se confundía con las rocas y la vista quedaba en otro tema.
    static func marca(_ numero: Int) -> String { "marca-\(numero)" }

    /// Todo lo que cambia entre una roca y otra. `afuera` vale 1 si está a la derecha y −1 a la izquierda.
    private struct Lugar {
        let x: Double, y: Double, afuera: Double, actual: Bool
        /// Mitades de lo que ocupa la roca, para saber de dónde salen y a dónde llegan las flechas.
        var ancho: Double { actual ? 510 : 330 }
        var alto: Double { actual ? 232 : 154 }
    }

    private func lugar(_ i: Int) -> Lugar {
        let actual = progreso.estado(paradas[i]) == .abierto, afuera = i.isMultiple(of: 2) ? -1.0 : 1
        // La roca actual es más ancha: se recorre hacia el centro para no salirse.
        return Lugar(x: 426 + afuera * (actual ? 131 : 203), y: Self.alto - Self.orilla - Double(i) * Self.paso, afuera: afuera, actual: actual)
    }

    var body: some View {
        let k = ancho / 852, lugares = paradas.indices.map(lugar)
        ZStack(alignment: .topLeading) {
            Canvas { gc, _ in
                var c = gc
                c.scaleBy(x: k, y: k)
                fondo(Lienzo(gc: c), lugares)
            }
            .accessibilityHidden(true)
            // Marcas invisibles para poder llevar la vista a cualquier tema.
            VStack(spacing: 0) {
                Color.clear.frame(height: k * (Self.alto - Self.orilla - Self.paso * 11.5))
                ForEach(paradas.reversed(), id: \.numero) { Color.clear.frame(height: Self.paso * k).id(Self.marca($0.numero)) }
            }
            .accessibilityHidden(true)
            ForEach(paradas.indices, id: \.self) { i in
                let l = lugares[i]
                Letrero(parada: paradas[i], estado: progreso.estado(paradas[i]), k: k, corrido: l.actual ? l.afuera * 54 : 0) { tocar(paradas[i]) }
                    .frame(width: l.ancho * k, height: (l.alto + 40) * k)
                    .position(x: l.x * k, y: (l.y + 14) * k)
                if l.actual {
                    GisView(figura: .traje)
                        .frame(width: 166 * k)
                        .scaleEffect(x: l.afuera)
                        .position(x: (l.x - l.afuera * 180) * k, y: (l.y - 51) * k)
                        .allowsHitTesting(false)
                }
            }
        }
        .frame(width: ancho, height: Self.alto * k)
    }

    private func fondo(_ l: Lienzo, _ lugares: [Lugar]) {
        // Las estrellas y los asteroides sueltos caen siempre en el mismo sitio.
        var azar: UInt32 = 7
        func siguiente(_ tope: Double) -> Double {
            azar = azar &* 1_664_525 &+ 1_013_904_223
            return Double(azar >> 8) / Double(1 << 24) * tope
        }
        for _ in 0..<120 {
            let x = siguiente(852), y = siguiente(Self.alto), r = 2 + siguiente(1.2)
            l.elipse(x, y, r, r, .white.opacity(0.3 + siguiente(0.4)))
        }
        for (i, lugar) in lugares.enumerated() {
            let lado = 426 - (lugar.x - 426) * 1.25
            Roca.suelta(l, lado - lugar.afuera * siguiente(110), lugar.y - 30 + siguiente(50), 10 + siguiente(14), giro: -25 + siguiente(12))
            if i < 11 { flecha(l, de: lugar, a: lugares[i + 1]) }
        }
        for (i, lugar) in lugares.enumerated() {
            let estado = progreso.estado(paradas[i]), espejo = !i.isMultiple(of: 2)
            if lugar.actual {
                // La forma está pensada para la derecha, con Gis del lado izquierdo.
                Roca.dibujar(l, 4, x: lugar.x, y: lugar.y, ancho: lugar.ancho, alto: lugar.alto, grueso: 46, marco: 0.93, espejo: !espejo, .rosa)
            } else {
                Roca.dibujar(l, i % 4, x: lugar.x, y: lugar.y, ancho: lugar.ancho, alto: lugar.alto, grueso: 31, espejo: espejo, estado == .dominado ? .arena : .gris)
            }
            if estado == .dominado { palomita(l, lugar.x - 140, lugar.y - 46) }
        }
    }

    private func flecha(_ l: Lienzo, de a: Lugar, a b: Lugar) {
        let hacia = b.afuera
        let x1: Double, y1: Double, x2: Double, y2: Double, cx: Double, cy: Double
        if a.actual {
            (x1, y1) = (a.x + hacia * 56, a.y - 138)
            (x2, y2) = (b.x - hacia * 196, b.y + 34)
            (cx, cy) = (x1 + hacia * 20, y2 + 16)
        } else {
            (x1, y1) = (a.x + hacia * 184, a.y - 38)
            (x2, y2) = (b.x - hacia * 118, b.y + (b.actual ? 168 : 134))
            (cx, cy) = (x2 - hacia * (b.actual ? 14 : 34), y1 - 14)
        }
        l.linea("M\(x1) \(y1)Q\(cx) \(cy) \(x2) \(y2)", .amarillo, 7, guiones: [12, 12], redonda: true)
        l.en(x2, y2, giro: atan2(y2 - cy, x2 - cx) * 180 / .pi) { punta in
            punta.poligono([CGPoint(x: -6, y: -14), CGPoint(x: 20, y: 0), CGPoint(x: -6, y: 14)], .amarillo, borde: 5)
        }
    }

    private func palomita(_ l: Lienzo, _ x: Double, _ y: Double) {
        l.elipse(x, y, 33, 33, .white)
        l.elipse(x, y, 27, 27, .tinta)
        l.linea("M\(x - 12) \(y + 1)l9 9l17-18", .amarillo, 7, redonda: true)
    }
}

/// Lo que dice cada roca. Toda la roca se puede tocar.
private struct Letrero: View {
    let parada: Parada
    let estado: Progreso.EstadoParada
    /// Escala del mapa.
    let k: CGFloat
    /// En la roca actual, el texto se recorre para dejarle lugar a Gis.
    let corrido: Double
    let accion: () -> Void

    /// Sin dejar una «y» sola al final del renglón, a menos que el segundo quede muy largo.
    private var nombre: String {
        let partes = parada.nombre.components(separatedBy: " y ")
        guard partes.count == 2, partes[1].count < 12 else { return parada.nombre }
        return partes.joined(separator: " y\u{A0}")
    }

    var body: some View {
        Button(action: accion) {
            VStack(spacing: 2 * k) {
                if let icono { Image(systemName: icono).font(.system(size: 26 * k, weight: .bold)) }
                Text(nombre)
                    .font(.custom("Fredoka-SemiBold", fixedSize: (estado == .abierto ? 43 : estado == .dominado ? 40 : 37) * k))
                    .lineSpacing(-4 * k)
                    .lineLimit(2)
                    .minimumScaleFactor(0.65)
                    .multilineTextAlignment(.center)
                if estado == .abierto, let id = parada.tema?.id {
                    Canvas { gc, tam in
                        var c = gc
                        c.translateBy(x: tam.width / 2, y: tam.height / 2)
                        c.scaleBy(x: k * 0.88, y: k * 0.88)
                        Ilustracion.tema(id, Lienzo(gc: c))
                    }
                    .frame(width: 262 * k, height: 62 * k)
                }
            }
            .frame(width: (estado == .abierto ? 280 : 246) * k)
            .offset(x: corrido * k, y: (estado == .dominado ? -16 : -22) * k)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .foregroundStyle(Color.tinta)
        .accessibilityLabel("Tema \(parada.numero), \(parada.nombre)")
        .accessibilityValue(["dominado", "abierto", "cerrado", "en preparación"][[.dominado, .abierto, .cerrado, .enPreparacion].firstIndex(of: estado)!])
        .accessibilityIdentifier("parada-\(parada.numero)")
    }

    private var icono: String? {
        switch estado {
        case .cerrado: "lock.fill"
        case .enPreparacion: "hammer.fill"
        case .abierto, .dominado: nil
        }
    }
}
