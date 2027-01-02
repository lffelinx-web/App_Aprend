import SwiftUI

// Lo que se toca en Datos y azar.

/// Botón azul de los experimentos.
private struct BotonAzul: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.titulo(20))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(Color.azul, in: .rect(cornerRadius: 15))
            .opacity(configuration.isPressed ? 0.75 : 1)
    }
}

// MARK: Sacar canicas

/// La bolsa a la izquierda y, a la derecha, una columna por color que crece con cada canica.
struct SacarTactil: View {
    let sorteo: Sorteo
    @Binding var partida: Partida

    private var listo: Bool { partida.estado == .listo }
    private var muchas: Int { sorteo.veces > 12 ? 10 : 3 }

    var body: some View {
        VStack(spacing: 10) {
            Canvas { gc, tam in
                let k = min(tam.width / 350, tam.height / 300)
                var c = gc
                c.translateBy(x: (tam.width - 350 * k) / 2, y: (tam.height - 300 * k) / 2)
                c.scaleBy(x: k, y: k)
                dibujar(Lienzo(gc: c))
            }
            .frame(minHeight: 210, maxHeight: 360)
            .accessibilityElement()
            .accessibilityIdentifier("sorteo")
            .accessibilityLabel("Van \(partida.sacadas) de \(sorteo.veces). " + Canica.allCases.map { "\($0.nombre): \(partida.salidas[$0.rawValue])" }.joined(separator: ", "))
            HStack(spacing: 10) {
                if listo {
                    Button("Sacar otras \(sorteo.veces)") { partida.sacarOtraVez() }
                } else {
                    Button("Sacar 1") { partida.sacar(1) }
                    Button("Sacar \(muchas)") { partida.sacar(muchas) }
                }
            }
            .buttonStyle(BotonAzul())
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .frame(maxHeight: .infinity)
        .sensoryFeedback(.selection, trigger: partida.salidas)
    }

    private func dibujar(_ l: Lienzo) {
        EscenaDatos.bolsa(l, sorteo.bolsa, x: 78, y: 288, ancho: 136, alto: 170, r: 12.5, columnas: 4)
        if let u = partida.ultima {
            EscenaDatos.canica(l, u, 78, 68, 20)
            l.texto("Salió \(Canica(rawValue: u)!.una)", 78, 102, 17)
        }
        l.texto("Van \(partida.sacadas) de \(sorteo.veces)", 256, 14, 19)
        let piso = 256.0, alto = 200.0, tope = max(Double(sorteo.veces) * 0.62, Double(partida.salidas.max() ?? 0)), uno = min(alto / tope, 25)
        for c in Canica.allCases {
            let i = c.rawValue, x = 199 + Double(i) * 57, n = partida.salidas[i], h = Double(n) * uno
            l.rect(x - 24, piso - alto - 6, 48, alto + 6, Color(hex: 0xF3F0F8), radio: 8)
            if sorteo.veces <= 12 {
                for k in 0..<n { EscenaDatos.canica(l, i, x, piso - (Double(k) + 0.5) * uno, uno / 2 - 1) }
            } else if n > 0 {
                l.rect(x - 19, piso - h, 38, h, EscenaDatos.colores[i], radio: 5)
                l.marco(x - 19, piso - h, 38, h, .tinta, 2.5, radio: 5)
            }
            if sorteo.conEsperado {
                let y = piso - Double(sorteo.esperadas[i]) * uno
                l.linea("M\(x - 27) \(y)H\(x + 27)", .azul, 5, redonda: true)
            }
            l.texto("\(n)", x, piso + 15, 22)
            l.texto(c.nombre, x, piso + 35, 13, ancho: 55)
        }
        l.linea("M170 \(piso)H342", .tinta, 3.5, redonda: true)
    }
}

// MARK: Armar la bolsa

/// Se ponen y se quitan canicas de cada color hasta que la bolsa cumpla lo que se pide.
struct MezclarTactil: View {
    @Binding var partida: Partida

    private var listo: Bool { partida.estado == .listo }

    var body: some View {
        VStack(spacing: 10) {
            Canvas { gc, tam in
                let k = min(tam.width / 300, tam.height / 210)
                var c = gc
                c.translateBy(x: (tam.width - 300 * k) / 2, y: (tam.height - 210 * k) / 2)
                c.scaleBy(x: k, y: k)
                EscenaDatos.bolsa(Lienzo(gc: c), partida.bolsa, x: 150, y: 204, ancho: 226, alto: 196, r: 16, columnas: 5)
            }
            .frame(minHeight: 130, maxHeight: 280)
            .accessibilityElement()
            .accessibilityLabel("Bolsa con " + Canica.allCases.map { "\(partida.bolsa[$0.rawValue]) \($0.nombre.lowercased())" }.joined(separator: ", "))
            HStack(spacing: 10) {
                ForEach(Canica.allCases, id: \.self) { color($0) }
            }
            .disabled(listo)
        }
        .foregroundStyle(Color.tinta)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .frame(maxHeight: .infinity)
        .sensoryFeedback(.selection, trigger: partida.bolsa)
    }

    private func color(_ c: Canica) -> some View {
        VStack(spacing: 6) {
            boton("plus", "Poner una \(c.una)", 1, c)
            HStack(spacing: 7) {
                Canvas { gc, tam in EscenaDatos.canica(Lienzo(gc: gc), c.rawValue, tam.width / 2, tam.height / 2, 11) }.frame(width: 24, height: 24)
                Text("\(partida.bolsa[c.rawValue])").font(.titulo(26)).contentTransition(.numericText())
            }
            .accessibilityElement()
            .accessibilityLabel("\(c.nombre): \(partida.bolsa[c.rawValue])")
            boton("minus", "Quitar una \(c.una)", -1, c)
            Text(c.nombre).font(.fuerte(14, .footnote)).lineLimit(1).minimumScaleFactor(0.7).accessibilityHidden(true)
        }
        .frame(maxWidth: .infinity)
    }

    private func boton(_ icono: String, _ nombre: String, _ cuanto: Int, _ c: Canica) -> some View {
        let puede = partida.caben(cuanto, c)
        return Button { partida.meter(cuanto, c) } label: {
            Image(systemName: icono)
                .font(.system(size: 20, weight: .bold))
                .frame(maxWidth: .infinity, minHeight: 44)
                .background(Color.crema, in: .rect(cornerRadius: 14))
                .opacity(puede && !listo ? 1 : 0.35)
        }
        .buttonStyle(.plain)
        .disabled(!puede)
        .accessibilityLabel(nombre)
    }
}

// MARK: Torres

/// Se toca la torre que da un cubo y luego la que lo recibe, hasta que todas midan igual.
struct TorresTactil: View {
    @Binding var partida: Partida

    private var listo: Bool { partida.estado == .listo }
    private var torres: [Int] { partida.torres }

    var body: some View {
        VStack(spacing: 8) {
            Text(listo ? "¡Parejas!" : partida.tomada == nil ? "¿De cuál quitas un cubo?" : "¿En cuál lo pones?")
                .font(.fuerte(17))
                .frame(minHeight: 30)
            GeometryReader { g in
                let n = Double(torres.count), ancho = Double(g.size.width) / n, alto = Double(g.size.height)
                // Cabe la torre más alta que se pueda armar sin achicarse a cada rato.
                let lado = min(ancho * 0.56, (alto - 52) / Double(max(8, torres.max() ?? 0) + 1), 46)
                let piso = alto - 40
                Canvas { gc, tam in
                    let l = Lienzo(gc: gc)
                    for (i, h) in torres.enumerated() {
                        let x = (Double(i) + 0.5) * ancho
                        EscenaDatos.torre(l, h, x: x, y: piso, lado: lado, listo ? .verde.opacity(0.45) : .amarillo, levantado: partida.tomada == i)
                        l.texto("\(h)", x, piso + 22, 24)
                    }
                    l.linea("M8 \(piso)H\(tam.width - 8)", .tinta, 4, redonda: true)
                }
                .accessibilityHidden(true)
                HStack(spacing: 0) {
                    ForEach(torres.indices, id: \.self) { i in
                        Button { partida.tocarTorre(i) } label: {
                            RoundedRectangle(cornerRadius: 16)
                                .fill(partida.tomada == i ? Color.rosa.opacity(0.12) : .white.opacity(0.01))
                                .padding(.horizontal, 3)
                                .contentShape(.rect)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Torre \(i + 1)")
                        .accessibilityValue("\(torres[i]) cubos")
                    }
                }
                .disabled(listo)
            }
            .frame(minHeight: 200, maxHeight: 380)
        }
        .foregroundStyle(Color.tinta)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .frame(maxHeight: .infinity)
        .sensoryFeedback(.selection, trigger: partida.tomada)
    }
}

// MARK: Barras

/// Una gráfica vacía: cada barra se jala hasta el número que tiene abajo.
struct ColumnasTactil: View {
    let columnas: Columnas
    @Binding var partida: Partida

    private var listo: Bool { partida.estado == .listo }

    var body: some View {
        GeometryReader { g in
            let izquierda = 40.0, arriba = 18.0, piso = Double(g.size.height) - 62, uno = (piso - arriba) / Double(columnas.tope)
            let paso = (Double(g.size.width) - izquierda - 8) / Double(columnas.nombres.count), w = min(paso * 0.56, 64)
            Canvas { gc, tam in
                let l = Lienzo(gc: gc)
                for v in 0...columnas.tope {
                    let y = piso - Double(v) * uno
                    if v > 0 { l.linea("M\(izquierda) \(y)H\(tam.width - 8)", .linea, v.isMultiple(of: 2) ? 2 : 1) }
                    if v.isMultiple(of: 2) { l.texto("\(v)", izquierda - 16, y, 18) }
                }
                for (i, n) in partida.torres.enumerated() {
                    let x = izquierda + (Double(i) + 0.5) * paso, y = piso - Double(n) * uno
                    if n > 0 {
                        l.rect(x - w / 2, y, w, piso - y, .amarillo, radio: 5)
                        l.marco(x - w / 2, y, w, piso - y, .tinta, 2.5, radio: 5)
                    }
                    if !listo {
                        l.elipse(x, y, 20, 20, .azul.opacity(0.2))
                        l.elipse(x, y, 13, 13, .white)
                        l.elipse(x, y, 10.5, 10.5, .azul)
                    }
                    l.texto(columnas.nombres[i], x, piso + 20, 18, ancho: paso - 4)
                    l.texto("\(columnas.valores[i])", x, piso + 46, 26)
                }
                l.linea("M\(izquierda) \(arriba - 8)V\(piso)H\(tam.width - 8)", .tinta, 4, redonda: true)
            }
            .accessibilityHidden(true)
            .contentShape(.rect)
            .gesture(DragGesture(minimumDistance: 0).onChanged { v in
                // La barra es la que se tocó al empezar, aunque el dedo se vaya de lado.
                let i = Int(((Double(v.startLocation.x) - izquierda) / paso).rounded(.down))
                partida.levantar(i, a: Int(((piso - Double(v.location.y)) / uno).rounded()))
            }, including: listo ? .subviews : .all)
            .overlay {
                ForEach(columnas.nombres.indices, id: \.self) { i in
                    Color.clear
                        .frame(width: 44, height: 44)
                        .accessibilityElement()
                        .accessibilityLabel("Barra de \(columnas.nombres[i]). Debe llegar a \(columnas.valores[i])")
                        .accessibilityValue("\(partida.torres[i])")
                        .accessibilityAdjustableAction { partida.levantar(i, a: partida.torres[i] + ($0 == .increment ? 1 : -1)) }
                        .allowsHitTesting(false)
                        .position(x: izquierda + (Double(i) + 0.5) * paso, y: piso - Double(partida.torres[i]) * uno)
                }
            }
        }
        .frame(minHeight: 230, maxHeight: 400)
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("columnas")
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .frame(maxHeight: .infinity)
        .sensoryFeedback(.selection, trigger: partida.torres)
    }
}
