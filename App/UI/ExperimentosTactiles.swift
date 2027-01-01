import SwiftUI

// Lo que se toca en Operaciones, Sucesiones y Álgebra.

// MARK: Cuentas largas

/// Se toca un signo a la vez y la cuenta se va haciendo corta, un renglón por paso.
struct ReducirTactil: View {
    let reduccion: Reduccion
    @Binding var partida: Partida
    @Environment(\.accessibilityReduceMotion) private var sinMovimiento

    private var actual: Expresion { partida.expresion ?? reduccion.expresion }

    /// Lo que ocupará la cuenta ya resuelta. Se aparta desde el principio para que nada brinque.
    private var alto: CGFloat {
        let signos = reduccion.expresion.fichas.filter { if case .signo = $0 { true } else { false } }.count
        return CGFloat(signos) * 46 + 110
    }

    var body: some View {
        GeometryReader { g in
            ScrollView { renglones.frame(minHeight: g.size.height) }
                .scrollBounceBehavior(.basedOnSize)
        }
        .sensoryFeedback(.selection, trigger: partida.renglones.count)
    }

    private var renglones: some View {
        VStack(spacing: 14) {
            if let panes = reduccion.panes { dibujo(panes) }
            VStack(spacing: 12) {
                ForEach(partida.renglones.indices, id: \.self) { i in
                    Text(partida.renglones[i].texto).font(.titulo(30)).foregroundStyle(Color.tinta.opacity(0.6))
                }
                if actual.resuelta {
                    Text(actual.texto)
                        .font(.titulo(56, .largeTitle))
                        .padding(.horizontal, 28)
                        .padding(.vertical, 4)
                        .background(Color.amarillo, in: .rect(cornerRadius: 18))
                } else {
                    cuenta
                }
            }
            .frame(minHeight: alto, alignment: .top)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 12)
        .padding(.vertical, 16)
        .animation(sinMovimiento ? nil : .snappy(duration: 0.3), value: partida.renglones.count)
    }

    private var cuenta: some View {
        HStack(spacing: 5) {
            ForEach(Array(actual.fichas.enumerated()), id: \.offset) { i, ficha in
                switch ficha {
                case .numero(let n): Text(num(n)).font(.custom("Fredoka-SemiBold", fixedSize: 42))
                case .abre: parentesis("(")
                case .cierra: parentesis(")")
                case .signo(let s):
                    Button { partida.operar(i) } label: {
                        Text(String(s))
                            .font(.custom("Fredoka-SemiBold", fixedSize: 34))
                            .frame(width: 48, height: 52)
                            .background(Color.crema, in: .rect(cornerRadius: 15))
                            .overlay { RoundedRectangle(cornerRadius: 15).strokeBorder(Color.amarillo, lineWidth: 3) }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Resolver el signo \(String(s))")
                }
            }
        }
        .foregroundStyle(Color.tinta)
        .padding(.vertical, 4)
    }

    private func parentesis(_ t: String) -> some View { Text(t).font(.custom("Fredoka-SemiBold", fixedSize: 44)).foregroundStyle(Color.rosa) }

    private func dibujo(_ p: (sueltas: Int, charolas: Int, porCharola: Int)) -> some View {
        Canvas { gc, tam in
            var c = gc
            c.scaleBy(x: tam.width / 350, y: tam.width / 350)
            let l = Lienzo(gc: c), columnas = p.sueltas > 3 ? 2 : 1, izquierda = columnas == 2 ? 88.0 : 50
            let inicio = (350 - izquierda - Double(p.charolas) * 90) / 2
            for i in 0..<p.sueltas {
                let filas = (p.sueltas + columnas - 1) / columnas
                EscenaJerarquia.concha(l, inicio + 20 + Double(i % columnas) * 38, 52 + (Double(i / columnas) - Double(filas - 1) / 2) * 36, 16, rosa: true)
            }
            for i in 0..<p.charolas { EscenaJerarquia.charola(l, inicio + izquierda + Double(i) * 90, 10, 84, panes: p.porCharola) }
        }
        .aspectRatio(350.0 / 104, contentMode: .fit)
        .frame(maxWidth: 350)
        .accessibilityElement()
        .accessibilityLabel("\(p.sueltas) conchas sueltas y \(p.charolas) charolas de \(p.porCharola)")
    }
}

// MARK: Mesas

struct MesasTactil: View {
    let mesas: Mesas
    @Binding var partida: Partida
    @Environment(\.isEnabled) private var activo

    private var cuantas: Int { partida.perillas.first ?? 1 }

    var body: some View {
        VStack(spacing: 14) {
            Canvas { gc, tam in
                let l = Lienzo(gc: gc)
                l.rect(0, 0, tam.width, tam.height, Color(hex: 0x8FD1A5))
                EscenaSucesiones.fila(l, mesas: cuantas, larga: mesas.larga, x: tam.width / 2, y: tam.height / 2, ancho: tam.width - 16, lado: mesas.larga ? 92 : 80)
            }
            .frame(maxHeight: 260)
            .accessibilityElement()
            .accessibilityLabel("\(plural(cuantas, "mesa")) en fila, con \(Mesas.sillas(cuantas, larga: mesas.larga)) sillas")
            if activo {
                HStack(spacing: 10) {
                    boton("minus", "Quitar una mesa", cuantas > 1) { partida.girar(0, -1) }
                    Text(plural(cuantas, "mesa")).font(.titulo(24)).frame(maxWidth: .infinity).contentTransition(.numericText())
                    boton("plus", "Juntar otra mesa", cuantas < Mesas.maximo) { partida.girar(0, 1) }
                }
                .padding(.horizontal, 16)
                Text("Toca + para juntar otra mesa").font(.fuerte(15, .subheadline)).opacity(cuantas == 1 ? 1 : 0)
            }
            Spacer(minLength: 0)
        }
        .foregroundStyle(Color.tinta)
        .sensoryFeedback(.selection, trigger: cuantas)
    }

    private func boton(_ icono: String, _ nombre: String, _ puede: Bool, _ accion: @escaping () -> Void) -> some View {
        Button(action: accion) {
            Image(systemName: icono)
                .font(.system(size: 26, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 92, height: 60)
                .background(Color.azul, in: .rect(cornerRadius: 16))
                .opacity(puede ? 1 : 0.35)
        }
        .buttonStyle(.plain)
        .disabled(!puede)
        .accessibilityLabel(nombre)
    }
}

// MARK: Perillas

/// Un número grande con sus botones para subir y bajar.
struct Perilla: View {
    let nombre: String
    let i: Int
    let fondo: Color
    /// El signo ya se ve afuera, como en «× 3 − 1».
    var sinSigno = false
    @Binding var partida: Partida

    private var valor: Int { partida.perillas.indices.contains(i) ? partida.perillas[i] : 0 }

    var body: some View {
        VStack(spacing: 6) {
            boton("plus", "Subir \(nombre)", 1)
            Text(num(sinSigno ? abs(valor) : valor))
                .font(.titulo(38, .largeTitle))
                .contentTransition(.numericText())
                .frame(width: 74, height: 62)
                .background(fondo, in: .rect(cornerRadius: 16))
                .accessibilityLabel("\(nombre): \(valor)")
            boton("minus", "Bajar \(nombre)", -1)
        }
        .foregroundStyle(Color.tinta)
        .sensoryFeedback(.selection, trigger: valor)
    }

    private func boton(_ icono: String, _ etiqueta: String, _ cuanto: Int) -> some View {
        let puede = partida.rango(perilla: i).contains(valor + cuanto)
        return Button { partida.girar(i, cuanto) } label: {
            Image(systemName: icono)
                .font(.system(size: 20, weight: .bold))
                .frame(width: 74, height: 46)
                .background(Color.crema, in: .rect(cornerRadius: 14))
                .opacity(puede ? 1 : 0.35)
        }
        .buttonStyle(.plain)
        .disabled(!puede)
        .accessibilityLabel(etiqueta)
    }
}

/// Dos perillas arman «lugar × 2 + 2» y abajo se ve la lista que sale.
struct ReglaTactil: View {
    let regla: Regla
    /// En el examen no se ve la lista que va saliendo.
    let examen: Bool
    @Binding var partida: Partida

    private var mia: Regla { Regla(por: partida.perillas.first ?? 1, mas: partida.perillas.last ?? 0) }

    var body: some View {
        ScrollView {
            VStack(spacing: Pantalla.chica ? 10 : 18) {
                VStack(spacing: Pantalla.chica ? 6 : 8) {
                    fila("Lugar", [1, 2, 3, 4], .crema)
                    fila("Buscas", regla.lista, .amarillo)
                    if !examen { fila("Tu regla", mia.lista, Color(hex: 0xB9DCFF), compara: true) }
                }
                HStack(spacing: 10) {
                    Text("lugar ×").font(.titulo(24))
                    Perilla(nombre: "lo que multiplica", i: 0, fondo: .amarillo, partida: $partida)
                    Text(mia.mas < 0 ? "−" : "+").font(.titulo(34)).frame(width: 24)
                    Perilla(nombre: "lo que se suma", i: 1, fondo: Color(hex: 0xFFB9CF), sinSigno: true, partida: $partida)
                }
            }
            .foregroundStyle(Color.tinta)
            .padding(.horizontal, 16)
            .padding(.vertical, Pantalla.chica ? 8 : 16)
        }
        .scrollBounceBehavior(.basedOnSize)
    }

    private func fila(_ nombre: String, _ numeros: [Int], _ fondo: Color, compara: Bool = false) -> some View {
        HStack(spacing: 6) {
            Text(nombre).font(.fuerte(14, .footnote)).frame(width: 74, alignment: .leading)
            ForEach(numeros.indices, id: \.self) { i in
                let igual = compara && numeros[i] == regla.lista[i]
                Text("\(numeros[i])")
                    .font(.titulo(23))
                    .foregroundStyle(igual ? .white : Color.tinta)
                    .frame(maxWidth: .infinity, minHeight: Pantalla.chica ? 38 : 44)
                    .background(igual ? Color(hex: 0x2B7A4B) : fondo, in: .rect(cornerRadius: 11))
            }
        }
        .accessibilityElement()
        .accessibilityLabel("\(nombre): \(numeros.map(String.init).joined(separator: ", "))")
    }
}

/// Se cambia el número de las cajas y se ve cuánto da la cuenta.
struct CajaTactil: View {
    let caja: Caja
    @Binding var partida: Partida

    private var numero: Int { partida.perillas.first ?? 0 }

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                Canvas { gc, tam in
                    var c = gc
                    c.scaleBy(x: tam.width / 350, y: tam.width / 350)
                    // Más de 3 fichas van en dos renglones. Si aun así no cabe a lo ancho, se encoge todo parejo.
                    let renglones = caja.mas > 3 ? 2 : 1, columnas = (caja.mas + renglones - 1) / renglones
                    let cajas = Double(caja.veces) * 104, ancho = cajas + Double(columnas) * 38, escala = min(1, 342 / ancho)
                    c.translateBy(x: 175, y: 56)
                    c.scaleBy(x: escala, y: escala)
                    c.translateBy(x: -ancho / 2, y: -56)
                    let l = Lienzo(gc: c), arriba = renglones == 2 ? 43.0 : 62
                    for i in 0..<caja.veces { EscenaAlgebra.caja(l, 6 + Double(i) * 104, 12, 88, "\(numero)") }
                    for i in 0..<caja.mas { EscenaAlgebra.ficha(l, cajas + 22 + Double(i % columnas) * 38, arriba + Double(i / columnas) * 38, 16) }
                }
                .aspectRatio(350.0 / 112, contentMode: .fit)
                .frame(maxWidth: 350)
                .accessibilityHidden(true)
                HStack(spacing: 18) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(caja.expresion).font(.titulo(34, .largeTitle))
                        Text(caja.cuenta(numero)).font(.titulo(24)).contentTransition(.numericText())
                        Text("Debe dar \(caja.meta)").font(.fuerte(15, .subheadline)).padding(.top, 2)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(14)
                    .background(Color.crema.opacity(0.7), in: .rect(cornerRadius: 18))
                    .accessibilityElement(children: .combine)
                    Perilla(nombre: "el número de la caja", i: 0, fondo: .amarillo, partida: $partida)
                }
            }
            .foregroundStyle(Color.tinta)
            .padding(16)
        }
        .scrollBounceBehavior(.basedOnSize)
    }
}

// MARK: Traducir

/// La frase se traduce por partes: cada una tiene su color y su hueco.
struct TraducirTactil: View {
    private static let colores = [Color.amarillo, Color(hex: 0xB9DCFF), Color(hex: 0xFFB9CF)]

    let traduccion: Traduccion
    @Binding var partida: Partida

    private var hechos: Int { partida.hechos }
    private var completa: Bool { hechos == traduccion.simbolos.count }
    private var actual: Int? { completa ? nil : traduccion.simbolos[hechos].parte }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                RenglonesLayout(espacio: 10, entreRenglones: 10) {
                    ForEach(traduccion.partes.indices, id: \.self) { i in
                        Text(traduccion.partes[i])
                            .font(.titulo(24))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Self.colores[i % 3], in: .rect(cornerRadius: 11))
                            .overlay { RoundedRectangle(cornerRadius: 14).strokeBorder(Color.tinta, lineWidth: 3).padding(-4).opacity(actual == i ? 1 : 0) }
                            .accessibilityValue(actual == i ? "toca esta parte" : "")
                    }
                }
                .padding(4)
                HStack(spacing: 10) { ForEach(traduccion.simbolos.indices, id: \.self) { hueco($0) } }
                if completa {
                    VStack(spacing: 4) {
                        Text("Pruébala con un número").font(.fuerte(15, .subheadline))
                        Text(traduccion.prueba).font(.titulo(27))
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(14)
                    .background(Color.tinta, in: .rect(cornerRadius: 16))
                    .accessibilityElement(children: .combine)
                } else {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: traduccion.fichas.count > (Pantalla.chica ? 4 : 5) ? 3 : 2), spacing: 10) {
                        ForEach(traduccion.fichas, id: \.self) { ficha in
                            Button { partida.ficha(ficha) } label: {
                                Text(ficha)
                                    .font(.titulo(25))
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.7)
                                    .frame(maxWidth: .infinity, minHeight: 56)
                                    .background(Color.crema, in: .rect(cornerRadius: 14))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .foregroundStyle(Color.tinta)
            .padding(16)
        }
        .scrollBounceBehavior(.basedOnSize)
        .sensoryFeedback(.selection, trigger: hechos)
    }

    private func hueco(_ i: Int) -> some View {
        let simbolo = traduccion.simbolos[i], lleno = i < hechos
        return Text(lleno ? simbolo.texto : " ")
            .font(.titulo(30))
            .lineLimit(1)
            .minimumScaleFactor(0.6)
            .frame(maxWidth: .infinity, minHeight: 72)
            .background(lleno ? Self.colores[simbolo.parte % 3] : .white, in: .rect(cornerRadius: 16))
            .overlay {
                if !lleno { RoundedRectangle(cornerRadius: 16).strokeBorder(i == hechos ? Color.tinta : Color(hex: 0xC9BFA0), style: StrokeStyle(lineWidth: 3, dash: [7, 5])) }
            }
            .accessibilityLabel(lleno ? simbolo.texto : "Lugar \(i + 1), vacío")
    }
}
