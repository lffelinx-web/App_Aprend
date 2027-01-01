import Foundation

// Círculo, perímetro y área: cubrir una figura.
extension Leccion {
    static let lasLosetas = Leccion(
        titulo: "Las losetas",
        saludo: "Hoy le vamos a poner piso nuevo a un patio.",
        promesa: "Vas a saber cuánto cubre un rectángulo sin contar uno por uno.",
        idea: "El área es lo que cubres: base × altura.",
        pasos: [
            Paso(frases: [
                Frase("Vas a cubrir este patio con *losetas*. ¿Cuántas compras?", juntar(Trazo.patio(x: 46, y: 110, 5, 3, lado: 50, losetas: 0), [.loseta(46, 210, 50), .texto("¿cuántas?", 196, 200, 38, .amarillo, en: 0.6)]).fijos, ve: "Un patio vacío. En una esquina hay una loseta."),
                Frase("Lo que hay que cubrir se llama ~área~.", [.texto("área", 171, 340, 64, .rosa)], ve: "Área."),
                Frase("Sirve para comprar *piso, pintura, pasto o tela*.", [.texto("piso · pintura · pasto", 171, 386, 28)], ve: "Piso, pintura y pasto."),
            ]),
            Paso(frases: [
                Frase("Para contar parejo, usamos *cuadritos iguales*.", juntar([.loseta(106, 70, 130)], [.texto("1 m", 171, 236, 34), .texto("1 m", 70, 146, 34)]).fijos, ve: "Un cuadrado que mide 1 metro de cada lado."),
                Frase("Este mide 1 metro por lado: es ~un metro cuadrado~.", [.texto("1 m²", 171, 320, 68, .rosa)], ve: "1 metro cuadrado. Se escribe con un 2 chiquito."),
                Frase("En una hoja usas cuadritos de 1 cm: *centímetros cuadrados*.", [.loseta(96, 352, 26), .texto("1 cm²", 190, 380, 40, .amarillo)], ve: "Un cuadrito chico. 1 centímetro cuadrado."),
            ]),
            Paso(frases: [
                Frase("Puedes contarlas una por una: *son 15*.", juntar(Trazo.patio(x: 46, y: 70, 5, 3, lado: 50, losetas: 0), [.linea("M96 70v150M146 70v150M196 70v150M246 70v150M46 120h250M46 170h250", grosor: 3, en: 0.4, dura: 0.4)], contadas).fijos, ve: "El patio con sus 15 losetas numeradas."),
                Frase("Pero si fueran 200, ~te cansas y te equivocas~.", [.texto("200 losetas…", 171, 300, 46, .rosa), .texto("¿hay otra forma?", 171, 360, 34, en: 0.5)], ve: "200 losetas. ¿Hay otra forma?"),
            ]),
            Paso(frases: [
                Frase("Mira una sola fila: *caben 5*.", juntar(Trazo.patio(x: 46, y: 60, 5, 3, lado: 50, losetas: 5), [.texto("5", 316, 96, 40, .amarillo, en: 0.6)]).fijos, ve: "El patio con solo la fila de arriba cubierta: 5 losetas."),
                Frase("Y hay ~3 filas iguales~: 5, 5 y 5.", juntar(Trazo.filas(x: 46, y: 60, 5, desde: 1, hasta: 3, lado: 50, .rosa), [.texto("5", 316, 146, 40, .rosa, en: 0.3), .texto("5", 316, 196, 40, .rosa, en: 0.6)]).fijos, ve: "Las otras dos filas, también de 5."),
                Frase("5 por fila, 3 veces. Eso es multiplicar: *5 × 3 = 15*.", [.texto("5 + 5 + 5", 171, 286, 44), .texto("5 × 3 = 15", 171, 356, 58, .amarillo, en: 0.6)], ve: "5 más 5 más 5 es 5 por 3: 15."),
            ]),
            Paso(frases: [
                Frase("Ya no necesitas dibujarlas. Si mide *5 m* de largo, caben 5.", juntar(Trazo.patio(x: 66, y: 60, 5, 3, lado: 42, losetas: 0), [.texto("5 m", 171, 226, 38, .amarillo, en: 0.6)]).fijos, ve: "Un patio vacío que mide 5 metros de largo."),
                Frase("Y si mide ~3 m~ de alto, caben 3 filas.", [Trazo.texto("3 m", 34, 134, 34, .rosa)].fijos, ve: "Mide 3 metros de alto."),
                Frase("Área: *base* por ~altura~. Son 15 metros cuadrados.", [.texto("base", 82, 296, 40, .amarillo), .texto("×", 148, 296, 40), .texto("altura", 226, 296, 40, .rosa), .texto("5 × 3 = 15 m²", 171, 366, 50, en: 0.6)], ve: "Base por altura. 5 por 3 es igual a 15 metros cuadrados."),
            ]),
            Paso(frases: [
                Frase("Si lo rodeas con un listón, mides ~la orilla~.", juntar(Trazo.liston(x: 66, y: 60, 5, 3, lado: 42), [.texto("5 + 3 + 5 + 3 = 16 m", 171, 236, 34, .rosa, en: 0.9)]).fijos, ve: "Un listón rosa rodea el patio. 5 más 3 más 5 más 3 es 16 metros."),
                Frase("Eso es el ~perímetro~. El área es *lo de adentro*.", juntar(Trazo.filas(x: 66, y: 60, 5, desde: 0, hasta: 3, lado: 42, .amarillo), [.texto("adentro: 15 m²", 171, 286, 36, .amarillo, en: 0.7)]).fijos, ve: "Adentro, las 15 losetas: 15 metros cuadrados."),
                Frase("Por eso uno va en ~metros~ y el otro en *metros cuadrados*.", [.texto("m", 110, 370, 60, .rosa), .texto("m²", 230, 370, 60, .amarillo)], ve: "Metros para la orilla y metros cuadrados para lo de adentro."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("Si dos patios llevan el mismo listón, ¿llevan las mismas losetas?", juntar(Trazo.liston(x: 36, y: 50, 5, 3, lado: 38), Trazo.liston(x: 36, y: 250, 7, 1, lado: 38, en: 0.9), [.texto("5 + 3 + 5 + 3 = 16 m", 171, 208, 31, .rosa, en: 0.5), .texto("7 + 1 + 7 + 1 = 16 m", 171, 334, 31, .rosa, en: 1.4)]), ve: "Dos patios rodeados con 16 metros de listón. Uno mide 5 por 3 y el otro, 7 por 1."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Aquí caben *15 losetas*…", juntar(Trazo.liston(x: 36, y: 60, 5, 3, lado: 38), Trazo.filas(x: 36, y: 60, 5, desde: 0, hasta: 3, lado: 38, .amarillo, en: 0.3), [.texto("5 × 3", 284, 104, 34, en: 0.9), .texto("15", 284, 154, 50, .amarillo, en: 1.1)]).fijos, ve: "El patio de 5 por 3 con 15 losetas."),
                Frase("…y aquí, con el mismo listón, ~¡solo 7!~", juntar(Trazo.liston(x: 36, y: 230, 7, 1, lado: 38), Trazo.filas(x: 36, y: 230, 7, desde: 0, hasta: 1, lado: 38, .amarillo, en: 0.3), [.texto("7 × 1 = 7", 171, 316, 40, .amarillo, en: 0.7)]).fijos, ve: "El patio de 7 por 1 con 7 losetas."),
                Frase("Son dos medidas distintas: *una no te dice la otra*.", [.texto("orilla", 82, 384, 36, .rosa), .texto("no es", 164, 384, 26), .texto("adentro", 262, 384, 36, .amarillo)], ve: "La orilla no es lo mismo que lo de adentro."),
            ], cara: .sorpresa),
            Paso(frases: [
                Frase("Un patio mide *6 m por 2 m*. ¿Cuántas losetas lleva? Tócalo.", juntar(Trazo.patio(x: 81, y: 40, 6, 2, lado: 30, losetas: 0), [.texto("6 m", 171, 130, 26, .amarillo), .texto("2 m", 52, 80, 26, .amarillo)], ["16", "8", "12"].enumerated().map { i, t in .texto(t, 206, 214 + Double(i) * 76, 46, en: 0.5 + Double(i) * 0.2) }), ve: "Un patio de 6 metros por 2 metros. Las opciones son 16, 8 y 12."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(110, 200), (110, 276), (110, 352)], correcto: 2, marca: "sí", bien: "¡Eso! 2 filas de 6 son 12.", casi: "Casi. ¿Cuántas caben en una fila? ¿Y cuántas filas hay?"), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Jala la esquina: haz un patio de 12 losetas", tipo: .patio(Patio(losetas: 12)),
                      guia: "Fíjate cuántas van en una fila y cuántas filas hay.", casi: "Casi. Multiplica las de una fila por las filas.", bien: "12 losetas. ¡Y hay varias formas de lograrlo!"),
            Ejercicio(instruccion: "¿Cuántas losetas lleva todo el patio?", tipo: .mira(Lamina(Trazo.patioAMedias(x: 72, y: 12, 7, 4, lado: 28), ve: "Un patio con losetas solo en la fila de arriba y en la columna de la izquierda: 7 en la fila y 4 filas."), .escribir([Cuenta("En una fila:", 7), Cuenta("Filas:", 4), Cuenta("En total:", 28)])),
                      guia: "Solo se ven una fila y una columna. Con eso alcanza.", casi: "Casi. Cuenta otra vez, con la loseta de la esquina.", bien: "4 filas de 7: 28 losetas, sin dibujarlas todas."),
            Ejercicio(instruccion: "¿Cuál es el área de esta pared?", tipo: .mira(Lamina(juntar(Trazo.patio(x: 87, y: 14, 8, 5, lado: 20, losetas: 0), [.texto("8 m", 167, 140, 26, .amarillo), .texto("5 m", 54, 74, 26, .amarillo)]), ve: "Una pared de 8 metros de base y 5 metros de altura."), .escribir([Cuenta("Área:", 40, " m²")])),
                      guia: "Imagina las losetas: ¿cuántas por fila y cuántas filas?", casi: "Casi. Para cubrir se multiplica: base × altura.", bien: "8 × 5 = 40 metros cuadrados de pintura."),
            Ejercicio(instruccion: "Haz un patio de 12 losetas y 16 m de listón", tipo: .patio(Patio(losetas: 12, liston: 16)),
                      guia: "Prueba los patios de 12 y suma su orilla.", casi: "Casi. Busca otro patio que también lleve 12.", bien: "6 × 2 = 12 losetas, y 6 + 2 + 6 + 2 = 16 m."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Mi cuarto mide 4 m por 3 m. Su área es 14 m².", dibujo: nil, error: "Midió la orilla, no lo de adentro", otras: ["Contó una fila de más", "Midió un solo lado"],
                arregla: "¿Cuántos metros cuadrados cubre?", .escribir([Cuenta("4 × 3 =", 12, " m²")]), guia: "Son 3 filas de 4.")),
                      guia: "4 + 3 + 4 + 3 son 14. ¿Qué mide eso?", casi: "Casi. Mira de dónde sale el 14: sumó los cuatro lados.", bien: "¡Listo! 14 m es su orilla; 12 m², lo que cubre."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.liston(x: 26, y: 24, 5, 3, lado: 28), Trazo.filas(x: 26, y: 24, 5, desde: 0, hasta: 3, lado: 28, .amarillo), [.texto("área: 5 × 3", 256, 46, 24, .amarillo), .texto("= 15 m²", 256, 78, 26, .amarillo), .texto("orilla: 16 m", 256, 116, 23, .rosa)]),
            descripcion: "Un patio de 5 por 3. Adentro caben 15 metros cuadrados; su orilla mide 16 metros.",
            ideas: [.init(titulo: "Área de un rectángulo: base × altura.", detalle: "5 en cada fila y 3 filas: 15 m²"), .init(titulo: "Área es adentro; perímetro, la orilla.", detalle: "El área va en m²; la orilla, en m")],
            errorComun: "Sumar los lados cuando te piden el área."),
        sigue: "Sigue: ¿y si el patio está inclinado?")

    /// Las 15 losetas, numeradas.
    private static let contadas: [Trazo] = (0..<15).map { i in .texto("\(i + 1)", 71 + Double(i % 5) * 50, 105 + Double(i / 5) * 50, 29, .amarillo, en: 0.8 + Double(i) * 0.12) }
}

// MARK: Dibujos con gis

extension Trazo {
    /// Una loseta: un cuadrito relleno que deja una orillita.
    static func loseta(_ x: Double, _ y: Double, _ lado: Double, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> Trazo {
        let o = max(1.5, lado * 0.04), l = lado - 2 * o
        return Trazo(forma: .relleno("M\(x + o) \(y + o)h\(l)v\(l)h-\(l)z"), tinta: tinta, inicio: inicio, duracion: 0.2)
    }

    /// Filas completas de losetas, de una a otra.
    static func filas(x: Double, y: Double, _ base: Int, desde: Int, hasta: Int, lado: Double, _ tinta: Tinta, en inicio: Double = 0) -> [Trazo] {
        (desde..<hasta).flatMap { f in (0..<base).map { c in loseta(x + Double(c) * lado, y + Double(f) * lado, lado, tinta, en: inicio + Double(f - desde) * 0.3 + Double(c) * 0.05) } }
    }

    /// Un patio visto desde arriba, con sus losetas. `losetas` son cuántas se ponen, de izquierda a derecha y de arriba abajo; si no se dice, todas.
    static func patio(x: Double, y: Double, _ base: Int, _ altura: Int, lado: Double, losetas: Int? = nil, en inicio: Double = 0) -> [Trazo] {
        let w = Double(base) * lado, h = Double(altura) * lado
        return [linea("M\(x) \(y)h\(w)v\(h)h-\(w)z", grosor: 5, en: inicio, dura: 0.5)]
            + (0..<(losetas ?? base * altura)).map { i in loseta(x + Double(i % base) * lado, y + Double(i / base) * lado, lado, en: inicio + 0.3 + Double(i) * 0.03) }
    }

    /// El mismo patio, rodeado con listón.
    static func liston(x: Double, y: Double, _ base: Int, _ altura: Int, lado: Double, en inicio: Double = 0) -> [Trazo] {
        let w = Double(base) * lado + 8, h = Double(altura) * lado + 8
        return [linea("M\(x - 4) \(y - 4)h\(w)v\(h)h-\(w)z", .rosa, grosor: 8, en: inicio, dura: 0.8)]
    }

    /// Un patio con losetas solo en la fila de arriba y en la columna de la izquierda.
    static func patioAMedias(x: Double, y: Double, _ base: Int, _ altura: Int, lado: Double) -> [Trazo] {
        patio(x: x, y: y, base, altura, lado: lado, losetas: base) + (1..<altura).map { loseta(x, y + Double($0) * lado, lado) }
    }
}
