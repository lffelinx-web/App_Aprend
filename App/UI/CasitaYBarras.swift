import SwiftUI

// Lo que se toca en Fracciones además de la jarra.

// MARK: Barras de más de un entero

/// Cada barra es un entero. Se llenan pedazos, una barra detrás de otra.
struct BarrasTactil: View {
    let barras: Barras
    /// En el examen no se dice cuánto llevas.
    let examen: Bool
    @Binding var partida: Partida

    private var llenas: Int { partida.llenas }

    var body: some View {
        VStack(spacing: 18) {
            Spacer(minLength: 0)
            ForEach(0..<barras.cuantas, id: \.self) { b in
                HStack(spacing: 0) {
                    ForEach(1...barras.partes, id: \.self) { i in
                        let n = b * barras.partes + i
                        Button { partida.tocarParte(n) } label: {
                            Rectangle()
                                .fill(n <= llenas ? (b < barras.cuantas - 1 ? Color.amarillo : Color(hex: 0xFF8FAB)) : .white)
                                .overlay { Rectangle().strokeBorder(Color.tinta, lineWidth: 2) }
                                .contentShape(.rect)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Pedazo \(i) de la barra \(b + 1)")
                        .accessibilityValue(n <= llenas ? "lleno" : "vacío")
                    }
                }
                .frame(height: barras.cuantas > 2 ? 64 : 84)
                .clipShape(.rect(cornerRadius: 12))
                .overlay { RoundedRectangle(cornerRadius: 12).strokeBorder(Color.tinta, lineWidth: 4) }
            }
            Group {
                if llenas == 0 {
                    Text("Toca los pedazos para llenarlos").font(.fuerte(16))
                } else if !examen {
                    HStack(spacing: 12) {
                        Text("Llevas").font(.fuerte(17))
                        FraccionView(tam: 34) { Text("\(llenas)") } abajo: { Text("\(barras.partes)") }
                    }
                    .accessibilityElement()
                    .accessibilityLabel("Llevas \(llenas)/\(barras.partes)")
                }
            }
            .frame(height: 76)
            Spacer(minLength: 0)
        }
        .foregroundStyle(Color.tinta)
        .padding(.horizontal, 16)
        .sensoryFeedback(.selection, trigger: llenas)
    }
}

// MARK: La casita

/// La división como en la libreta. Se contesta una pregunta a la vez y la cuenta se va escribiendo sola.
struct CasitaTactil: View {
    private static let celda = CGSize(width: 30, height: 33)
    private static let margen: CGFloat = 64

    let casita: Casita
    let teclado: Bool
    @Binding var partida: Partida
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var hechas: Int { partida.hechos }
    private var renglones: [Casita.Renglon] { casita.renglones(hechas) }
    /// El hueco de abajo cuenta como un renglón más.
    private var filas: Int { max(4, 2 + renglones.count + (casita.hueco(hechas)?.arriba == false ? 1 : 0)) }

    var body: some View {
        VStack(spacing: 10) {
            ScrollViewReader { lector in
                ScrollView {
                    cuenta.padding(.vertical, 8).frame(maxWidth: .infinity)
                    Color.clear.frame(height: 1).id("final")
                }
                .scrollBounceBehavior(.basedOnSize)
                // En un teléfono chico la que se desliza es la cuenta, no el teclado.
                .frame(idealHeight: Pantalla.chica ? 90 : nil)
                .onChange(of: hechas) { withAnimation(sinMovimiento ? nil : .default) { lector.scrollTo("final", anchor: .bottom) } }
            }
            if teclado, hechas < casita.preguntas.count {
                Text(casita.preguntas[hechas].texto)
                    .font(.titulo(22))
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(Color(hex: 0xB9DCFF), in: .rect(cornerRadius: 12))
                Teclado(filas: [["1", "2", "3", "4"], ["5", "6", "7", "8"], ["9", "0", Partida.borrar]], alto: 44, partida: $partida)
            }
        }
        .foregroundStyle(Color.tinta)
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
    }

    /// Orilla izquierda de una columna. Después del punto se deja un poco más de espacio.
    private func x(_ columna: Int) -> CGFloat { Self.margen + CGFloat(columna) * Self.celda.width + (columna >= casita.enterosDelNumero ? 10 : 0) }

    private var cuenta: some View {
        let alto = Self.celda.height, ancho = x(casita.columnas) + 30, punto = x(casita.enterosDelNumero) - 11
        let cociente = casita.cociente(hechas), ceros = casita.ceros(hechas), hueco = casita.hueco(hechas)
        return ZStack(alignment: .topLeading) {
            ForEach(cociente.keys.sorted(), id: \.self) { c in cifra(cociente[c]!, x(c), 0, .azul) }
            if ceros > 0 { cifra(".", punto, 0, .azul, ancho: 12) }
            cifra("\(casita.abajo)", x(0) - 50, alto, ancho: 34)
            Path { p in
                p.move(to: CGPoint(x: x(0) - 9, y: alto * 2))
                p.addLine(to: CGPoint(x: x(0) - 9, y: alto - 1))
                p.addLine(to: CGPoint(x: ancho - 16, y: alto - 1))
            }
            .stroke(Color.tinta, style: StrokeStyle(lineWidth: 3.5, lineCap: .round, lineJoin: .round))
            ForEach(Array("\(casita.arriba)".enumerated()), id: \.offset) { i, d in cifra(String(d), x(i), alto) }
            if ceros > 0 {
                cifra(".", punto, alto, ancho: 12)
                ForEach(0..<ceros, id: \.self) { i in cifra("0", x(casita.enterosDelNumero + i), alto, .rosa) }
            }
            ForEach(renglones.indices, id: \.self) { i in renglon(renglones[i], alto * CGFloat(i + 2)) }
            if let hueco { casilla(x(hueco.columna), hueco.arriba ? 0 : alto * CGFloat(renglones.count + 2)) }
        }
        .frame(width: ancho, height: alto * CGFloat(filas), alignment: .topLeading)
        .accessibilityElement()
        .accessibilityLabel("División de \(casita.arriba) entre \(casita.abajo). Arriba va \(casita.escrito(hechas)).")
    }

    private func cifra(_ t: String, _ x: CGFloat, _ y: CGFloat, _ color: Color = .tinta, ancho: CGFloat = CasitaTactil.celda.width) -> some View {
        Text(t)
            .font(.custom("Fredoka-SemiBold", fixedSize: 29))
            .foregroundStyle(color)
            .frame(width: ancho, height: Self.celda.height)
            .offset(x: x, y: y)
    }

    /// Un número escrito de derecha a izquierda, cada cifra en su columna.
    private func renglon(_ r: Casita.Renglon, _ y: CGFloat) -> some View {
        let cifras = Array(r.texto.filter(\.isNumber)), primera = r.columna - cifras.count + 1
        return ZStack(alignment: .topLeading) {
            ForEach(cifras.indices, id: \.self) { i in cifra(String(cifras[i]), x(primera + i), y) }
            if r.raya {
                cifra("−", x(primera) - 24, y, ancho: 24)
                Capsule().fill(Color.tinta).frame(width: x(r.columna) + Self.celda.width - x(primera) + 26, height: 3).offset(x: x(primera) - 24, y: y + Self.celda.height - 2)
            }
        }
    }

    private func casilla(_ x: CGFloat, _ y: CGFloat) -> some View {
        let casi = partida.estado == .casi
        return Text(partida.escrito.isEmpty ? " " : partida.escrito)
            .font(.custom("Fredoka-SemiBold", fixedSize: 27))
            .lineLimit(1)
            .minimumScaleFactor(0.5)
            .frame(width: Self.celda.width + 4, height: Self.celda.height - 1)
            .background(casi ? Color(hex: 0xFFC9D6) : .white, in: .rect(cornerRadius: 8))
            .overlay { RoundedRectangle(cornerRadius: 8).strokeBorder(casi ? Color.rosa : .azul, lineWidth: 3) }
            .offset(x: x - 2, y: y)
    }
}

// MARK: Teclado

/// Teclado propio: más grande que el del teléfono y sin tapar el ejercicio.
struct Teclado: View {
    let filas: [[String]]
    var alto: CGFloat = 48
    var entre: CGFloat = 8
    @Binding var partida: Partida

    var body: some View {
        VStack(spacing: entre) {
            ForEach(filas, id: \.self) { fila in
                HStack(spacing: 8) {
                    ForEach(fila, id: \.self) { t in
                        if t.isEmpty { Color.clear.frame(height: alto) } else { tecla(t) }
                    }
                }
            }
        }
    }

    private func tecla(_ t: String) -> some View {
        Button { partida.tecla(t) } label: {
            Group { if t == Partida.borrar { Image(systemName: "delete.left.fill").font(.system(size: 20, weight: .bold)) } else { Text(t).font(.titulo(27)) } }
                .foregroundStyle(Color.tinta)
                .frame(maxWidth: .infinity, minHeight: alto)
                .background(Color.crema, in: .rect(cornerRadius: 13))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(t == Partida.borrar ? "Borrar" : t == "−" ? "Signo menos" : t == "." ? "Punto" : t)
    }
}
