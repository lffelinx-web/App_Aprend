import SwiftUI

/// La libreta: un índice, y detrás las páginas de cada clase terminada. Se hojea con el dedo.
struct CuadernoView: View {
    @Environment(Tienda.self) private var tienda
    /// La hoja que se ve. La 0 es el índice; las demás van según su lugar en el cuaderno.
    @State private var actual = 0

    var body: some View {
        let cuaderno = Cuaderno(tienda.progreso)
        let hoja = cuaderno.hojas.indices.contains(actual - 1) ? cuaderno.hojas[actual - 1] : nil
        VStack(spacing: 0) {
            cabecera(hoja)
            Libreta(tienda: tienda, cuantas: cuaderno.hojas.count + 1, actual: $actual) { i in
                if i > 0, cuaderno.hojas.indices.contains(i - 1) {
                    HojaView(hoja: cuaderno.hojas[i - 1], ultima: i == cuaderno.hojas.count, ir: { actual = i + $0 })
                } else {
                    IndiceView(cuaderno: cuaderno) { actual = $0 - 1 }
                }
            }
            .clipShape(.rect(topLeadingRadius: 6, bottomLeadingRadius: 6, bottomTrailingRadius: 16, topTrailingRadius: 16))
            .background(alignment: .bottom) {
                // Las hojas de abajo, que asoman.
                UnevenRoundedRectangle(topLeadingRadius: 6, bottomLeadingRadius: 6, bottomTrailingRadius: 16, topTrailingRadius: 16)
                    .fill(Color(hex: 0xD9CFB3)).offset(y: 5)
                UnevenRoundedRectangle(topLeadingRadius: 6, bottomLeadingRadius: 6, bottomTrailingRadius: 16, topTrailingRadius: 16)
                    .fill(Color(hex: 0xEFE7D0)).offset(y: 2.5)
            }
            .overlay(alignment: .leading) { Espiral().frame(width: 28).offset(x: -13) }
            .padding(.leading, 22)
            .padding(.trailing, 10)
            .padding(.bottom, 12)
        }
        .background(Color.amarillo.ignoresSafeArea(edges: .top))
        .toolbar(.hidden, for: .navigationBar)
        .barraDeSecciones()
        // Si el avance se borra, las hojas que se veían ya no existen.
        .onChange(of: cuaderno.hojas.count) { _, cuantas in if actual > cuantas { actual = 0 } }
    }

    private func cabecera(_ hoja: Hoja?) -> some View {
        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 1) {
                if let hoja {
                    Text("\(Temario.parada(hoja.tema.id)?.numero ?? 1) · \(hoja.tema.nombre)").font(.texto(15, .subheadline)).lineLimit(1).minimumScaleFactor(0.7)
                    Text(hoja.leccion.titulo).font(.titulo(27, .title)).lineLimit(1).minimumScaleFactor(0.6).accessibilityAddTraits(.isHeader)
                } else {
                    Text("Tu cuaderno").font(.titulo(32, .largeTitle)).accessibilityAddTraits(.isHeader)
                }
            }
            Spacer(minLength: 0)
            if hoja != nil {
                Button { actual = 0 } label: {
                    Label("Índice", systemImage: "list.bullet")
                        .font(.fuerte(15, .subheadline))
                        .padding(.horizontal, 12)
                        .frame(minHeight: 44)
                        .background(Color.crema, in: .rect(cornerRadius: 12))
                }
                .buttonStyle(.plain)
                .fixedSize()
            }
        }
        .frame(minHeight: 62)
        .padding(.horizontal, 20)
        .padding(.vertical, 8)
    }
}

// MARK: Papel

/// Los aros de la libreta.
private struct Espiral: View {
    var body: some View {
        Canvas { gc, tam in
            for y in stride(from: 26.0, to: tam.height - 20, by: 35) {
                let aro = Path(roundedRect: CGRect(x: 2, y: y, width: tam.width - 4, height: 12), cornerRadius: 6)
                gc.fill(aro, with: .color(.white.opacity(0.35)))
                gc.stroke(aro, with: .color(Color(hex: 0x8C93A8)), lineWidth: 3.5)
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

/// Una hoja rayada con margen. El contenido se desliza si no cabe, y las rayas van con él.
private struct Papel<Contenido: View, Pie: View>: View {
    @ViewBuilder let contenido: Contenido
    @ViewBuilder let pie: Pie

    var body: some View {
        GeometryReader { g in
            ScrollView {
                contenido
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(EdgeInsets(top: 18, leading: 42, bottom: 64, trailing: 16))
                    .frame(minHeight: g.size.height, alignment: .top)
                    .background { Rayado() }
            }
            .scrollBounceBehavior(.basedOnSize)
            .scrollDismissesKeyboard(.interactively)
            .overlay(alignment: .bottom) { pie }
        }
        .background(Color(hex: 0xFFFDF5))
    }
}

private struct Rayado: View {
    var body: some View {
        Canvas { gc, tam in
            for y in stride(from: 31.0, to: tam.height, by: 31) {
                gc.fill(Path(CGRect(x: 0, y: y, width: tam.width, height: 1)), with: .color(Color(hex: 0xDDE7F6)))
            }
            gc.fill(Path(CGRect(x: 30, y: 0, width: 1.5, height: tam.height)), with: .color(Color(hex: 0xFFC4D3)))
        }
        .accessibilityHidden(true)
    }
}

/// Un texto marcado con plumón.
private struct Marcado: View {
    let texto: String
    let color: Color

    var body: some View {
        FraseView(texto: texto, tam: 18, letra: .fuerte(17))
            .padding(.horizontal, 7)
            .padding(.vertical, 2)
            .background(color, in: .rect(cornerRadius: 5))
    }
}

// MARK: Página

private struct HojaView: View {
    @Environment(Tienda.self) private var tienda
    let hoja: Hoja
    let ultima: Bool
    /// Cuántas hojas avanzar o regresar.
    let ir: (Int) -> Void

    private var leccion: Leccion { hoja.leccion }

    var body: some View {
        Papel {
            VStack(alignment: .leading, spacing: 14) {
                if let pagina = hoja.pagina {
                    if hoja.parte == .metodo { metodo(pagina) } else { porque(pagina) }
                } else {
                    apunte
                }
            }
        } pie: {
            pie
        }
    }

    @ViewBuilder
    private func metodo(_ pagina: Pagina) -> some View {
        idea
        dibujo
        ejemplo(pagina.ejemplo)
    }

    @ViewBuilder
    private func porque(_ pagina: Pagina) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("¿Por qué funciona?").font(.titulo(21)).accessibilityAddTraits(.isHeader)
            FraseView(texto: pagina.porque, tam: 17, letra: .texto(17))
        }
        ejemplo(pagina.otro)
        ojo
    }

    /// Las clases que todavía no tienen su página escrita enseñan su apunte.
    @ViewBuilder
    private var apunte: some View {
        idea
        dibujo
        ForEach(leccion.apunte.ideas.indices, id: \.self) { i in
            let idea = leccion.apunte.ideas[i]
            VStack(alignment: .leading, spacing: 5) {
                // Si la idea de la clase ya lo dice, no se repite.
                if idea.titulo != leccion.idea { FraseView(texto: idea.titulo, tam: 17, letra: .texto(17)) }
                Marcado(texto: idea.detalle, color: i.isMultiple(of: 2) ? .amarillo : .rosaClaro)
            }
        }
        ojo
    }

    private var idea: some View {
        FraseView(texto: leccion.idea, tam: 20, letra: .titulo(20))
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 13)
            .padding(.vertical, 9)
            .background(Color.amarillo, in: .rect(cornerRadius: 10))
    }

    private var dibujo: some View {
        LapizView(trazos: leccion.apunte.trazos, ancho: 334, alto: 138)
            .padding(.horizontal, 18)
            .accessibilityElement()
            .accessibilityLabel("Dibujo. \(leccion.apunte.descripcion)")
    }

    private func ejemplo(_ e: Pagina.Ejemplo) -> some View {
        VStack(alignment: .leading, spacing: 11) {
            FraseView(texto: e.titulo, tam: 21, letra: .titulo(21)).accessibilityAddTraits(.isHeader)
            ForEach(e.pasos.indices, id: \.self) { i in
                HStack(alignment: .top, spacing: 10) {
                    Text("\(i + 1)")
                        .font(.titulo(16))
                        .foregroundStyle(.white)
                        .frame(width: 27, height: 27)
                        .background(Color.tinta, in: .circle)
                    VStack(alignment: .leading, spacing: 4) {
                        FraseView(texto: e.pasos[i].texto, tam: 17, letra: .texto(17))
                        if let cuenta = e.pasos[i].cuenta { Marcado(texto: cuenta, color: i.isMultiple(of: 2) ? .amarillo : .rosaClaro) }
                    }
                    .padding(.top, 2)
                }
                .accessibilityElement(children: .combine)
            }
        }
    }

    private var ojo: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("¡Ojo! El error común").font(.titulo(17)).foregroundStyle(Color.rosa)
            FraseView(texto: leccion.apunte.errorComun, tam: 16, letra: .texto(16))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 12)
        .padding(.vertical, 9)
        .background(.white, in: .rect(cornerRadius: 10))
        .overlay { RoundedRectangle(cornerRadius: 10).strokeBorder(Color.rosa, lineWidth: 2) }
        .accessibilityElement(children: .combine)
    }

    private var pie: some View {
        HStack(alignment: .bottom) {
            Button { ir(-1) } label: {
                Label("\(hoja.numero)", systemImage: "chevron.left")
                    .font(.gis(20))
                    .foregroundStyle(Color(hex: 0x6E6380))
                    .padding(.horizontal, 10)
                    .frame(minHeight: 40)
                    .background(Color(hex: 0xFFFDF5), in: .rect(cornerRadius: 12))
            }
            .accessibilityLabel("Página \(hoja.numero). Regresar una página")
            .padding(.leading, 36)
            .padding(.bottom, 8)
            Button { tienda.ruta = [.tema(hoja.tema.id), .clase(hoja.tema.id, hoja.clase)] } label: {
                Label("Ver la clase", systemImage: "play.rectangle.fill")
                    .font(.fuerte(15))
                    .padding(.horizontal, 12)
                    .frame(minHeight: 40)
                    .background(Color.crema, in: .rect(cornerRadius: 12))
            }
            .padding(.bottom, 8)
            Spacer(minLength: 0)
            if !ultima {
                Button { ir(1) } label: { Esquina().frame(width: 72, height: 72).contentShape(.rect) }
                    .accessibilityLabel("Pasar la página")
            }
        }
        .buttonStyle(.plain)
    }
}

/// La esquina levantada, que invita a pasar la hoja.
private struct Esquina: View {
    var body: some View {
        Canvas { gc, tam in
            let l = tam.width
            func punto(_ x: Double, _ y: Double) -> CGPoint { CGPoint(x: x * l, y: y * l) }
            var debajo = Path()
            debajo.move(to: punto(1, 0.12))
            debajo.addLine(to: punto(0.12, 1))
            debajo.addLine(to: punto(1, 1))
            gc.fill(debajo, with: .color(Color(hex: 0xE7EEF9)))
            var doblez = Path()
            doblez.move(to: punto(1, 0.12))
            doblez.addQuadCurve(to: punto(0.34, 0.34), control: punto(0.6, 0.16))
            doblez.addQuadCurve(to: punto(0.12, 1), control: punto(0.16, 0.6))
            doblez.addQuadCurve(to: punto(0.56, 0.62), control: punto(0.32, 0.74))
            doblez.addQuadCurve(to: punto(1, 0.12), control: punto(0.8, 0.44))
            var sombra = gc
            sombra.addFilter(.shadow(color: Color.tinta.opacity(0.25), radius: 3, x: -1, y: -1))
            sombra.fill(doblez, with: .linearGradient(Gradient(colors: [Color(hex: 0xD6CDB6), Color(hex: 0xF5EFE0), .white]), startPoint: punto(0.25, 0.25), endPoint: punto(0.75, 0.75)))
        }
    }
}

// MARK: Índice

private struct IndiceView: View {
    @Environment(Tienda.self) private var tienda
    let cuaderno: Cuaderno
    /// Abre la página con ese número.
    let abrir: (Int) -> Void

    @State private var busqueda = ""
    /// Los capítulos desplegados. Al principio, solo el último que se estudió.
    @State private var desplegados: Set<String>?
    @FocusState private var escribiendo: Bool

    private var buscando: Bool { !busqueda.trimmingCharacters(in: .whitespaces).isEmpty }

    var body: some View {
        Papel {
            VStack(alignment: .leading, spacing: 14) {
                if !cuaderno.hojas.isEmpty { buscador }
                if buscando { resultados } else { indice }
            }
        } pie: {
            EmptyView()
        }
    }

    private func ir(_ numero: Int) {
        escribiendo = false
        abrir(numero)
    }

    private func titulo(_ t: String) -> some View { Text(t).font(.titulo(22)).accessibilityAddTraits(.isHeader) }

    // MARK: Buscador

    private var buscador: some View {
        HStack(spacing: 9) {
            Image(systemName: "magnifyingglass").font(.system(size: 16, weight: .semibold)).accessibilityHidden(true)
            TextField("Buscar", text: $busqueda, prompt: Text("Busca una palabra").foregroundStyle(Color(hex: 0x6E6380)))
                .font(.fuerte(17))
                .focused($escribiendo)
                .submitLabel(.search)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
            if !busqueda.isEmpty {
                Button { busqueda = "" } label: { Image(systemName: "xmark.circle.fill").font(.system(size: 18)).frame(width: 34, height: 44).contentShape(.rect) }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Borrar la búsqueda")
            }
        }
        .padding(.leading, 13)
        .padding(.trailing, 6)
        .frame(minHeight: 48)
        .background(.white, in: .rect(cornerRadius: 12))
        .overlay { RoundedRectangle(cornerRadius: 12).strokeBorder(escribiendo ? Color.azul : .linea, lineWidth: 2) }
    }

    @ViewBuilder
    private var resultados: some View {
        let hallados = cuaderno.buscar(busqueda)
        if hallados.isEmpty {
            titulo("No está en tu cuaderno")
            Text("Prueba con otra palabra. Aquí solo aparece lo que ya viste en clase.")
        } else {
            titulo(hallados.count == 1 ? "1 clase" : "\(hallados.count) clases")
            ForEach(hallados, id: \.hoja.numero) { hallado in resultado(hallado) }
        }
        if !cuaderno.palabras.isEmpty { conocidas }
    }

    private func resultado(_ h: Cuaderno.Hallazgo) -> some View {
        Button { ir(h.hoja.numero) } label: {
            HStack(spacing: 10) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(h.hoja.leccion.titulo).font(.titulo(18))
                    FragmentoView(texto: h.fragmento, busqueda: busqueda)
                }
                Spacer(minLength: 0)
                Text("pág. \(h.hoja.numero)").font(.fuerte(15)).foregroundStyle(Color.azul).fixedSize()
            }
            .multilineTextAlignment(.leading)
            .padding(12)
            .background(.white, in: .rect(cornerRadius: 12))
            .overlay { RoundedRectangle(cornerRadius: 12).strokeBorder(Color.linea, lineWidth: 2) }
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(h.hoja.leccion.titulo), página \(h.hoja.numero). \(h.fragmento)")
    }

    private var conocidas: some View {
        VStack(alignment: .leading, spacing: 9) {
            titulo("Palabras que ya conoces")
            RenglonesLayout(espacio: 7, entreRenglones: 8) {
                ForEach(cuaderno.palabras, id: \.self) { palabra in
                    Button { busqueda = palabra } label: {
                        Text(palabra).font(.fuerte(15)).padding(.horizontal, 13).frame(minHeight: 40).background(Color.crema, in: .capsule)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(.top, 8)
    }

    // MARK: Capítulos

    private var abiertos: Set<String> { desplegados ?? Set(cuaderno.capitulos.last.map { [$0.tema.id] } ?? []) }

    @ViewBuilder
    private var indice: some View {
        if cuaderno.hojas.isEmpty {
            titulo("Aquí se escribe tu cuaderno")
            Text("Al terminar cada clase, Gis le agrega sus páginas.")
            Button("Ir a mi camino") { tienda.irAlCamino() }.buttonStyle(BotonGrande())
        }
        titulo("Índice")
        ForEach(cuaderno.capitulos, id: \.tema.id) { capitulo($0) }
        // Lo que falta de este grado, para ver cómo va creciendo.
        let faltan = Temario.grados[tienda.progreso.grado - 1].filter { p in !cuaderno.capitulos.contains { $0.tema.id == p.tema?.id } }
        ForEach(faltan, id: \.numero) { parada in
            renglon(parada.numero, parada.nombre, pagina: nil).foregroundStyle(Color.tinta.opacity(0.62)).accessibilityElement(children: .combine).accessibilityHint("Todavía no tiene páginas")
        }
        if !faltan.isEmpty, !cuaderno.hojas.isEmpty {
            Text("Lo que falta se escribe solo, conforme avanzas.").font(.gis(19)).foregroundStyle(Color(hex: 0x7646B4))
        }
        if !tienda.progreso.repasos.isEmpty { repasos }
    }

    private func renglon(_ numero: Int, _ nombre: String, pagina: Int?) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Text("\(numero)").font(.titulo(17)).padding(.horizontal, 7).padding(.vertical, 1).background(pagina == nil ? Color.crema : .amarillo, in: .rect(cornerRadius: 7))
            Text(nombre).font(.titulo(18))
            Puntitos()
            if let pagina { Text("\(pagina)").font(.fuerte(15)) }
        }
        .multilineTextAlignment(.leading)
    }

    @ViewBuilder
    private func capitulo(_ c: Cuaderno.Capitulo) -> some View {
        let abierto = abiertos.contains(c.tema.id)
        VStack(alignment: .leading, spacing: 0) {
            Button {
                withAnimation(.snappy(duration: 0.25)) { desplegados = abierto ? abiertos.subtracting([c.tema.id]) : abiertos.union([c.tema.id]) }
            } label: {
                HStack(spacing: 8) {
                    renglon(Temario.parada(c.tema.id)?.numero ?? 1, c.tema.nombre, pagina: c.clases[0].numero)
                    Image(systemName: "chevron.right").font(.system(size: 13, weight: .bold)).rotationEffect(.degrees(abierto ? 90 : 0)).accessibilityHidden(true)
                }
                .frame(minHeight: 40)
                .contentShape(.rect)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("\(c.tema.nombre), \(plural(c.clases.count, "clase"))")
            .accessibilityHint(abierto ? "Cierra el capítulo" : "Abre el capítulo")
            if abierto {
                ForEach(c.clases, id: \.numero) { hoja in
                    Button { ir(hoja.numero) } label: {
                        HStack(alignment: .firstTextBaseline, spacing: 8) {
                            Text(hoja.leccion.titulo).font(.texto(16)).multilineTextAlignment(.leading)
                            Puntitos()
                            Text("\(hoja.numero)").font(.fuerte(14))
                        }
                        .frame(minHeight: 38)
                        .padding(.leading, 30)
                        .padding(.trailing, 21)
                        .contentShape(.rect)
                    }
                    .buttonStyle(.plain)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("\(hoja.leccion.titulo), página \(hoja.numero)")
                }
            }
        }
    }

    private var repasos: some View {
        VStack(alignment: .leading, spacing: 9) {
            titulo("Para repasar")
            ForEach(tienda.progreso.repasos.indices, id: \.self) { i in
                let r = tienda.progreso.repasos[i]
                Button { tienda.ruta = [.tema(r.tema.id), .clase(r.tema.id, r.clase)] } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(r.tema.clases[r.clase].titulo).font(.fuerte())
                            Text(r.tema.nombre).font(.texto(14, .footnote))
                        }
                        Spacer()
                        Image(systemName: "play.rectangle.fill").foregroundStyle(Color.rosa).accessibilityHidden(true)
                    }
                    .multilineTextAlignment(.leading)
                    .padding(12)
                    .background(.white, in: .rect(cornerRadius: 12))
                    .overlay { RoundedRectangle(cornerRadius: 12).strokeBorder(Color.rosa, lineWidth: 2) }
                    .contentShape(.rect)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.top, 8)
    }
}

/// Los puntitos que llevan del nombre a su página.
private struct Puntitos: View {
    var body: some View {
        Canvas { gc, tam in
            var linea = Path()
            linea.move(to: CGPoint(x: 1, y: tam.height / 2))
            linea.addLine(to: CGPoint(x: tam.width, y: tam.height / 2))
            gc.stroke(linea, with: .color(Color(hex: 0xA79DBA)), style: StrokeStyle(lineWidth: 2, lineCap: .round, dash: [0.1, 5]))
        }
        .frame(minWidth: 10, maxWidth: .infinity)
        .frame(height: 3)
        .accessibilityHidden(true)
    }
}

/// El renglón donde se encontró lo buscado, con esas palabras marcadas.
private struct FragmentoView: View {
    let texto: String
    let busqueda: String

    var body: some View {
        let consulta = busqueda.fichas
        RenglonesLayout(espacio: 4, entreRenglones: 2) {
            ForEach(Array(texto.enPalabras.enumerated()), id: \.offset) { _, palabra in
                let marcada = palabra.fichas.contains { f in consulta.contains { f.coincide(con: $0) } }
                PalabraView(texto: palabra, tam: 15, letra: .texto(15)).padding(.horizontal, marcada ? 3 : 0).background(marcada ? Color.amarillo : .clear, in: .rect(cornerRadius: 4))
            }
        }
    }
}

// MARK: Pasar las hojas

/// Las hojas que se doblan con el dedo, con el efecto de libro del sistema.
private struct Libreta<Contenido: View>: UIViewControllerRepresentable {
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento
    /// Va a mano porque cada hoja es una pantalla aparte, que no hereda nada de esta.
    let tienda: Tienda
    let cuantas: Int
    @Binding var actual: Int
    @ViewBuilder let hoja: (Int) -> Contenido

    final class Pantalla: UIHostingController<AnyView> {
        let lugar: Int

        init(lugar: Int, vista: AnyView) {
            self.lugar = lugar
            super.init(rootView: vista)
            view.backgroundColor = UIColor(Color(hex: 0xFFFDF5))
        }

        @available(*, unavailable)
        required init?(coder: NSCoder) { fatalError("no se usa") }
    }

    final class Coordinador: NSObject, UIPageViewControllerDataSource, UIPageViewControllerDelegate {
        var libreta: Libreta
        /// El índice se conserva, para no perder lo que se estaba buscando.
        var indice: Pantalla?
        /// Mientras una hoja va en camino no se pide otra.
        var girando = false

        init(_ libreta: Libreta) { self.libreta = libreta }

        func pantalla(_ i: Int) -> Pantalla? {
            guard (0..<libreta.cuantas).contains(i) else { return nil }
            if i == 0, let indice { return indice }
            let nueva = Pantalla(lugar: i, vista: libreta.vista(i))
            if i == 0 { indice = nueva }
            return nueva
        }

        func pageViewController(_ libro: UIPageViewController, viewControllerBefore vista: UIViewController) -> UIViewController? {
            (vista as? Pantalla).flatMap { pantalla($0.lugar - 1) }
        }

        func pageViewController(_ libro: UIPageViewController, viewControllerAfter vista: UIViewController) -> UIViewController? {
            (vista as? Pantalla).flatMap { pantalla($0.lugar + 1) }
        }

        func pageViewController(_ libro: UIPageViewController, willTransitionTo pendientes: [UIViewController]) {
            girando = true
            libro.view.endEditing(true)
        }

        func pageViewController(_ libro: UIPageViewController, didFinishAnimating terminado: Bool, previousViewControllers: [UIViewController], transitionCompleted completo: Bool) {
            girando = false
            if completo, let vista = libro.viewControllers?.first as? Pantalla { libreta.actual = vista.lugar }
        }

        /// Lleva la libreta a la hoja que se pidió. Si se pide otra a medio camino, sigue cuando termina la primera.
        func acomodar(_ libro: UIPageViewController, animado: Bool) {
            guard !girando, let visible = libro.viewControllers?.first as? Pantalla, visible.lugar != libreta.actual, let nueva = pantalla(libreta.actual) else { return }
            girando = true
            libro.setViewControllers([nueva], direction: libreta.actual > visible.lugar ? .forward : .reverse, animated: animado) { [weak self, weak libro] _ in
                // En el siguiente turno: pedir otra hoja desde aquí mismo confunde al sistema.
                DispatchQueue.main.async {
                    self?.girando = false
                    if let libro { self?.acomodar(libro, animado: animado) }
                }
            }
        }
    }

    func makeCoordinator() -> Coordinador { Coordinador(self) }

    private func vista(_ i: Int) -> AnyView {
        AnyView(hoja(i).environment(tienda).font(.texto(17)).foregroundStyle(Color.tinta).tint(.rosa))
    }

    func makeUIViewController(context: Context) -> UIPageViewController {
        let libro = UIPageViewController(transitionStyle: sinMovimiento ? .scroll : .pageCurl, navigationOrientation: .horizontal,
                                         options: [.spineLocation: UIPageViewController.SpineLocation.min.rawValue])
        libro.dataSource = context.coordinator
        libro.delegate = context.coordinator
        // Tocar la orilla también pasaba la hoja, y ahí hay botones.
        for gesto in libro.gestureRecognizers where gesto is UITapGestureRecognizer { gesto.isEnabled = false }
        if let primera = context.coordinator.pantalla(actual) ?? context.coordinator.pantalla(0) { libro.setViewControllers([primera], direction: .forward, animated: false) }
        return libro
    }

    func updateUIViewController(_ libro: UIPageViewController, context: Context) {
        let c = context.coordinator
        c.libreta = self
        c.indice?.rootView = vista(0)
        if let visible = libro.viewControllers?.first as? Pantalla, visible.lugar > 0, visible.lugar < cuantas { visible.rootView = vista(visible.lugar) }
        c.acomodar(libro, animado: !sinMovimiento)
    }
}
