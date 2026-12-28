import SwiftUI

/// Un ejercicio de la clase. La instrucción va arriba, se toca el dibujo y Gis acompaña abajo.
struct EjercicioView: View {
    enum Estado: Equatable { case jugando, casi, listo }

    let leccion: Leccion
    let indice: Int
    let salir: () -> Void
    let verClase: () -> Void
    let seguir: () -> Void
    @State private var estado = Estado.jugando
    /// Pisos que se han movido en el elevador.
    @State private var piezas = 0
    /// Números ya colocados, o pares ya resueltos.
    @State private var hechos = 0
    /// La instrucción se ve primero; lo demás aparece un instante después.
    @State private var leida = false
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var ejercicio: Ejercicio { leccion.ejercicios[indice] }

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                BotonBarra(icono: "xmark", nombre: "Salir de la clase", accion: salir)
                Text("Ejercicio \(indice + 1) de \(leccion.ejercicios.count)").font(.fuerte(16))
                Spacer()
                Button(action: verClase) { Label("Ver la clase", systemImage: "play.rectangle.fill").font(.fuerte(15, .subheadline)).frame(minHeight: 44) }
                    .foregroundStyle(Color.tinta)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 6)
            .background(Color.amarillo.ignoresSafeArea(edges: .top))
            InstruccionView(ejercicio: ejercicio)
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .background(Color(hex: 0x7FD0F5))
            Group {
                contenido
                pie
            }
            .opacity(leida ? 1 : 0)
        }
        .background(Color.white.ignoresSafeArea())
        .onAppear {
            if sinMovimiento || Pruebas.activas { leida = true } else { withAnimation(.easeOut(duration: 0.4).delay(0.5)) { leida = true } }
        }
        .sensoryFeedback(trigger: estado) { _, nuevo in nuevo == .listo ? .success : nuevo == .casi ? .warning : nil }
    }

    @ViewBuilder
    private var contenido: some View {
        switch ejercicio.tipo {
        case let .elevador(inicio, meta, rango, sube, marca):
            ElevadorTactil(inicio: inicio, meta: marca ? meta : nil, rango: rango, sube: sube, piezas: $piezas)
                .onChange(of: piezas) { _, n in
                    let piso = inicio + (sube ? n : -n)
                    if marca { estado = piso == meta ? .listo : (piso > meta) == sube && piso != meta ? .casi : .jugando } else { estado = .jugando }
                }
        case .ordenar(let numeros):
            OrdenarTactil(numeros: numeros, hechos: hechos, ayuda: estado == .casi, apunte: leccion.apunte) { n in
                guard n == numeros.sorted()[hechos] else { return estado = .casi }
                hechos += 1
                estado = hechos == numeros.count ? .listo : .jugando
            }
        case .comparar(let pares):
            CompararTactil(pares: pares, hechos: hechos, ayuda: estado == .casi, apunte: leccion.apunte) { signo in
                let (a, b) = pares[hechos]
                guard signo == (a < b ? "<" : a > b ? ">" : "=") else { return estado = .casi }
                hechos += 1
                estado = hechos == pares.count ? .listo : .jugando
            }
        }
    }

    private var mensaje: String {
        switch estado {
        case .jugando: ejercicio.guia
        case .casi: ejercicio.casi
        case .listo: ejercicio.bien
        }
    }

    private var pie: some View {
        VStack(spacing: 10) {
            HStack(spacing: 10) {
                GisView(cara: estado == .listo ? .risa : .anima, pose: estado == .listo ? .arriba : .baja).frame(width: 88)
                Text(mensaje)
                    .font(.fuerte(17))
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(minHeight: 88)
            if case let .elevador(inicio, meta, _, sube, false) = ejercicio.tipo, estado != .listo {
                Button("Comprobar") { estado = inicio + (sube ? piezas : -piezas) == meta ? .listo : .casi }.buttonStyle(BotonGrande())
            } else {
                Button("Seguir", action: seguir)
                    .buttonStyle(BotonGrande())
                    .disabled(estado != .listo)
                    .opacity(estado == .listo ? 1 : 0.35)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }
}

/// La instrucción, en una tarjeta. Los números llevan el mismo aspecto que su lugar en el dibujo:
/// rosa para la salida y borde punteado para la llegada, si está marcada.
private struct InstruccionView: View {
    private enum Papel { case texto, salida, llegada }

    let ejercicio: Ejercicio

    private var palabras: [(texto: String, papel: Papel)] {
        var pendientes: [(String, Papel)] = []
        if case let .elevador(inicio, meta, _, _, marca) = ejercicio.tipo {
            pendientes.append((num(inicio), .salida))
            if marca { pendientes.append((num(meta), .llegada)) }
        }
        return ejercicio.instruccion.split(separator: " ").map { palabra in
            guard let i = pendientes.firstIndex(where: { $0.0 == palabra }) else { return (String(palabra), .texto) }
            return (String(palabra), pendientes.remove(at: i).1)
        }
    }

    var body: some View {
        RenglonesLayout(espacio: 7, entreRenglones: 4) {
            ForEach(Array(palabras.enumerated()), id: \.offset) { _, palabra in
                switch palabra.papel {
                case .texto: Text(palabra.texto)
                case .salida: ficha(palabra.texto).background(Color(hex: 0xFFB9CF), in: .rect(cornerRadius: 9))
                    .overlay { RoundedRectangle(cornerRadius: 9).strokeBorder(Color(hex: 0xE0336D), lineWidth: 3) }
                case .llegada: ficha(palabra.texto).foregroundStyle(.white).background(Color.tinta, in: .rect(cornerRadius: 9))
                    .overlay { RoundedRectangle(cornerRadius: 9).strokeBorder(Color.amarillo, style: StrokeStyle(lineWidth: 3, dash: [6, 4])) }
                }
            }
        }
        .font(.titulo(27, .title))
        .foregroundStyle(Color.tinta)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16)
        .padding(.vertical, 13)
        .background(.white, in: .rect(cornerRadius: 18))
        .shadow(color: .tinta.opacity(0.22), radius: 5, y: 3)
        .accessibilityElement()
        .accessibilityLabel(ejercicio.instruccion)
        .accessibilityAddTraits(.isHeader)
    }

    private func ficha(_ t: String) -> some View { Text(t).padding(.horizontal, 10).padding(.vertical, 1) }
}

/// Acomoda palabras y fichas en renglones, como un párrafo.
private struct RenglonesLayout: Layout {
    let espacio: CGFloat
    let entreRenglones: CGFloat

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
            if x > 0, x + t.width > ancho { cerrar() }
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

/// El elevador en grande: cada toque pone un globo o una pesa.
private struct ElevadorTactil: View {
    let inicio: Int
    let meta: Int?
    let rango: ClosedRange<Int>
    let sube: Bool
    @Binding var piezas: Int
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var piso: Int { inicio + (sube ? piezas : -piezas) }
    private var palabra: String { sube ? "globo" : "pesa" }

    var body: some View {
        GeometryReader { g in
            let p = g.size.height / CGFloat(rango.count)
            let y = { (k: Int) in CGFloat(rango.upperBound - k) * p }
            ZStack(alignment: .topLeading) {
                Color(hex: 0x7FD0F5)
                Color(hex: 0xA5623D).padding(.top, y(-1))
                Color(hex: 0x5FA845).frame(height: 7).offset(y: y(-1) - 4)
                edificio(p, y)
                VStack(spacing: 12) {
                    tarjeta
                    puestas.frame(maxHeight: .infinity, alignment: .top)
                    bandeja
                }
                .padding(.vertical, 14)
                .padding(.trailing, 14)
                .padding(.leading, 194)
            }
            .frame(width: g.size.width, height: g.size.height, alignment: .topLeading)
        }
        .clipped()
    }

    private func edificio(_ p: CGFloat, _ y: @escaping (Int) -> CGFloat) -> some View {
        ZStack(alignment: .topLeading) {
            ForEach(Array(rango), id: \.self) { k in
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
            if let meta {
                RoundedRectangle(cornerRadius: 8)
                    .strokeBorder(Color.amarillo, style: StrokeStyle(lineWidth: 3, dash: [8, 5]))
                    .frame(width: 84, height: p - 4)
                    .offset(x: 60, y: y(meta) + 2)
            }
            Color(hex: 0xB9B7C6).frame(width: 3, height: max(0, y(piso) + 4)).offset(x: 100)
            HStack(spacing: 5) {
                Color(hex: 0xFFD9E5).clipShape(.rect(cornerRadius: 3))
                Color(hex: 0xFFB9CF).clipShape(.rect(cornerRadius: 3))
            }
            .padding(5)
            .frame(width: 80, height: p - 8)
            .background(Color(hex: 0xE0336D), in: .rect(cornerRadius: 7))
            .offset(x: 62, y: y(piso) + 4)
        }
        .frame(width: 164, alignment: .topLeading)
        .offset(x: 16)
        .animation(sinMovimiento ? nil : .easeInOut(duration: 0.45), value: piso)
        .accessibilityElement()
        .accessibilityLabel("Elevador en el piso \(num(piso))" + (meta.map { ". Meta: \(num($0))" } ?? ""))
    }

    private var tarjeta: some View {
        VStack(spacing: 2) {
            Text(sube && piezas > 0 ? "Así se escribe" : "Vas en el piso").font(.fuerte(14, .footnote))
            Text(sube && piezas > 0 ? "\(num(inicio)) + \(piezas) = \(num(piso))" : num(piso))
                .font(.titulo(28))
                .lineLimit(1)
                .minimumScaleFactor(0.5)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .padding(.horizontal, 8)
        .background(.white, in: .rect(cornerRadius: 16))
        .accessibilityElement(children: .combine)
    }

    /// Las piezas ya puestas. Tocarlas quita una.
    private var puestas: some View {
        Button { piezas -= 1 } label: {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 2), count: 4), spacing: 4) {
                ForEach(0..<piezas, id: \.self) { _ in PiezaView(sube: sube).frame(width: 30, height: 42) }
            }
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .top)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .disabled(piezas == 0)
        .accessibilityLabel("Quitar \(sube ? "un globo" : "una pesa")")
        .accessibilityValue("\(plural(piezas, palabra)) puestas")
        .accessibilityHidden(piezas == 0)
    }

    private var bandeja: some View {
        let cabe = rango.contains(piso + (sube ? 1 : -1))
        return Button { piezas += 1 } label: {
            VStack(spacing: 6) {
                Text(sube ? "Toca un globo para subir un piso" : "Toca una pesa para bajar un piso")
                    .font(.fuerte(15, .subheadline))
                    .multilineTextAlignment(.center)
                PiezaView(sube: sube).frame(width: 56, height: 78)
            }
            .frame(maxWidth: .infinity)
            .padding(10)
            .background(Color.crema, in: .rect(cornerRadius: 18))
            .overlay(alignment: .bottomTrailing) { if piezas == 0 { Mano().padding(.trailing, 12).padding(.bottom, 4) } }
            .opacity(cabe ? 1 : 0.5)
        }
        .buttonStyle(.plain)
        .disabled(!cabe)
        .accessibilityLabel("Poner \(sube ? "un globo" : "una pesa")")
        .sensoryFeedback(.selection, trigger: piezas)
    }
}

/// Un globo o una pesa.
private struct PiezaView: View {
    let sube: Bool

    var body: some View {
        Canvas { gc, tam in
            var c = gc
            c.scaleBy(x: tam.width / 40, y: tam.width / 40)
            c.translateBy(x: 20, y: 22)
            if sube { EscenaSignos.globo(Lienzo(gc: c)) } else { EscenaSignos.pesa(Lienzo(gc: c)) }
        }
        .accessibilityHidden(true)
    }
}

/// La mano que enseña dónde tocar la primera vez.
private struct Mano: View {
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

/// Tocar los números del menor al mayor.
private struct OrdenarTactil: View {
    let numeros: [Int]
    let hechos: Int
    let ayuda: Bool
    let apunte: Apunte
    let tocar: (Int) -> Void

    var body: some View {
        let orden = numeros.sorted()
        VStack(spacing: 18) {
            Spacer(minLength: 0)
            VStack(spacing: 8) {
                HStack(spacing: 8) {
                    ForEach(orden.indices, id: \.self) { i in
                        Text(i < hechos ? num(orden[i]) : " ")
                            .font(.titulo(30))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity, minHeight: 72)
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
                    Button { tocar(n) } label: {
                        Text(num(n))
                            .font(.titulo(32))
                            .foregroundStyle(Color.tinta)
                            .frame(maxWidth: .infinity, minHeight: 84)
                            .background(Color.crema, in: .rect(cornerRadius: 18))
                    }
                    .buttonStyle(.plain)
                    .disabled(puesto)
                    .opacity(puesto ? 0.15 : 1)
                }
            }
            if ayuda { PizarronView(trazos: apunte.trazos, descripcion: apunte.descripcion, ancho: 334, alto: 138, animado: false).frame(maxWidth: 360) }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
    }
}

/// Elegir el signo entre dos números, ya sin dibujo.
private struct CompararTactil: View {
    let pares: [(Int, Int)]
    let hechos: Int
    let ayuda: Bool
    let apunte: Apunte
    let elegir: (String) -> Void

    var body: some View {
        VStack(spacing: 18) {
            Spacer(minLength: 0)
            ForEach(pares.indices, id: \.self) { i in
                let (a, b) = pares[i]
                if i <= hechos {
                    HStack(spacing: 14) {
                        Text(num(a)).frame(maxWidth: .infinity, alignment: .trailing)
                        Text(i < hechos ? (a < b ? "<" : a > b ? ">" : "=") : "?")
                            .foregroundStyle(i < hechos ? .white : Color.azul)
                            .frame(width: 64, height: 58)
                            .background(i < hechos ? Color.azul : .clear, in: .rect(cornerRadius: 14))
                            .overlay { if i == hechos { RoundedRectangle(cornerRadius: 14).strokeBorder(Color.azul, style: StrokeStyle(lineWidth: 3, dash: [8, 6])) } }
                        Text(num(b)).frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .font(.titulo(i == hechos ? 46 : 34, .largeTitle))
                    .accessibilityElement(children: .combine)
                }
            }
            if ayuda { PizarronView(trazos: apunte.trazos, descripcion: apunte.descripcion, ancho: 334, alto: 138, animado: false).frame(maxWidth: 360) }
            Spacer(minLength: 0)
            HStack(spacing: 10) {
                ForEach([("<", "menor que"), (">", "mayor que"), ("=", "igual a")], id: \.0) { signo, nombre in
                    Button { elegir(signo) } label: {
                        VStack(spacing: 0) {
                            Text(signo).font(.titulo(36))
                            Text(nombre).font(.fuerte(14, .footnote))
                        }
                        .foregroundStyle(Color.tinta)
                        .frame(maxWidth: .infinity, minHeight: 80)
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
