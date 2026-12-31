import SwiftUI

/// Una hoja para trazar con compás y regla.
/// Compás: se jala desde un punto para abrirlo; después, con un toque se clava en otro sin cambiar la abertura.
/// Regla: se jala de un punto a otro, o se tocan los dos.
struct ConstruirTactil: View {
    private enum Util { case compas, regla }
    private struct Jalon { let desde: Lugar; var hasta: Lugar; var pegado: Bool; var movido: Bool }

    let construccion: Construccion
    @Binding var partida: Partida
    @State private var util = Util.compas
    @State private var jalon: Jalon?
    /// El primer punto, cuando se trabaja con toques.
    @State private var elegido: Lugar?
    /// Cuánto lleva dibujado el último trazo.
    @State private var avance = 1.0
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var listo: Bool { partida.estado == .listo }

    var body: some View {
        let mesa = partida.mesa ?? construccion.mesa([])
        VStack(spacing: 10) {
            GeometryReader { g in
                let k = min(g.size.width / Lugar.ancho, g.size.height / Lugar.alto)
                hoja(mesa, k)
                    .frame(width: Lugar.ancho * k, height: Lugar.alto * k)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            if !listo { herramientas }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .onChange(of: partida.trazos.count) { antes, ahora in
            elegido = nil
            guard ahora > antes, !sinMovimiento, !Pruebas.quietas else { return avance = 1 }
            avance = 0
            Task { withAnimation(.easeInOut(duration: 0.5)) { avance = 1 } }
        }
        .sensoryFeedback(.selection, trigger: partida.trazos.count)
    }

    // MARK: La hoja

    private func hoja(_ mesa: Mesa, _ k: Double) -> some View {
        HojaDibujo(construccion: construccion, mesa: mesa, acciones: partida.trazos, chueco: partida.chueco, listo: listo, avance: avance,
                   abriendo: util == .compas ? jalon.flatMap { $0.movido ? ($0.desde, $0.hasta) : nil } : nil,
                   uniendo: util == .regla ? jalon.flatMap { $0.movido ? ($0.desde, $0.hasta) : nil } : nil,
                   marcado: jalon?.desde ?? elegido, conCompas: util == .compas)
            .background(Color(hex: 0xFFFDF5), in: .rect(cornerRadius: 16))
            .overlay { RoundedRectangle(cornerRadius: 16).strokeBorder(Color.linea, lineWidth: 2) }
            .contentShape(.rect)
            .gesture(DragGesture(minimumDistance: 0).onChanged { mover($0, mesa, k) }.onEnded { _ in soltar(mesa) }, including: listo ? .subviews : .all)
            .overlay { puntosParaVoiceOver(mesa, k) }
            .accessibilityElement(children: .contain)
            .accessibilityLabel("Hoja con \(construccion.puntos.map { "el punto \($0.nombre)" }.joined(separator: ", "))")
    }

    private func mover(_ v: DragGesture.Value, _ mesa: Mesa, _ k: Double) {
        let dedo = Lugar(v.location.x / k, v.location.y / k)
        if jalon == nil {
            guard let p = mesa.punto(cerca: Lugar(v.startLocation.x / k, v.startLocation.y / k), a: 30 / k) else { return }
            jalon = Jalon(desde: p, hasta: p, pegado: true, movido: false)
        }
        guard var j = jalon else { return }
        if hypot(v.translation.width, v.translation.height) > 14 { j.movido = true }
        let iman = mesa.punto(cerca: dedo, a: 18 / k).flatMap { $0 == j.desde ? nil : $0 }
        (j.hasta, j.pegado) = (iman ?? dedo, iman != nil)
        jalon = j
    }

    private func soltar(_ mesa: Mesa) {
        guard let j = jalon else { return }
        jalon = nil
        guard j.movido else { return tocar(j.desde, mesa) }
        switch util {
        case .compas: if j.desde.distancia(a: j.hasta) > 14 { partida.trazar(.abrir(j.desde, hasta: j.hasta)) }
        case .regla: if j.pegado, j.desde != j.hasta { partida.trazar(.unir(j.desde, j.hasta)) }
        }
    }

    private func tocar(_ p: Lugar, _ mesa: Mesa) {
        if let primero = elegido {
            elegido = nil
            guard primero != p else { return }
            partida.trazar(util == .regla ? .unir(primero, p) : .abrir(primero, hasta: p))
        } else if util == .compas, mesa.abertura != nil {
            partida.trazar(.clavar(p))
        } else {
            elegido = p
        }
    }

    /// Con VoiceOver no se jala: cada punto es un botón.
    private func puntosParaVoiceOver(_ mesa: Mesa, _ k: Double) -> some View {
        ForEach(Array(mesa.puntos.enumerated()), id: \.offset) { i, p in
            Color.clear
                .frame(width: 30, height: 30)
                .accessibilityElement()
                .accessibilityLabel(construccion.puntos.first { $0.lugar == p }.map { "Punto \($0.nombre)" } ?? "Cruce \(i + 1 - construccion.puntos.count)")
                .accessibilityAddTraits(elegido == p ? [.isButton, .isSelected] : .isButton)
                .accessibilityAction { tocar(p, mesa) }
                .accessibilityAction(named: "Abrir el compás desde aquí") { elegido = p }
                .position(x: p.x * k, y: p.y * k)
        }
        .allowsHitTesting(false)
    }

    // MARK: Herramientas

    private var herramientas: some View {
        HStack(spacing: 8) {
            boton("Compás", .compas) { DibujoUtil.compas($0) }
            boton("Regla", .regla) { DibujoUtil.regla($0) }
            Button { partida.deshacer() } label: {
                Image(systemName: "arrow.uturn.backward")
                    .font(.system(size: 19, weight: .bold))
                    .foregroundStyle(Color.tinta)
                    .frame(width: 58, height: 52)
                    .background(Color.crema, in: .rect(cornerRadius: 14))
            }
            .buttonStyle(.plain)
            .disabled(partida.trazos.isEmpty)
            .opacity(partida.trazos.isEmpty ? 0.4 : 1)
            .accessibilityLabel("Deshacer")
        }
    }

    private func boton(_ nombre: String, _ u: Util, _ dibujo: @escaping (Lienzo) -> Void) -> some View {
        let activo = util == u
        return Button {
            util = u
            elegido = nil
        } label: {
            HStack(spacing: 8) {
                Canvas { gc, _ in dibujo(Lienzo(gc: gc)) }.frame(width: 30, height: 30)
                Text(nombre).font(.fuerte(17))
            }
            .foregroundStyle(Color.tinta)
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(activo ? Color.amarillo : .crema, in: .rect(cornerRadius: 14))
            .overlay { RoundedRectangle(cornerRadius: 14).strokeBorder(activo ? Color.tinta : .clear, lineWidth: 3) }
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(activo ? .isSelected : [])
    }
}

/// Los dibujos de los botones, en un cuadro de 30.
private enum DibujoUtil {
    static func compas(_ l: Lienzo) {
        l.linea("M15 6L6 27M15 6L22 21", .tinta, 3.5, redonda: true)
        l.linea("M22 21L24.5 27", .rosa, 3.5, redonda: true)
        l.elipse(15, 5, 4, 4, .tinta)
    }

    static func regla(_ l: Lienzo) {
        l.en(15, 15, giro: -35) { b in
            b.rect(-15, -5.5, 30, 11, .white, radio: 2)
            b.marco(-15, -5.5, 30, 11, .tinta, 2.5, radio: 2)
            for i in -2...2 { b.linea("M\(i * 5)-5V\(i % 2 == 0 ? 0 : -2)", .tinta, 1.8) }
        }
    }
}

private struct HojaDibujo: View, Animatable {
    let construccion: Construccion
    let mesa: Mesa
    let acciones: [Construccion.Accion]
    let chueco: Bool
    let listo: Bool
    var avance: Double
    let abriendo: (Lugar, Lugar)?
    let uniendo: (Lugar, Lugar)?
    let marcado: Lugar?
    let conCompas: Bool

    private static let tintaDelCompas = Color.violeta

    var animatableData: Double {
        get { avance }
        set { avance = newValue }
    }

    var body: some View {
        Canvas { gc, tam in
            var c = gc
            c.scaleBy(x: tam.width / Lugar.ancho, y: tam.width / Lugar.ancho)
            c.clip(to: Path(roundedRect: CGRect(x: 0, y: 0, width: Lugar.ancho, height: Lugar.alto), cornerRadius: 14))
            dibujar(Lienzo(gc: c))
        }
        .accessibilityHidden(true)
    }

    private func punto(_ p: Lugar) -> CGPoint { CGPoint(x: p.x, y: p.y) }

    private func raya(_ l: Lienzo, _ a: Lugar, _ b: Lugar, _ color: Color, _ ancho: CGFloat, guiones: [CGFloat] = [], hasta: Double = 1) {
        l.gc.stroke(Path { p in
            p.move(to: punto(a))
            p.addLine(to: punto(b))
        }.trimmedPath(from: 0, to: hasta), with: .color(color), style: StrokeStyle(lineWidth: ancho, lineCap: .round, dash: guiones))
    }

    private func dibujar(_ l: Lienzo) {
        for (i, c) in mesa.circulos.enumerated() {
            let ultimo = i == mesa.circulos.count - 1, nuevo = ultimo && !terminaConRegla
            let vuelta = Path { p in p.addArc(center: punto(c.centro), radius: c.radio, startAngle: .degrees(-90), endAngle: .degrees(270), clockwise: false) }
            let logrado = ultimo && listo && construccion.resaltaCirculo
            let color: Color = logrado ? .rosa : Self.tintaDelCompas.opacity(listo ? 0.28 : ultimo ? 1 : 0.5)
            l.gc.stroke(vuelta.trimmedPath(from: 0, to: nuevo ? avance : 1), with: .color(color), lineWidth: logrado ? 5 : 2.5)
        }
        for r in construccion.rayas {
            let (a, b) = r.dibujada
            raya(l, a, b, .tinta, 5)
        }
        for (i, r) in mesa.unidas.enumerated() {
            let (a, b) = r.dibujada, ultima = i == mesa.unidas.count - 1
            raya(l, a, b, ultima && chueco ? Color(hex: 0xFF8FAB) : .rosa, 5, guiones: ultima && chueco ? [9, 9] : [], hasta: ultima ? avance : 1)
        }
        if listo, let (v, giro) = construccion.recto {
            let a = v.a(17, giro), b = a.a(17, giro + 90), c = v.a(17, giro + 90)
            l.gc.stroke(Path { p in p.addLines([a, b, c].map(punto)) }, with: .color(.azul), style: StrokeStyle(lineWidth: 3.5, lineJoin: .round))
        }
        if let (a, b) = abriendo {
            let r = a.distancia(a: b)
            l.gc.stroke(Path(ellipseIn: CGRect(x: a.x - r, y: a.y - r, width: 2 * r, height: 2 * r)), with: .color(Self.tintaDelCompas), style: StrokeStyle(lineWidth: 2.5, lineCap: .round, dash: [1, 7]))
        }
        if let (a, b) = uniendo { raya(l, a, b, .rosa.opacity(0.6), 5) }
        puntos(l)
        compas(l)
    }

    private var terminaConRegla: Bool { if case .unir = acciones.last { true } else { false } }

    private func puntos(_ l: Lienzo) {
        let dados = construccion.puntos.map(\.lugar)
        if !listo {
            for p in mesa.puntos where !dados.contains(p) {
                l.elipse(p.x, p.y, 6.5, 6.5, .tinta)
                l.elipse(p.x, p.y, 4, 4, .white)
            }
        }
        for n in construccion.puntos + (listo ? construccion.alFinal : []) {
            l.elipse(n.lugar.x, n.lugar.y, 8.5, 8.5, .tinta)
            l.elipse(n.lugar.x, n.lugar.y, 5.5, 5.5, dados.contains(n.lugar) ? .amarillo : .rosa)
            let q = letrero(n.lugar)
            l.texto(n.nombre, q.x, q.y, 22)
        }
        if let m = marcado { l.aro(m.x, m.y, 15, .azul, 3.5) }
    }

    /// El nombre va del lado donde no estorba ninguna raya.
    private func letrero(_ p: Lugar) -> Lugar {
        let rayas = construccion.rayas + (listo ? mesa.unidas : [])
        func libre(_ q: Lugar) -> Double {
            var menor = 99.0
            for otro in construccion.puntos where otro.lugar != p { menor = min(menor, otro.lugar.distancia(a: q) - 8) }
            // Ni encima del cuadrito de ángulo recto.
            if listo, let (v, giro) = construccion.recto { menor = min(menor, v.a(14, giro + 45).distancia(a: q) - 6) }
            for r in rayas {
                // Una raya que termina antes no estorba.
                let (a, b) = r.dibujada, largo = a.distancia(a: b)
                let t: Double = ((q.x - a.x) * (b.x - a.x) + (q.y - a.y) * (b.y - a.y)) / (largo * largo)
                menor = min(menor, a.hacia(b, min(1, max(0, t))).distancia(a: q))
            }
            return menor
        }
        let lugares = stride(from: 90.0, to: 450, by: 45).map { p.a(23, $0) }.filter { (12...Lugar.ancho - 12).contains($0.x) && (14...Lugar.alto - 14).contains($0.y) }
        return lugares.reduce(lugares.first ?? p) { libre($1) > libre($0) + 1 ? $1 : $0 }
    }

    /// El compás se ve donde se está usando.
    private func compas(_ l: Lienzo) {
        guard conCompas, !listo else { return }
        let clavo: Lugar, lapiz: Lugar
        if let (a, b) = abriendo {
            (clavo, lapiz) = (a, b)
        } else if marcado == nil, let c = mesa.clavado, let r = mesa.abertura {
            clavo = c
            if case let .abrir(_, hasta) = acciones.last { lapiz = hasta } else { lapiz = c.a(r, c.x + r < Lugar.ancho - 6 ? 0 : 180) }
        } else { return }
        let largo = clavo.distancia(a: lapiz), m = clavo.hacia(lapiz, 0.5)
        guard largo > 6 else { return }
        // La bisagra queda arriba, para que la mano no la tape.
        let lado = lapiz.x >= clavo.x ? 1.0 : -1.0, paso = 62 * lado / largo
        let b = Lugar(m.x + (lapiz.y - clavo.y) * paso, m.y - (lapiz.x - clavo.x) * paso)
        let gris = Color(hex: 0x8C93A8)
        raya(l, b, clavo, gris, 6)
        raya(l, b, b.hacia(lapiz, 0.8), gris, 6)
        raya(l, b.hacia(lapiz, 0.8), lapiz, Self.tintaDelCompas, 6)
        l.elipse(b.x, b.y, 9, 9, .tinta)
        l.elipse(b.x, b.y, 3.5, 3.5, .amarillo)
    }
}
