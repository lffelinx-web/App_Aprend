import SwiftUI

/// Portada de un tema: sus 7 misiones y el examen que abre el siguiente.
struct TemaView: View {
    let tema: any Tema
    @Environment(Tienda.self) private var tienda

    private var avance: AvanceTema { tienda.progreso[tema.id] }
    private var parada: Parada { Temario.parada(tema.id)! }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Escena(tema: tema, valores: tema.libre)
                VStack(alignment: .leading, spacing: 8) {
                    Text(tema.nombre).font(.titulo(32, .largeTitle)).accessibilityAddTraits(.isHeader)
                    Text(tema.lema)
                    ForEach(tema.lecciones.keys.sorted(), id: \.self) { clase($0, tema.lecciones[$0]!) }
                    VStack(spacing: 6) {
                        fila("Descubre", "Predice y mira", "eye.fill", .descubre)
                        fila("Practica", "Sin ver antes", "pencil", .practica)
                        fila("Reto", "De la vida real", "star.fill", .reto)
                        examen
                    }
                    Button("Jugar libre con el experimento") { tienda.ruta.append(.libre(tema.id)) }
                        .font(.fuerte())
                        .foregroundStyle(Color.tinta)
                        .underline()
                        .frame(maxWidth: .infinity, minHeight: 44)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
            }
        }
        .background(.white)
        .pie {
            if let mision = tienda.progreso.siguienteMision(tema), !avance.aprobado {
                Button(mision == 0 ? "Empezar" : tema.lecciones[mision] != nil ? "Ir a la clase" : "Continuar con la misión \(mision + 1)") { tienda.ruta.append(.mision(tema.id, mision)) }
                    .buttonStyle(BotonGrande())
            } else {
                Button(avance.aprobado ? "Volver al camino" : "Hacer el examen") {
                    if avance.aprobado { tienda.ruta = [] } else { tienda.ruta.append(.examen(tema.id)) }
                }
                .buttonStyle(BotonGrande())
            }
        }
        .barra("\(parada.grado).º · Tema \(parada.numero)")
    }

    private func fila(_ nombre: String, _ detalle: String, _ icono: String, _ tipo: Mision.Tipo) -> some View {
        HStack(spacing: 10) {
            Image(systemName: icono).font(.system(size: 18, weight: .bold)).frame(width: 24)
            VStack(alignment: .leading, spacing: 0) {
                Text(nombre).font(.titulo(18, .headline))
                Text(detalle).font(.texto(14, .footnote))
            }
            Spacer(minLength: 4)
            ForEach(tema.misiones.indices.filter { tema.misiones[$0].tipo == tipo && tema.lecciones[$0] == nil }, id: \.self) { circulo($0) }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 5)
        .background(Color.crema, in: .rect(cornerRadius: 14))
    }

    /// Una clase con Gis se distingue de las misiones: es por donde se empieza a aprender.
    private func clase(_ i: Int, _ leccion: Leccion) -> some View {
        let hecha = avance.hechas.contains(i)
        return Button { tienda.ruta.append(.mision(tema.id, i)) } label: {
            HStack(spacing: 12) {
                GisView(cara: .risa, pose: .saluda).frame(width: 76)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Clase con Gis").font(.fuerte(14, .footnote))
                    Text(leccion.titulo).font(.titulo(20)).multilineTextAlignment(.leading)
                }
                Spacer(minLength: 4)
                Image(systemName: hecha ? "star.fill" : "play.fill")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(hecha ? Color.amarillo : .white)
                    .frame(width: 44, height: 44)
                    .background(hecha ? Color.tinta : .rosa, in: .circle)
            }
            .foregroundStyle(.white)
            .padding(.leading, 8)
            .padding(.trailing, 12)
            .padding(.vertical, 8)
            .background(Color.azul, in: .rect(cornerRadius: 14))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("clase-\(i)")
    }

    private func circulo(_ i: Int) -> some View {
        let hecha = avance.hechas.contains(i), abierta = tienda.progreso.puedeJugar(i, de: tema)
        return Button { tienda.ruta.append(.mision(tema.id, i)) } label: {
            Group {
                if hecha { Image(systemName: "star.fill").foregroundStyle(Color.amarillo) } else { Text("\(i + 1)").font(.titulo(18, .headline)) }
            }
            .foregroundStyle(abierta ? .white : Color.tinta.opacity(0.65))
            .frame(width: 44, height: 44)
            .background(hecha ? Color.tinta : abierta ? .rosa : .white, in: .circle)
        }
        .buttonStyle(.plain)
        .disabled(!abierta)
        .accessibilityLabel("Misión \(i + 1), \(tema.misiones[i].titulo)")
        .accessibilityValue(hecha ? "cumplida" : abierta ? "disponible" : "cerrada")
    }

    private var examen: some View {
        let siguiente = Temario.siguiente(a: parada)
        return Button { tienda.ruta.append(.examen(tema.id)) } label: {
            HStack(spacing: 10) {
                Image(systemName: avance.aprobado ? "star.fill" : "flag.fill").font(.system(size: 18, weight: .bold)).foregroundStyle(Color.amarillo).frame(width: 24)
                VStack(alignment: .leading, spacing: 2) {
                    Text(avance.aprobado ? "Examen aprobado" : "Examen obligatorio").font(.titulo(18, .headline))
                    Text(avance.aprobado ? "Puedes repetirlo cuando quieras" : siguiente.map { "Abre: \($0.nombre)" } ?? "Es el último del grado")
                        .font(.texto(14, .footnote))
                        .multilineTextAlignment(.leading)
                }
                Spacer(minLength: 4)
                Image(systemName: "chevron.right").font(.system(size: 15, weight: .bold))
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.tinta, in: .rect(cornerRadius: 14))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("examen")
    }
}
