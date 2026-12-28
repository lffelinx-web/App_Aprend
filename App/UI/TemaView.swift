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
                    ForEach(tema.clases.indices, id: \.self) { clase($0) }
                    examen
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
            if let clase = tienda.progreso.siguienteClase(tema), !avance.aprobado {
                Button(clase == 0 ? "Empezar" : "Continuar con la clase \(clase + 1)") { tienda.ruta.append(.clase(tema.id, clase)) }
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

    /// La clase que sigue va en azul, con Gis. Las hechas llevan estrella y se pueden repetir.
    private func clase(_ i: Int) -> some View {
        let hecha = avance.hechas.contains(i), abierta = tienda.progreso.puedeAbrir(i, de: tema), sigue = !hecha && tienda.progreso.siguienteClase(tema) == i
        return Button { tienda.ruta.append(.clase(tema.id, i)) } label: {
            HStack(spacing: 12) {
                if sigue {
                    GisView(cara: .risa, pose: .saluda).frame(width: 72)
                } else {
                    Group { if hecha { Image(systemName: "star.fill").foregroundStyle(Color.amarillo) } else { Text("\(i + 1)").font(.titulo(20)).foregroundStyle(Color.tinta) } }
                        .frame(width: 44, height: 44)
                        .background(hecha ? Color.tinta : .white, in: .circle)
                }
                VStack(alignment: .leading, spacing: 1) {
                    Text(avance.repasar.contains(i) ? "Clase \(i + 1) · para repasar" : "Clase \(i + 1)").font(.fuerte(14, .footnote))
                    Text(tema.clases[i].titulo).font(.titulo(19)).multilineTextAlignment(.leading)
                }
                Spacer(minLength: 4)
                Image(systemName: sigue ? "play.fill" : hecha ? "arrow.counterclockwise" : abierta ? "chevron.right" : "lock.fill").font(.system(size: 16, weight: .bold))
            }
            .foregroundStyle(sigue ? .white : Color.tinta)
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .frame(minHeight: 60)
            .background(sigue ? Color.azul : .crema, in: .rect(cornerRadius: 14))
        }
        .buttonStyle(.plain)
        .disabled(!abierta)
        .accessibilityIdentifier("clase-\(i)")
        .accessibilityValue(hecha ? "terminada" : abierta ? "disponible" : "cerrada")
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
