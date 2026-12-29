import Foundation

/// Un ejercicio de una clase ya terminada, para practicarlo sin calificación.
struct Reto {
    let tema: any Tema
    let clase: Int
    let ejercicio: Int

    var leccion: Leccion { tema.clases[clase] }
}

/// Una vuelta de práctica: mezcla ejercicios de las clases que ya se tomaron.
enum Practica {
    static let cuantos = 5
    /// Lugares reservados para lo que costó trabajo; el resto sale al azar.
    static let deRepaso = 2

    static func retos<G: RandomNumberGenerator>(_ progreso: Progreso, con azar: inout G) -> [Reto] {
        var repaso: [(any Tema, Int)] = [], otras: [(any Tema, Int)] = []
        for tema in Temario.construidos {
            let avance = progreso[tema.id]
            for clase in avance.hechas.sorted() where tema.clases.indices.contains(clase) {
                if avance.repasar.contains(clase) { repaso.append((tema, clase)) } else { otras.append((tema, clase)) }
            }
        }
        repaso.shuffle(using: &azar)
        otras.shuffle(using: &azar)
        let clases = Array(repaso.prefix(deRepaso)) + otras + Array(repaso.dropFirst(deRepaso))
        guard !clases.isEmpty else { return [] }

        // Primero un ejercicio de cada clase; si hay pocas clases, se da otra vuelta con uno distinto.
        // Los que continúan al anterior («Ahora con…») se dejan para el final, porque sueltos suenan raro.
        let ordenes = clases.map { tema, clase in
            let ejercicios = tema.clases[clase].ejercicios, orden = ejercicios.indices.shuffled(using: &azar)
            return orden.filter { !ejercicios[$0].continua } + orden.filter { ejercicios[$0].continua }
        }
        var retos: [Reto] = [], vuelta = 0
        while retos.count < cuantos, ordenes.contains(where: { $0.count > vuelta }) {
            for (i, (tema, clase)) in clases.enumerated() where retos.count < cuantos && ordenes[i].count > vuelta {
                retos.append(Reto(tema: tema, clase: clase, ejercicio: ordenes[i][vuelta]))
            }
            vuelta += 1
        }
        return retos.shuffled(using: &azar)
    }

    static func retos(_ progreso: Progreso) -> [Reto] {
        var azar = SystemRandomNumberGenerator()
        return retos(progreso, con: &azar)
    }
}
