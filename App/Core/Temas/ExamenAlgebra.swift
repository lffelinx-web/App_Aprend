import Foundation

/// El examen de Del español al álgebra.
extension TemaAlgebra {
    var evaluacion: Evaluacion { Self.evaluacion }

    private static let evaluacion = Evaluacion(
        logro: "usas letras para números que no conoces, y escribes y lees expresiones.",
        lugares: [
            .init(.resuelve, [cambiarLaEquis]),
            .init(.resuelve, [sinElParentesis]),
            .init(.resuelve, [juntar]),
            .init(.resuelve, [conElParentesis]),
            .init(.usalo, [entradas, ahorro, edades]),
            .init(.usalo, [hermana, boletoDeNino, dobleMenos]),
            .init(.usalo, [jardin, marco, cancha]),
            .init(.usalo, [datos, taxi, fiesta]),
            .init(.ayuda, [pegoLosNumeros, juntoTodo, restoAlReves, abrioAMedias, soloDosLados]),
            .init(.ayuda, [siempreValeFalso, dobleDeLaSumaFalso, juntarCierto, abrirCierto, dosVecesCierto, numeroSueltoFalso]),
        ])

    // MARK: Resuelve

    private static func cambiarLaEquis() -> Planteo {
        // Si 𝒙 valiera lo mismo que el número de junto, «8(8)» no dejaría ver cuál es la 𝒙.
        let k = Int.random(in: 3...8), x = (4...12).filter { $0 != k }.randomElement()!, b = Int.random(in: 2...9)
        return .escribe("valor", "𝒙 = \(x)", "¿Cuánto es \(k)𝒙 + \(b)?", Cuenta("", k * x + b), porque: "\(k)𝒙 quiere decir \(k) por 𝒙: \(k)(\(x)) + \(b) = \(k * x + b).", clase: 1, muestra: x <= 9 && k == 3 && b <= 5 ? v(x, k, b) : nil)
    }

    private static func sinElParentesis() -> Planteo {
        let k = Int.random(in: 3...8), b = Int.random(in: 2...9)
        return .calcula("abrir", Cuenta("\(k)(𝒙 + \(b)) = \(k)𝒙 +", k * b), porque: "El \(k) multiplica a los dos de adentro. \(k) por 𝒙 es \(k)𝒙, y \(k)(\(b)) = \(k * b).", clase: 6)
    }

    private static func juntar() -> Planteo {
        let a = Int.random(in: 4...9), b = Int.random(in: 2...(a - 1))
        if Int.random(in: 0..<3) == 0 { return .calcula("juntar", Cuenta("\(a)𝒙 − 𝒙 =", a - 1, "𝒙"), porque: "Una 𝒙 sola es 1𝒙. A \(a) les quitas una: \(a) − 1 = \(a - 1).", clase: 7) }
        let suma = Bool.random(), sale = suma ? a + b : a - b
        return .calcula("juntar", Cuenta("\(a)𝒙 \(suma ? "+" : "−") \(b)𝒙 =", sale, "𝒙"), porque: "Es \(a) veces 𝒙 \(suma ? "más" : "menos") \(b) veces 𝒙: \(a) \(suma ? "+" : "−") \(b) = \(sale).", clase: 7)
    }

    private static func conElParentesis() -> Planteo {
        let x = Int.random(in: 3...9), k = Int.random(in: 2...6), b = Int.random(in: 2...8)
        return .escribe("grupo", "𝒙 = \(x)", "¿Cuánto es \(k)(𝒙 + \(b))?", Cuenta("", k * (x + b)), porque: "Primero el paréntesis: \(x) + \(b) = \(x + b). Luego \(k)(\(x + b)) = \(k * (x + b)).", clase: 5, muestra: k <= 3 && b <= 5 ? v(x, k, b, grupos: true) : nil)
    }

    // MARK: Úsalo

    private static func entradas() -> Planteo {
        let k = Int.random(in: 3...6), b = Int.random(in: 3...8) * 5
        return .elige("entradas", de: "dinero", "Una entrada al museo cuesta 𝒙 pesos. Compras \(k) y un mapa de \(b) pesos.", "¿Cómo se escribe lo que pagas?", ["\(k)𝒙 + \(b)", "\(k)(𝒙 + \(b))", "𝒙 + \(k + b)"],
                      porque: "\(k) entradas de 𝒙 pesos son \(k)𝒙. El mapa se paga una sola vez: + \(b).", clase: 2)
    }

    private static func ahorro() -> Planteo {
        let k = Int.random(in: 4...9), b = Int.random(in: 3...9) * 10
        return .elige("ahorro", de: "ahorro", "Tenías \(b) pesos y guardaste 𝒙 pesos cada semana durante \(k) semanas.", "¿Cómo se escribe lo que tienes?", ["\(b) + \(k)𝒙", "\(b) + 𝒙", "\(b)𝒙 + \(k)"],
                      porque: "\(k) semanas de 𝒙 pesos son \(k)𝒙, más los \(b) que ya tenías.", clase: 2)
    }

    private static func edades() -> Planteo {
        let b = Int.random(in: 2...6)
        return .elige("edades", de: "edades", "Luis tiene 𝒙 años. Su mamá tiene el triple de su edad más \(b) años.", "¿Cómo se escribe la edad de la mamá?", ["3𝒙 + \(b)", "𝒙 + 3 + \(b)", "3(𝒙 + \(b))"],
                      porque: "El triple de la edad es 3𝒙. Después se suman los \(b) años.", clase: 2)
    }

    private static func hermana() -> Planteo {
        let b = Int.random(in: 2...6)
        return .elige("hermana", de: "edades", "Leo tiene 𝒙 años. Su hermana tiene \(b) años menos que él.", "¿Cómo se escribe la edad de ella?", ["𝒙 − \(b)", "\(b) − 𝒙", "𝒙 + \(b)"],
                      porque: "A la edad de Leo se le quitan \(b): primero va la 𝒙. Si él tiene 14, ella tiene 14 − \(b) = \(14 - b).", clase: 3)
    }

    private static func boletoDeNino() -> Planteo {
        let b = Int.random(in: 1...4) * 5
        return .elige("nino", de: "viaje", "Un boleto cuesta 𝒙 pesos. Los niños pagan la mitad, más \(b) pesos de seguro.", "¿Cómo se escribe lo que paga un niño?", ["𝒙 ÷ 2 + \(b)", "2𝒙 + \(b)", "2 ÷ 𝒙 + \(b)"],
                      porque: "La mitad es dividir el precio entre 2: 𝒙 ÷ 2. Luego se suman los \(b) del seguro.", clase: 3)
    }

    private static func dobleMenos() -> Planteo {
        let b = Int.random(in: 3...9)
        return .elige("doble", de: "puntos", "El lunes ganaste 𝒙 puntos. El martes ganaste \(b) menos que el doble del lunes.", "¿Cómo se escribe lo del martes?", ["2𝒙 − \(b)", "\(b) − 2𝒙", "2(𝒙 − \(b))"],
                      porque: "El doble del lunes es 2𝒙, y a eso se le quitan \(b).", clase: 3)
    }

    private static func jardin() -> Planteo {
        let b = Int.random(in: 3...9)
        return .elige("jardin", de: "terreno", "Un jardín rectangular mide 𝒙 metros de largo y \(b) metros de ancho.", "¿Cómo se escribe su perímetro?", ["2𝒙 + \(2 * b)", "𝒙 + \(b)", "\(b)𝒙"],
                      porque: "Son cuatro lados: 𝒙 + \(b) + 𝒙 + \(b). Quedan 2𝒙, y \(b) + \(b) = \(2 * b).", clase: 8)
    }

    private static func marco() -> Planteo {
        let b = Int.random(in: 3...9)
        return .elige("marco", de: "taller", "Una bandera triangular tiene dos lados de 𝒙 centímetros y uno de \(b) centímetros.", "¿Cómo se escribe su perímetro?", ["2𝒙 + \(b)", "𝒙 + \(b)", "2𝒙 + \(2 * b)"],
                      porque: "Son tres lados: 𝒙 + 𝒙 + \(b). Las dos 𝒙 se juntan: 2𝒙 + \(b).", clase: 8)
    }

    private static func cancha() -> Planteo {
        let b = Int.random(in: 2...6)
        return .elige("cancha", de: "deporte", "Una cancha es un cuadrado. Cada lado mide 𝒙 + \(b) metros.", "¿Cómo se escribe su perímetro?", ["4𝒙 + \(4 * b)", "4𝒙 + \(b)", "2𝒙 + \(2 * b)"],
                      porque: "Son cuatro lados iguales: 4(𝒙 + \(b)). Al abrir el paréntesis, 4(\(b)) = \(4 * b): queda 4𝒙 + \(4 * b).", clase: 8)
    }

    private static func datos() -> Planteo {
        let k = Int.random(in: 2...6) * 5, b = Int.random(in: 5...9) * 10
        return .elige("datos", de: "telefono", "Un plan de celular cuesta \(k)𝒙 + \(b) pesos, y 𝒙 son los gigas que usas.", "¿Qué quiere decir el \(b)?", ["Lo que pagas aunque no uses gigas", "Lo que cuesta cada giga", "Los gigas que usaste"],
                      porque: "El \(b) no va con la 𝒙: se paga siempre. El \(k) sí va con la 𝒙: es el precio de cada giga.", clase: 4)
    }

    private static func taxi() -> Planteo {
        let k = Int.random(in: 6...9), b = Int.random(in: 10...20)
        return .elige("taxi", de: "viaje", "Un viaje en taxi cuesta \(k)𝒙 + \(b) pesos, y 𝒙 son los kilómetros.", "¿Qué quiere decir el \(k)?", ["Lo que cuesta cada kilómetro", "Lo que cobra por subir", "Los kilómetros que recorre"],
                      porque: "El \(k) multiplica a los kilómetros: es el precio de cada uno. El \(b) se paga una sola vez.", clase: 4)
    }

    private static func fiesta() -> Planteo {
        let k = Int.random(in: 4...9) * 10, b = Int.random(in: 5...9) * 100
        return .elige("fiesta", de: "comida", "Una fiesta cuesta \(k)𝒙 + \(b) pesos, y 𝒙 son los invitados.", "¿Qué quiere decir \(k)𝒙?", ["Lo que cuestan todos los invitados", "Lo que cuesta un invitado", "Lo que cuesta el salón vacío"],
                      porque: "\(k) pesos es lo de cada invitado. Por 𝒙 invitados, es lo de todos.", clase: 4)
    }

    // MARK: Ayuda a Estela

    private static func pegoLosNumeros() -> Planteo {
        let k = Int.random(in: 2...6), x = (3...9).filter { $0 != k }.randomElement()!
        return .corrige("pegar", "Con 𝒙 = \(x), calculé \(k)𝒙 y me salió \(k)\(x).", error: "Pegó los números", otras: ["Sumó en vez de multiplicar", "Puso otro número en la 𝒙"],
                        arregla: "si 𝒙 = \(x)", Cuenta("\(k)𝒙 =", k * x), porque: "\(k)𝒙 quiere decir \(k) veces 𝒙: \(k)(\(x)) = \(k * x).", clase: 1, muestra: k <= 3 ? v(x, k, 0) : nil)
    }

    private static func juntoTodo() -> Planteo {
        let a = Int.random(in: 2...5), b = Int.random(in: 2...6), x = (3...6).filter { $0 != a }.randomElement()!
        return .corrige("juntar", "Hice más corta \(a)𝒙 + \(b) y me quedó \(a + b)𝒙.", error: "Juntó la 𝒙 con el número solo", otras: ["Pegó los números", "Se le olvidó el \(b)"],
                        arregla: "si 𝒙 = \(x)", Cuenta("\(a)𝒙 + \(b) =", a * x + b), porque: "\(a)(\(x)) + \(b) = \(a * x + b), pero \(a + b)𝒙 daría \((a + b) * x). El \(b) no lleva 𝒙, así que va aparte.", clase: 7, muestra: a <= 3 && b <= 5 ? v(x, a, b) : nil)
    }

    private static func restoAlReves() -> Planteo {
        let b = Int.random(in: 3...7), x = b + Int.random(in: 2...8)
        return .corrige("resta", "Traduje «\(b) menos que un número» como \(b) − 𝒙.", error: "Puso la resta al revés", otras: ["Restó en vez de sumar", "Se le olvidó la 𝒙"],
                        arregla: "el número es \(x)", Cuenta("\(b) menos que \(x):", x - b), porque: "Los \(b) se le quitan al número: 𝒙 − \(b). Con el \(x), \(x) − \(b) = \(x - b).", clase: 3)
    }

    private static func abrioAMedias() -> Planteo {
        let k = Int.random(in: 2...7), b = Int.random(in: 2...8)
        return .corrige("abrir", "Abrí \(k)(𝒙 + \(b)) y me quedó \(k)𝒙 + \(b).", error: "No multiplicó el \(b)", otras: ["Se le olvidó la 𝒙", "Pegó los números"],
                        arregla: "¿cuánto se suma?", Cuenta("\(k)(𝒙 + \(b)) = \(k)𝒙 +", k * b), porque: "El \(k) multiplica a los dos de adentro: \(k)(\(b)) = \(k * b).", clase: 6)
    }

    private static func soloDosLados() -> Planteo {
        let b = Int.random(in: 2...9)
        return .corrige("lados", "Un rectángulo mide 𝒙 y \(b). Su perímetro es 𝒙 + \(b).", error: "Solo sumó dos lados", otras: ["Multiplicó los lados", "Se le olvidó el \(b)"],
                        arregla: "¿cuánto se suma?", Cuenta("Perímetro: 2𝒙 +", 2 * b), porque: "Son 4 lados: 𝒙 + \(b) + 𝒙 + \(b). Quedan 2𝒙, y \(b) + \(b) = \(2 * b).", clase: 8)
    }

    private static func siempreValeFalso() -> Planteo {
        let a = Int.random(in: 3...9)
        return .razon("siempre", "Ayer 𝒙 valía \(a), así que hoy también vale \(a).", cierto: false, motivo: "En cada problema puede cambiar.", otros: ["Cada letra tiene su número fijo.", "Una 𝒙 sola siempre vale 1."],
                      porque: "La 𝒙 guarda el lugar de un número que no conoces. En otro problema puede ser otro.", clase: 0)
    }

    private static func dobleDeLaSumaFalso() -> Planteo {
        let b = Int.random(in: 3...5)
        return .razon("doble suma", "«El doble de la suma de un número y \(b)» es 2𝒙 + \(b).", cierto: false, motivo: "La suma lleva paréntesis.", otros: ["Doble quiere decir 2𝒙.", "Se escribe \(b)𝒙 + 2."],
                      porque: "Se duplica toda la suma: 2(𝒙 + \(b)). Con un 4 da 2(\(4 + b)) = \(2 * (4 + b)); en cambio, 2𝒙 + \(b) da \(8 + b).", clase: 5, muestra: v(4, 2, b, grupos: true))
    }

    private static func juntarCierto() -> Planteo {
        let a = Int.random(in: 2...6), b = Int.random(in: 2...6)
        return .razon("juntar bien", "\(a)𝒙 + \(b)𝒙 es lo mismo que \(a + b)𝒙.", cierto: true, motivo: "Son veces del mismo número.", otros: ["Siempre se suma todo lo que ves.", "La 𝒙 vale 1, así que da igual."],
                      porque: "\(a) veces 𝒙 y \(b) veces 𝒙 son \(a + b) veces 𝒙. Con un 10: \(a * 10) + \(b * 10) = \((a + b) * 10).", clase: 7)
    }

    private static func abrirCierto() -> Planteo {
        let k = Int.random(in: 2...5), b = Int.random(in: 2...6)
        return .razon("abrir bien", "\(k)(𝒙 + \(b)) es lo mismo que \(k)𝒙 + \(k * b).", cierto: true, motivo: "El \(k) multiplica a los de adentro.", otros: ["Los paréntesis no cambian nada.", "El \(k) solo multiplica a la 𝒙."],
                      porque: "\(k) por 𝒙 es \(k)𝒙, y \(k)(\(b)) = \(k * b). Los dos de adentro se multiplican.", clase: 6)
    }

    private static func dosVecesCierto() -> Planteo {
        let x = Int.random(in: 3...9)
        return .razon("dos veces", "𝒙 + 𝒙 es lo mismo que 2𝒙.", cierto: true, motivo: "2𝒙 quiere decir 2 veces 𝒙.", otros: ["Sumar y multiplicar es lo mismo.", "La 𝒙 siempre vale 2."],
                      porque: "Con un \(x): \(x) + \(x) = \(2 * x), y 2(\(x)) = \(2 * x). Pasa con cualquier número.", clase: 1, muestra: v(x, 2, 0))
    }

    private static func numeroSueltoFalso() -> Planteo {
        let k = Int.random(in: 3...6), b = (2...9).filter { $0 != k }.randomElement()!
        return .razon("leer", "En \(k)𝒙 + \(b), el \(b) también se multiplica por la 𝒙.", cierto: false, motivo: "Solo el \(k) va junto a la 𝒙.", otros: ["Todos los números van con la 𝒙.", "En \(k)𝒙 no se multiplica nada."],
                      porque: "\(k)𝒙 es \(k) por 𝒙, y al final se suma \(b). Con un 2: \(k)(2) + \(b) = \(k * 2 + b).", clase: 4)
    }
}
