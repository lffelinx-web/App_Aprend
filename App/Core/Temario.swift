import Foundation

/// Un lugar en el camino. Si `tema` es nil, todavía está en preparación.
struct Parada {
    let grado: Int
    let numero: Int
    let nombre: String
    let tema: (any Tema)?
}

/// 12 temas por grado, basados en el Programa Sintético de la Fase 6 (SEP, Plan 2022).
enum Temario {
    /// Para publicar un tema nuevo basta con agregarlo aquí; se une al camino por su nombre.
    static let construidos: [any Tema] = [TemaSignos(), TemaFracciones(), TemaJerarquia(), TemaSucesiones(), TemaAlgebra(),
                                          TemaEcuaciones(), TemaProporciones(), TemaGraficas()]

    /// Temas a medio hacer. Solo se abren desde las pruebas («-ir angulos 0»): no salen en el camino ni en lo que se publica.
    #if DEBUG
    static let enObra: [any Tema] = [TemaAngulos()]
    #else
    static let enObra: [any Tema] = []
    #endif

    private static let nombres = [
        ["Números con signo", "Fracciones y decimales", "Operaciones y jerarquía", "Sucesiones", "Del español al álgebra", "Ecuaciones lineales",
         "Proporciones y porcentajes", "Gráficas y rectas", "Ángulos y trazos", "Triángulos y cuadriláteros", "Círculo, perímetro y área", "Datos y azar"],
        ["Divisores y primos", "Potencias y raíces", "Sucesiones cuadráticas", "Álgebra con áreas", "Desigualdades", "Sistemas de ecuaciones",
         "Proporción inversa", "Polígonos y teselados", "Ángulos y áreas en el círculo", "Conversión de unidades", "Gráficas y dispersión", "Probabilidad experimental"],
        ["Fórmulas con letras", "Cuadráticas: factorizar", "Cuadráticas: fórmula general", "Variación y gráficas", "Reparto proporcional", "Congruencia y semejanza",
         "Cuerpos y desarrollos planos", "Volumen", "Teorema de Pitágoras", "Trigonometría", "Comparar datos", "Probabilidad de eventos"],
    ]

    /// `grados[0]` es 1.º
    static let grados: [[Parada]] = nombres.enumerated().map { g, lista in
        lista.enumerated().map { i, nombre in
            Parada(grado: g + 1, numero: i + 1, nombre: nombre, tema: construidos.first { $0.nombre == nombre })
        }
    }

    static func tema(_ id: String) -> (any Tema)? { (construidos + enObra).first { $0.id == id } }

    static func parada(_ id: String) -> Parada? { grados.joined().first { $0.tema?.id == id } }

    static func anterior(a parada: Parada) -> Parada? {
        parada.numero > 1 ? grados[parada.grado - 1][parada.numero - 2] : nil
    }

    static func siguiente(a parada: Parada) -> Parada? {
        parada.numero < 12 ? grados[parada.grado - 1][parada.numero] : nil
    }
}
