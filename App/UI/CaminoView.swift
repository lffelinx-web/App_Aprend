import SwiftUI

/// Pantalla principal: los 12 temas del grado, con una barrera entre cada uno.
struct CaminoView: View {
    @Environment(Tienda.self) private var tienda
    @State private var cerrada: Parada?

    private var progreso: Progreso { tienda.progreso }

    var body: some View {
        GeometryReader { g in
            ScrollViewReader { lector in
                ScrollView {
                    Mapa(paradas: Temario.grados[progreso.grado - 1], progreso: progreso, ancho: g.size.width, tocar: tocar)
                }
                .scrollBounceBehavior(.basedOnSize)
                .defaultScrollAnchor(.bottom)
                .onAppear { centrar(lector) }
                .onChange(of: progreso.grado) { centrar(lector) }
            }
        }
        .background(Color.azul)
        .safeAreaInset(edge: .top, spacing: 0) { cabecera }
        .safeAreaInset(edge: .bottom, spacing: 0) { continuar }
        .toolbar(.hidden, for: .navigationBar)
        .toolbarBackground(.white, for: .tabBar)
        .toolbarBackground(.visible, for: .tabBar)
        .alert(cerrada?.nombre ?? "", isPresented: .init(get: { cerrada != nil }, set: { if !$0 { cerrada = nil } }), presenting: cerrada) { _ in
            Button("Entendido", role: .cancel) {}
        } message: { parada in
            Text(aviso(parada))
        }
    }

    private var cabecera: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Tu camino").font(.titulo(32, .largeTitle)).accessibilityAddTraits(.isHeader)
                Text("\(progreso.dominados(grado: progreso.grado)) de 12 dominados").font(.texto(15, .subheadline))
            }
            Spacer()
            HStack(spacing: 6) {
                ForEach(1...3, id: \.self) { grado in
                    let elegido = grado == progreso.grado
                    Button { tienda.progreso.grado = grado } label: {
                        Text("\(grado).º")
                            .font(.titulo(17, .headline))
                            .foregroundStyle(elegido ? .white : Color.tinta)
                            .frame(width: 48, height: 44)
                            .background(elegido ? Color.tinta : .crema, in: .rect(cornerRadius: 12))
                    }
                    .accessibilityLabel("\(grado).º de secundaria")
                    .accessibilityAddTraits(elegido ? .isSelected : [])
                }
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(Color.amarillo.ignoresSafeArea(edges: .top))
    }

    @ViewBuilder
    private var continuar: some View {
        VStack(alignment: .leading, spacing: 10) {
            if let parada = progreso.actual(grado: progreso.grado), let tema = parada.tema {
                let mision = progreso.siguienteMision(tema)
                Text(mision.map { "Tema \(parada.numero), misión \($0 + 1) de \(tema.misiones.count)" } ?? "Tema \(parada.numero), misiones terminadas")
                    .font(.texto(15, .subheadline))
                Text(mision.map { tema.misiones[$0].titulo } ?? "Falta el examen").font(.titulo(24))
                Button("Continuar") {
                    tienda.ruta = [.tema(tema.id), mision.map { .mision(tema.id, $0) } ?? .examen(tema.id)]
                }
                .buttonStyle(BotonGrande())
            } else {
                Text("Más temas en preparación").font(.titulo(22))
                Text(progreso.dominados(grado: progreso.grado) > 0 ? "Vas al corriente. Mientras tanto, repasa en tu cuaderno." : "Este grado todavía no tiene temas listos.")
                    .font(.texto(15, .subheadline))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(.white)
    }

    private func centrar(_ lector: ScrollViewProxy) {
        let numero = progreso.actual(grado: progreso.grado)?.numero ?? 12
        DispatchQueue.main.async { lector.scrollTo(numero, anchor: numero < 3 ? .bottom : .center) }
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

private struct Mapa: View {
    let paradas: [Parada]
    let progreso: Progreso
    let ancho: CGFloat
    let tocar: (Parada) -> Void

    private static let paso: CGFloat = 110
    private var alto: CGFloat { Self.paso * 12 + 130 }
    private func x(_ i: Int) -> CGFloat { (i.isMultiple(of: 2) ? 95 : 290) * ancho / 390 }
    private func y(_ i: Int) -> CGFloat { alto - 110 - CGFloat(i) * Self.paso }

    var body: some View {
        ZStack(alignment: .topLeading) {
            Canvas { gc, tam in fondo(Lienzo(gc: gc), tam) }
                .accessibilityHidden(true)
            // Marcas invisibles para poder llevar la vista a cualquier tema.
            VStack(spacing: 0) {
                Color.clear.frame(height: alto - 110 - Self.paso * 11.5)
                ForEach(paradas.reversed(), id: \.numero) { Color.clear.frame(height: Self.paso).id($0.numero) }
            }
            .accessibilityHidden(true)
            ForEach(paradas, id: \.numero) { parada in
                let i = parada.numero - 1, izquierda = i.isMultiple(of: 2), estado = progreso.estado(parada)
                Text(estado == .abierto ? "\(parada.nombre)\nEstás aquí" : parada.nombre)
                    .font(.custom("Lexend-SemiBold", fixedSize: 15))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(izquierda ? .leading : .trailing)
                    .minimumScaleFactor(0.8)
                    .frame(width: 128, height: 62, alignment: izquierda ? .leading : .trailing)
                    .position(x: x(i) + (izquierda ? 1 : -1) * ((estado == .abierto ? 58 : 38) + 68), y: y(i) + (i == 0 ? 14 : 0))
                    .accessibilityHidden(true)
                Nodo(parada: parada, estado: estado) { tocar(parada) }
                    .position(x: x(i), y: y(i))
            }
        }
        .frame(width: ancho, height: alto)
    }

    private func fondo(_ l: Lienzo, _ tam: CGSize) {
        let w = tam.width, h = tam.height
        for i in 0..<5 {
            let y = Double(i) * 320 + 40
            l.forma("M0 \(y)Q\(w * 0.3) \(y - 60) \(w * 0.56) \(y + 30)Q\(w * 0.8) \(y + 100) \(w) \(y + 10)V\(y + 170)Q\(w * 0.7) \(y + 130) \(w * 0.4) \(y + 190)Q\(w * 0.2) \(y + 230) 0 \(y + 160)z",
                    Color(hex: 0x2A6CD3))
        }
        var via = "M\(x(0)) \(h)V\(y(0))"
        for i in 1..<12 { via += "C\(x(i - 1)) \(y(i - 1) - 70) \(x(i)) \(y(i) + 70) \(x(i)) \(y(i))" }
        via += "C\(x(11)) \(y(11) - 60) \(w * 0.3) \(y(11) - 50) \(w * 0.3) \(y(11) - 140)"
        l.en(0, 6) { $0.linea(via, Color(hex: 0x0F3A7E), 46) }
        l.linea(via, .amarillo, 40)
        l.linea(via, .white, 4, guiones: [12, 14])
        for i in 0..<12 {
            l.agave(i.isMultiple(of: 2) ? w - 38 : 36, y(i) + (i == 0 ? 66 : 16), i.isMultiple(of: 3) ? 1 : 0.85)
            if i < 11 { l.barrera((x(i) + x(i + 1)) / 2, (y(i) + y(i + 1)) / 2 - 8, apertura: progreso.estado(paradas[i]) == .dominado ? 1 : 0) }
        }
    }
}

private struct Nodo: View {
    let parada: Parada
    let estado: Progreso.EstadoParada
    let accion: () -> Void

    var body: some View {
        Button(action: accion) {
            switch estado {
            case .abierto:
                Text("\(parada.numero)")
                    .font(.custom("Fredoka-SemiBold", fixedSize: 40))
                    .frame(width: 80, height: 80)
                    .background(Color.rosa, in: .circle)
                    .padding(6).background(.white, in: .circle)
                    .padding(6).background(Color.rosa, in: .circle)
            case .dominado: redondo("star.fill", fondo: .tinta, borde: .white, letra: .amarillo)
            case .cerrado: redondo("lock.fill", fondo: .azulOscuro, borde: Color(hex: 0x7FB0F5), letra: .white)
            case .enPreparacion: redondo("hammer.fill", fondo: .azulOscuro, borde: Color(hex: 0x7FB0F5), letra: .white)
            }
        }
        .buttonStyle(.plain)
        .foregroundStyle(.white)
        .accessibilityLabel("Tema \(parada.numero), \(parada.nombre)")
        .accessibilityValue(["dominado", "abierto", "cerrado", "en preparación"][[.dominado, .abierto, .cerrado, .enPreparacion].firstIndex(of: estado)!])
        .accessibilityIdentifier("parada-\(parada.numero)")
    }

    private func redondo(_ icono: String, fondo: Color, borde: Color, letra: Color) -> some View {
        Image(systemName: icono)
            .font(.system(size: 22, weight: .bold))
            .foregroundStyle(letra)
            .frame(width: 60, height: 60)
            .background(fondo, in: .circle)
            .padding(5).background(borde, in: .circle)
    }
}
