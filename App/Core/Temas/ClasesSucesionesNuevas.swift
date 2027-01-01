import Foundation

// Sucesiones: las clases que se agregaron para no dar nada por sabido.
extension Leccion {
    static let delMasAlPor = Leccion(
        titulo: "Del + al ×",
        saludo: "Sumar de 3 en 3 veinte veces cansa. Hoy hay atajo.",
        promesa: "Vas a convertir lo que aumenta en una multiplicación.",
        idea: "Lo que aumenta es lo que multiplica.",
        pasos: [
            Paso(frases: [
                Frase("Mira estas figuras: *3, 6 y 9* fichas.", figuras.fijos, ve: "Tres figuras: una columna de 3 fichas, dos columnas y tres columnas. Debajo, 3, 6 y 9."),
                Frase("Cada vez se agrega ~una columna de 3~.", [.linea("M58 236Q94 276 128 238", .rosa, en: 0), .texto("+ 3", 92, 304, 38, .rosa, en: 0.3), .linea("M140 236Q196 276 246 238", .rosa, en: 0.6), .texto("+ 3", 194, 304, 38, .rosa, en: 0.9)], ve: "Entre una figura y la siguiente, + 3."),
            ]),
            Paso(frases: [
                Frase("En la figura 4 hay *4 columnas de 3*.", juntar(Trazo.columnas(4, de: 3, x: 108, y: 60, paso: 42), [.texto("3 + 3 + 3 + 3", 171, 226, 48, en: 0.9)]).fijos, ve: "Cuatro columnas de 3 fichas. 3 + 3 + 3 + 3."),
                Frase("Sumar 4 veces el 3 es ~multiplicar~: 4 por 3.", [.texto("4 × 3 = 12", 171, 326, 64, .rosa)], ve: "4 × 3 = 12."),
            ]),
            Paso(frases: [
                Frase("El lugar te dice *cuántas columnas* hay.", [.texto("lugar × 3", 171, 130, 66, .amarillo)], ve: "Lugar × 3."),
                Frase("¿Y la figura 20? ~20 por 3~: 60 fichas.", [.texto("20 × 3 = 60", 171, 270, 60, .rosa)], ve: "20 × 3 = 60."),
            ]),
            Paso(frases: [
                Frase("Si va *de 3 en 3*, la regla lleva por 3.", [.texto("+ 3", 80, 130, 60, .amarillo), .flecha(136, 112, 186, 112, .gis, en: 0.4), .texto("× 3", 250, 130, 60, .amarillo, en: 0.7)], ve: "+ 3 se vuelve × 3."),
                Frase("Si va ~de 5 en 5~, lleva por 5.", [.texto("+ 5", 80, 260, 60, .rosa), .flecha(136, 242, 186, 242, .gis, en: 0.4), .texto("× 5", 250, 260, 60, .rosa, en: 0.7)], ve: "+ 5 se vuelve × 5."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es la regla de *4, 8, 12, 16*? Tócala.", juntar([.texto("4  8  12  16", 171, 78, 54, .amarillo)], opciones(["lugar + 4", "lugar × 8", "lugar × 4"])), ve: "4, 8, 12 y 16. Abajo, lugar + 4, lugar × 8 y lugar × 4."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(284, 164), (284, 248), (284, 332)], correcto: 2, marca: "sí",
                              bien: "¡Eso! Va de 4 en 4: 1 × 4, 2 × 4, 3 × 4…", casi: "Casi. ¿De cuánto en cuánto va? Eso multiplica.")),
            Paso(voz: .estela, frases: [
                Frase("5, 8, 11 también va de 3 en 3. ¿Es lugar × 3?", [.texto("5  8  11", 171, 160, 72), .texto("¿lugar × 3?", 171, 280, 56, .rosa, en: 0.6)], ve: "5, 8 y 11. ¿Lugar × 3?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Casi. Con lugar × 3 salen *3, 6 y 9*.", juntar([.texto("× 3", 48, 110, 36, .amarillo)], fila([3, 6, 9], y: 116, .amarillo)).fijos, ve: "Con × 3: 3, 6 y 9."),
                Frase("Y en la lista siempre hay ~2 más~.", juntar([.texto("lista", 48, 270, 32)], fila([5, 8, 11], y: 276, .gis), (0..<3).flatMap { i -> [Trazo] in
                    let x = 130 + Double(i) * 80
                    return [.flecha(x - 14, 134, x - 14, 214, .rosa, en: 0.6 + Double(i) * 0.3), .texto("+2", x + 16, 186, 30, .rosa, en: 0.8 + Double(i) * 0.3)]
                }).fijos, ve: "La lista: 5, 8 y 11. A cada uno se le suma 2."),
                Frase("Ese *extra* también va en la regla. Es la próxima clase.", [.texto("lugar × 3 + ¿?", 171, 366, 50, .amarillo)], ve: "Lugar × 3 + un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("Ojo: en 3, 6, 9 *el primero* y lo que aumenta son iguales.", juntar(terna([3, 6, 9], y: 100), [.texto("+ 3", 284, 98, 44, .amarillo, en: 0.6), .encerrar(x: 52, y: 84, .amarillo, en: 0.9)]).fijos, ve: "3, 6 y 9, con el 3 del principio encerrado. Aumenta 3."),
                Frase("Pasa porque ahí no hay extra. En 5, 8, 11 *aumenta 3*, no 5.", juntar(terna([5, 8, 11], y: 210), [.texto("+ 3", 284, 208, 44, .amarillo, en: 0.6)]).fijos, ve: "5, 8 y 11. Aumenta 3."),
                Frase("Con × 5 saldría 5, 10, 15. ~Multiplica lo que aumenta~.", juntar(terna([5, 10, 15], y: 330, .rosa), [.texto("× 5", 284, 328, 44, .rosa, en: 0.3), .linea("M24 334L318 294", grosor: 6, en: 0.9, dura: 0.3)]), ve: "5, 10 y 15 con × 5, tachado: esa no es la lista."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Usa la regla: lugar × 3", tipo: .escribir([Cuenta("Lugar 5:", 15), Cuenta("Lugar 10:", 30), Cuenta("Lugar 50:", 150)]),
                      guia: "En el lugar 5 hay 5 columnas de 3.", casi: "Casi. Multiplica el lugar por 3.", bien: "15, 30 y 150."),
            Ejercicio(instruccion: "¿Cuál es la regla de 6, 12, 18, 24?", tipo: .elegir(["Lugar + 6", "Lugar × 12", "Lugar × 6"], correcta: 2),
                      guia: "¿De cuánto en cuánto va?", casi: "Casi. Prueba con el lugar 2: debe dar 12.", bien: "1 × 6, 2 × 6, 3 × 6…"),
            Ejercicio(instruccion: "Arma la regla de 7, 14, 21, 28", tipo: .regla(Regla(por: 7, mas: 0)),
                      guia: "Mueve lo que multiplica. El extra es 0.", casi: "Casi. Compara tu lista con la que buscas.", bien: "Va de 7 en 7, y no hay extra: lugar × 7."),
            Ejercicio(instruccion: "Llega lejos en 4, 8, 12, 16…", tipo: .escribir([Cuenta("Aumenta de", 4), Cuenta("Lugar 12:", 48), Cuenta("Lugar 30:", 120)]),
                      guia: "Primero mira cuánto aumenta: eso multiplica al lugar.", casi: "Casi. Va de 4 en 4: la regla es lugar × 4.", bien: "12 × 4 = 48 y 30 × 4 = 120, sin escribir la lista."),
            Ejercicio(instruccion: "¿Qué lista sale con lugar × 4, sin extra?", tipo: .elegir(["4, 8, 12", "5, 9, 13", "4, 5, 6"], correcta: 0),
                      guia: "Haz 1 × 4, 2 × 4 y 3 × 4.", casi: "Casi. El lugar 1 debe dar 4 y el lugar 2, 8.", bien: "¡Listo! 5, 9, 13 va de 4 en 4, pero con extra. Eso sigue."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.columnas(4, de: 3, x: 36, y: 30, paso: 34), [.flecha(168, 66, 200, 66, .gis), .texto("4 × 3", 262, 62, 40, .rosa), .texto("lugar × 3", 256, 116, 32, .amarillo)]),
            descripcion: "Cuatro columnas de 3 son 4 × 3. La regla es lugar × 3.",
            ideas: [.init(titulo: "Lo que aumenta es lo que multiplica.", detalle: "Va de 3 en 3: lugar × 3"), .init(titulo: "A veces hay un extra.", detalle: "5, 8, 11 tiene 2 más que 3, 6, 9")],
            errorComun: "Multiplicar por el primer número de la lista."),
        sigue: "Sigue: cómo encontrar el extra.")

    /// Los tres primeros de una lista, cada uno en su lugar.
    private static func terna(_ n: [Int], y: Double, _ tinta: Trazo.Tinta = .gis) -> [Trazo] { n.enumerated().map { i, k in .texto("\(k)", 52 + Double(i) * 76, y, 52, tinta) } }

    static let conPalitos = Leccion(
        titulo: "De la figura a la regla",
        saludo: "Hoy vamos a armar figuras con palitos.",
        promesa: "Vas a sacar la regla mirando un dibujo.",
        idea: "El dibujo te dice la regla.",
        pasos: [
            Paso(frases: [
                Frase("Con palitos hago un cuadrado: uso *4*.", juntar(Trazo.palitos(1, x: 40, y: 60, lado: 84), [.texto("4", 270, 124, 72, .amarillo, en: 0.9)]).fijos, ve: "Un cuadrado de palitos. 4."),
                Frase("Si le pego otro, ¿~cuántos~ uso?", juntar(Trazo.palitos(2, x: 40, y: 230, lado: 84), [.texto("¿?", 280, 294, 64, .rosa, en: 1)]).fijos, ve: "Dos cuadrados pegados y un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("Comparten uno, así que solo agrego *3*: son 7.", juntar(Trazo.palitos(2, x: 40, y: 60, lado: 84), [.linea("M124 66V138", .rosa, grosor: 11, en: 0.9, dura: 0.3), .texto("7", 280, 124, 72, .amarillo, en: 1.2)]).fijos, ve: "Dos cuadrados pegados. El palito que comparten está marcado. 7."),
                Frase("Otro más, otros 3: ~10~.", juntar(Trazo.palitos(3, x: 20, y: 240, lado: 74), [.texto("10", 296, 298, 60, .rosa, en: 1.1)]).fijos, ve: "Tres cuadrados pegados. 10."),
            ]),
            Paso(frases: [
                Frase("Cada cuadrado pone *3 palitos*…", juntar(Trazo.palitos(3, x: 60, y: 50, lado: 74, orilla: nil, .amarillo), [.texto("3 × 3", 116, 210, 62, .amarillo, en: 1)]).fijos, ve: "Tres cuadrados sin el palito de la orilla. 3 × 3."),
                Frase("…y el de la orilla ~está una sola vez~.", [.linea("M60 57V117", .rosa, grosor: 9), .texto("+ 1", 256, 210, 62, .rosa, en: 0.5), .texto("= 10", 171, 330, 76, en: 1)], ve: "El palito de la orilla. 3 × 3 + 1 = 10."),
            ]),
            Paso(frases: [
                Frase("La regla sale del dibujo: *lugar × 3*, ~más 1~.", [.texto("lugar × 3", 130, 130, 56, .amarillo), .texto("+ 1", 288, 130, 56, .rosa, en: 0.5)], ve: "Lugar × 3 + 1."),
                Frase("Con los pasos que ya sabes sale *lo mismo*.", [.texto("4  7  10", 171, 230, 56), .texto("de 3 en 3: × 3", 171, 300, 36, .amarillo, en: 0.6), .texto("antes del 4: 1", 171, 356, 36, .amarillo, en: 1.1)], ve: "4, 7 y 10. De 3 en 3: por 3. Antes del 4: 1."),
            ]),
            Paso(frases: [
                Frase("Triángulos: *3, 5, 7* palitos. ¿Cuál es la regla? Tócala.", juntar(
                    Trazo.triangulos(3, x: 86, y: 24, lado: 72), opciones(["× 2 + 1", "× 3", "× 2 + 3"])), ve: "Tres triángulos pegados. Abajo, × 2 + 1, × 3 y × 2 + 3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(284, 164), (284, 248), (284, 332)], correcto: 0, marca: "sí",
                              bien: "¡Eso! Cada triángulo pone 2, y hay 1 en la orilla.", casi: "Casi. ¿Cuántos palitos agrega cada triángulo?")),
            Paso(voz: .estela, frases: [
                Frase("Yo conté 4 del primero, y 3 por cada uno de los otros.", juntar(Trazo.palitos(1, x: 40, y: 90, lado: 74, orilla: .amarillo, .amarillo), Trazo.palitos(2, x: 114, y: 90, lado: 74, orilla: nil, .rosa, en: 0.6), [.texto("4 + 3 + 3", 171, 290, 66, en: 1.3)]), ve: "Un cuadrado completo y dos más de otro color. 4 + 3 + 3."),
            ], cara: .sorpresa, pose: .baja, boton: "Vamos a ver", estelaSonrie: true),
            Paso(frases: [
                Frase("¡Claro! *Contaste de otra forma*.", [.texto("4 + 2 × 3 = 10", 171, 130, 52, .amarillo)], ve: "4 + 2 × 3 = 10."),
                Frase("Y ~llega al mismo número~.", [.texto("1 + 3 × 3 = 10", 171, 220, 52, .rosa), .palomita(171, 310, en: 0.7)], ve: "1 + 3 × 3 = 10, con una palomita."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Cuadrados pegados: ¿cuántos palitos?", tipo: .mira(Lamina(juntar(Trazo.palitos(3, x: 26, y: 22, lado: 62, orilla: .rosa, .amarillo), [.texto("3 por cuadrado", 118, 126, 25, .amarillo), .texto("+ 1", 274, 66, 40, .rosa), .texto("de la orilla", 274, 100, 22, .rosa)]), ve: "Tres cuadrados pegados, hechos con palitos. Cada uno pone 3 palitos y hay 1 más en la orilla."), .escribir([Cuenta("4 cuadrados:", 13), Cuenta("5 cuadrados:", 16), Cuenta("20 cuadrados:", 61)])),
                      guia: "Multiplica y al final suma el de la orilla.", casi: "Casi. Multiplica por 3 y suma 1.", bien: "13, 16 y 61 palitos."),
            Ejercicio(instruccion: "¿Cuántos palitos agrega cada triángulo nuevo?", tipo: .mira(Lamina(juntar(Trazo.triangulos(3, x: 34, y: 26, lado: 74), [.texto("3, 5, 7…", 262, 60, 32, .amarillo), .texto("palitos", 262, 92, 24), .texto("con 1, 2 y 3 triángulos", 167, 134, 20)]), ve: "Tres triángulos pegados, hechos con palitos. Con 1, 2 y 3 triángulos se usan 3, 5 y 7 palitos."), .elegir(["3 palitos", "2 palitos", "1 palito"], correcta: 1)),
                      guia: "Comparte un lado con el de junto.", casi: "Casi. ¿Cuánto hay del 3 al 5?", bien: "Cada triángulo nuevo agrega 2."),
            Ejercicio(instruccion: "Triángulos: arma la regla de 3, 5, 7, 9", tipo: .regla(Regla(por: 2, mas: 1)),
                      guia: "¿Cuánto pone cada uno? ¿Qué queda en la orilla?", casi: "Casi. Compara tu lista con la que buscas.", bien: "2 por triángulo y 1 en la orilla."),
            Ejercicio(instruccion: "Mesas largas: junta para 18 personas", tipo: .mesas(Mesas(mesas: 4, larga: true)),
                      guia: "Cada mesa larga pone 4 sillas. Las puntas, 2.", casi: "Casi. Cuenta 4 por mesa y 2 más de las puntas.", bien: "4 × 4 + 2 = 18. Otra figura, otra regla."),
            Ejercicio(instruccion: "Triángulos pegados: ¿cuántos palitos?", tipo: .mira(Lamina(juntar(Trazo.triangulos(4, x: 22, y: 26, lado: 66), [.texto("4 triángulos:", 262, 52, 24), .texto("9 palitos", 262, 82, 26, .amarillo), .texto("1, 2, 3, 4 triángulos: 3, 5, 7, 9 palitos", 167, 130, 19)]), ve: "Cuatro triángulos pegados, hechos con palitos. Con 1, 2, 3 y 4 triángulos se usan 3, 5, 7 y 9 palitos."), .escribir([Cuenta("6 triángulos:", 13), Cuenta("10 triángulos:", 21), Cuenta("50 triángulos:", 101)])),
                      guia: "¿Cuántos agrega cada triángulo? ¿Y cuántos van aparte?", casi: "Casi. Multiplica por 2 y suma 1.", bien: "¡Listo! Ya sacas la regla de un dibujo."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.palitos(3, x: 14, y: 38, lado: 46, orilla: .rosa, .amarillo), [.texto("3 × 3", 216, 56, 40, .amarillo), .texto("+ 1", 298, 56, 40, .rosa), .texto("lugar × 3 + 1", 246, 114, 27)]),
            descripcion: "Tres cuadrados de palitos: 3 × 3 + 1. La regla es lugar × 3 + 1.",
            ideas: [.init(titulo: "Lo que se repite, multiplica.", detalle: "Cada cuadrado pone 3 palitos"), .init(titulo: "Lo que está una sola vez, se suma.", detalle: "El palito de la orilla: + 1")],
            errorComun: "Contar dos veces el palito que comparten."),
        sigue: "Sigue: ¿y si en el lugar 0 va un negativo?")

    static let reglasQueRestan = Leccion(
        titulo: "Reglas que restan",
        saludo: "¿Te acuerdas de los negativos? Hoy nos van a ayudar.",
        promesa: "Vas a encontrar reglas que restan en vez de sumar.",
        idea: "Si en el lugar 0 va un negativo, la regla resta.",
        pasos: [
            Paso(frases: [
                Frase("Hazle los mismos pasos a esta lista: *2, 5, 8, 11*.", [Trazo.texto("2  5  8  11", 171, 120, 66).comoFijo], ve: "2, 5, 8 y 11."),
                Frase("¿De cuánto en cuánto va? *De 3 en 3*: por 3.", [.texto("lugar × 3", 171, 250, 62, .amarillo)], ve: "Lugar × 3."),
            ]),
            Paso(frases: [
                Frase("¿Qué iría *en el lugar 0*? 2 menos 3…", juntar(
                    Trazo.recta(x: 100, cero: 214, paso: 56, -2...3).fijos,
                    [.encerrar(x: 70, y: 102, .amarillo, en: 0.9)],
                    Trazo.saltos(3, x: 114, desde: 102, paso: 56, en: 1.2, cada: 0.5)), ve: "En la recta, tres saltos hacia abajo desde el 2."),
                Frase("…da ~menos 1~. ¡Queda abajo del cero!", [.encerrar(x: 70, y: 270, .rosa, en: 0), .texto("2 - 3", 246, 190, 54, en: 0.5), .texto("= -1", 246, 260, 64, .rosa, en: 0.9)], ve: "El −1 encerrado. 2 − 3 = −1."),
            ]),
            Paso(frases: [
                Frase("El extra es −1, y *sumar −1 es restar 1*.", [.texto("+ (-1)", 84, 130, 54), .flecha(168, 112, 208, 112, .gis, en: 0.5), .texto("- 1", 262, 130, 62, .amarillo, en: 0.8)], ve: "+ (−1) es − 1."),
                Frase("La regla queda así: ~lugar × 3 − 1~.", [.texto("lugar × 3 - 1", 171, 280, 56, .rosa)], ve: "Lugar × 3 − 1."),
            ]),
            Paso(frases: [
                Frase("Compruébala. En el lugar 1: *3 menos 1, 2*.", [.texto("1 × 3 - 1 = 2", 171, 130, 54, .amarillo)], ve: "1 × 3 − 1 = 2."),
                Frase("En el lugar 4: ~12 menos 1, 11~. ¡Sí da!", [.texto("4 × 3 - 1 = 11", 171, 230, 54, .rosa), .palomita(171, 320, en: 0.8)], ve: "4 × 3 − 1 = 11, con una palomita."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es la regla de *3, 8, 13, 18*? Tócala.", juntar([.texto("3  8  13  18", 171, 78, 54, .amarillo)], opciones(["× 5 + 2", "× 3 + 5", "× 5 - 2"])), ve: "3, 8, 13 y 18. Abajo, × 5 + 2, × 3 + 5 y × 5 − 2."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(284, 164), (284, 248), (284, 332)], correcto: 2, marca: "sí",
                              bien: "¡Eso! Va de 5 en 5, y antes del 3 iría un −2.", casi: "Casi. ¿Qué iría antes del 3? Quítale 5.")),
            Paso(voz: .estela, frases: [
                Frase("¿Una regla puede restar? Yo creí que siempre se sumaba.", [.texto("+", 100, 220, 110, .amarillo), .texto("-", 240, 220, 110, .rosa, en: 0.5)], ve: "Un signo más y un signo menos."),
            ], cara: .sorpresa, pose: .baja, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Puede sumar, restar o *no hacer nada*.", juntar(renglon("5, 8, 11", "× 3 + 2", y: 90, .amarillo, en: 0), renglon("2, 5, 8", "× 3 - 1", y: 160, .rosa, en: 0.6), renglon("3, 6, 9", "× 3", y: 230, .gis, en: 1.2)), ve: "5, 8, 11: × 3 + 2. 2, 5, 8: × 3 − 1. 3, 6, 9: × 3."),
                Frase("Todo depende de ~qué iría antes del primero~.", [.texto("¿qué iría antes?", 171, 340, 44, .rosa)], ve: "¿Qué iría antes?"),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Qué número iría antes?", tipo: .escribir([Cuenta("Antes de 3, 7, 11:", -1), Cuenta("Antes de 1, 5, 9:", -3), Cuenta("Antes de 4, 8, 12:", 0)]),
                      guia: "Las tres van de 4 en 4. Quítale 4 al primero.", casi: "Casi. Si no alcanza, queda abajo del cero.", bien: "−1, −3 y 0."),
            Ejercicio(instruccion: "Arma la regla de 2, 5, 8, 11", tipo: .regla(Regla(por: 3, mas: -1)),
                      guia: "Baja el extra más allá del cero para restar.", casi: "Casi. Antes del 2 iría un −1.", bien: "Lugar × 3 − 1. ¡Sí puede restar!"),
            Ejercicio(instruccion: "¿Cuál es la regla de 4, 10, 16, 22?", tipo: .elegir(["Lugar × 6 − 2", "Lugar × 6 + 2", "Lugar × 4 + 6"], correcta: 0),
                      guia: "4 menos 6. ¿Qué da?", casi: "Casi. Pruébala con el lugar 1: debe dar 4.", bien: "6 − 2 = 4, 12 − 2 = 10…"),
            Ejercicio(instruccion: "Arma la regla de 1, 5, 9, 13", tipo: .regla(Regla(por: 4, mas: -3)),
                      guia: "Son los mismos pasos.", casi: "Casi. Antes del 1 iría 1 − 4.", bien: "Va de 4 en 4, y antes del 1 iría un −3."),
            Ejercicio(instruccion: "Usa la regla: lugar × 5 − 2", tipo: .escribir([Cuenta("Lugar 4:", 18), Cuenta("Lugar 10:", 48), Cuenta("Lugar 100:", 498)]),
                      guia: "Primero multiplica por 5 y luego quita 2.", casi: "Casi. Primero el ×, después la resta.", bien: "¡Listo! Ya usas reglas que restan."),
        ],
        apunte: Apunte(
            trazos: [.texto("2, 5, 8, 11", 167, 42, 38), .texto("¿antes del 2?", 88, 84, 27, .rosa), .texto("2 - 3 = -1", 246, 84, 34, .rosa), .texto("lugar × 3 - 1", 167, 126, 34, .amarillo)],
            descripcion: "2, 5, 8 y 11. Antes del 2 iría 2 − 3 = −1. La regla es lugar × 3 − 1.",
            ideas: [.init(titulo: "Si antes iría un negativo, resta.", detalle: "Antes del 2 iría −1: × 3 − 1"), .init(titulo: "Comprueba con el primer lugar.", detalle: "1 × 3 − 1 = 2")],
            errorComun: "Poner + 1 cuando antes iría un −1."),
        sigue: "Sigue: ¿y si la lista va para abajo?")

    static let listasQueBajan = Leccion(
        titulo: "Listas que bajan",
        saludo: "Hasta hoy todas las listas subían. ¿Y si bajan?",
        promesa: "Vas a encontrar la regla de una lista que baja.",
        idea: "Si la lista baja, se resta en cada lugar.",
        pasos: [
            Paso(frases: [
                Frase("Tienes *20 pesos* y gastas 3 cada día.", juntar(dias([1, 2, 3, 4], x: 60), [.texto("20", 60, 160, 52, en: 0.3), .texto("17", 134, 160, 52, en: 0.5), .texto("14", 208, 160, 52, en: 0.7), .texto("11", 282, 160, 52, en: 0.9)]).fijos, ve: "En los lugares 1, 2, 3 y 4 están 20, 17, 14 y 11."),
                Frase("La lista ~baja de 3 en 3~.", (0..<3).flatMap { i -> [Trazo] in
                    let x = 64 + Double(i) * 74
                    return [.linea("M\(x) 184Q\(x + 34) 218 \(x + 66) 184", .rosa, en: Double(i) * 0.3, dura: 0.3), .texto("- 3", x + 34, 242, 30, .rosa, en: 0.2 + Double(i) * 0.3)]
                }, ve: "Entre un número y el siguiente, − 3."),
            ]),
            Paso(frases: [
                Frase("¿Qué iría antes del 20? Un día antes tenías *3 más: 23*.", juntar(
                    dias([1, 2, 3], x: 140), [.texto("20", 140, 160, 52, en: 0), .texto("17", 214, 160, 52, en: 0.1), .texto("14", 288, 160, 52, en: 0.2)],
                    [.linea("M134 186Q98 222 62 190M62 190l2 18M62 190l18 3", .amarillo, en: 0.7), .texto("+ 3", 98, 244, 30, .amarillo, en: 1), .texto("0", 56, 100, 30, .amarillo, en: 1.2), .texto("23", 56, 160, 52, .amarillo, en: 1.4)]).fijos, ve: "Una flecha va del 20 hacia atrás: más 3. En el lugar 0 iría un 23."),
            ]),
            Paso(frases: [
                Frase("Salgo del *23* y quito ~3 por cada lugar~.", [Trazo.texto("23", 60, 120, 58, .amarillo).comoFijo, .texto("- 3 × lugar", 216, 120, 50, .rosa, en: 0.5)], ve: "23 − 3 × lugar."),
                Frase("Lugar 4. Primero el ×: *3 por 4 son 12*…", [.texto("23 - 3 × 4", 171, 220, 56), .subraya(162, 288, y: 238, en: 0.6), .texto("23 - 12", 171, 300, 56, .amarillo, en: 1)], ve: "23 − 3 × 4. Abajo, 23 − 12."),
                Frase("…y me quedan ~11~. ¡Sí da!", [.texto("= 11", 171, 384, 62, .rosa)], ve: "= 11."),
            ]),
            Paso(frases: [
                Frase("Si sigo gastando, la lista *cruza el cero*.", [.texto("… 5   2", 100, 140, 56), .texto("-1", 226, 140, 56, .amarillo, en: 0.5), .texto("-4", 300, 140, 56, .amarillo, en: 0.8)], ve: "5, 2, −1, −4."),
                Frase("En el lugar 8: ~23 menos 24, −1~. Quedo a deber.", [.texto("23 - 3 × 8", 171, 250, 54, .rosa), .texto("= 23 - 24 = -1", 171, 330, 48, .rosa, en: 0.7)], ve: "23 − 3 × 8 = 23 − 24 = −1."),
            ]),
            Paso(frases: [
                Frase("¿Qué número sigue en *30, 26, 22*? Tócalo.", juntar([.texto("30  26  22  ?", 171, 78, 54, .amarillo)], opciones(["20", "18", "26"], tam: 58)), ve: "30, 26, 22 y un signo de interrogación. Abajo, 20, 18 y 26."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(240, 164), (240, 248), (240, 332)], correcto: 1, marca: "- 4",
                              bien: "¡Eso! Baja de 4 en 4: 22 menos 4 son 18.", casi: "Casi. ¿Cuánto baja del 30 al 26?")),
            Paso(voz: .estela, frases: [
                Frase("Va de 3 en 3. Entonces es lugar × 3 más algo, ¿no?", [.texto("20  17  14", 171, 150, 60), .texto("lugar × 3 + ¿?", 171, 280, 50, .rosa, en: 0.6)], ve: "20, 17 y 14. Lugar × 3 + un signo de interrogación."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Con lugar × 3 *la lista sube*: 3, 6, 9.", [.texto("3  6  9", 130, 104, 58, .amarillo), .flecha(280, 126, 280, 44, en: 0.6)], ve: "3, 6 y 9, con una flecha hacia arriba."),
                Frase("Si la lista baja, ~cada lugar quita~.", [.texto("20  17  14", 130, 230, 56, .rosa), .flecha(292, 172, 292, 254, .rosa, en: 0.6)], ve: "20, 17 y 14, con una flecha hacia abajo."),
                Frase("Tu 3 está bien, pero se le quita al 23: *23 − 3 × lugar*.", [.texto("23 - 3 × lugar", 171, 350, 50, .amarillo)], ve: "23 − 3 × lugar."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Qué número sigue?", tipo: .escribir([Cuenta("20, 16, 12,", 8), Cuenta("50, 45, 40,", 35), Cuenta("5, 2, −1,", -4)]),
                      guia: "Primero mira cuánto baja cada vez.", casi: "Casi. Resta lo mismo que en los anteriores.", bien: "Bajan 4, 5 y 3."),
            Ejercicio(instruccion: "¿De cuánto en cuánto baja 40, 33, 26?", tipo: .elegir(["De 6 en 6", "De 3 en 3", "De 7 en 7"], correcta: 2),
                      guia: "¿Cuánto le quitas al 40 para llegar al 33?", casi: "Casi. Compruébalo del 33 al 26.", bien: "40 − 7 = 33, y 33 − 7 = 26."),
            Ejercicio(instruccion: "Sigue los mismos pasos con 18, 16, 14, 12", tipo: .escribir([Cuenta("Cada vez baja:", 2), Cuenta("Antes del 18 iría:", 20), Cuenta("Lugar 5:", 10)]),
                      guia: "Para ir hacia atrás, súmale lo que baja.", casi: "Casi. Antes del 18 iría uno más grande.", bien: "20 − 2 × lugar."),
            Ejercicio(instruccion: "¿Cuál es la regla de 25, 20, 15, 10?", tipo: .elegir(["25 − 5 × lugar", "30 − 5 × lugar", "30 + 5 × lugar"], correcta: 1),
                      guia: "¿Qué iría antes del 25?", casi: "Casi. Pruébala con el lugar 1: debe dar 25.", bien: "30 − 5 = 25, 30 − 10 = 20…"),
            Ejercicio(instruccion: "Usa la regla: 50 − 4 × lugar", tipo: .escribir([Cuenta("Lugar 5:", 30), Cuenta("Lugar 10:", 10), Cuenta("Lugar 13:", -2)]),
                      guia: "Primero el ×, después la resta.", casi: "Casi. Multiplica 4 por el lugar y quítaselo a 50.", bien: "¡Listo! Hasta cruzaste el cero."),
        ],
        apunte: Apunte(
            trazos: [.texto("20, 17, 14, 11", 167, 42, 38), .texto("baja 3", 70, 84, 28, .rosa), .texto("antes: 23", 232, 84, 28, .amarillo), .texto("23 - 3 × lugar", 167, 126, 36, .amarillo)],
            descripcion: "20, 17, 14 y 11 baja 3. Antes iría 23. La regla es 23 − 3 × lugar.",
            ideas: [.init(titulo: "Si baja, cada lugar quita.", detalle: "Baja de 3 en 3: − 3 × lugar"), .init(titulo: "Se sale del que iría antes.", detalle: "20 + 3 = 23: 23 − 3 × lugar")],
            errorComun: "Salir del primer número en vez del que iría antes."),
        sigue: "Sigue: escribir la regla con una sola letra.")

    static let estaEnLaLista = Leccion(
        titulo: "¿Está en la lista?",
        saludo: "Hoy vamos a usar la regla de regreso.",
        promesa: "Vas a saber si un número está en la lista y en qué lugar.",
        idea: "Para regresar, haz lo contrario.",
        pasos: [
            Paso(frases: [
                Frase("La regla es *n × 4 + 1*. ¿Estará el ~45~ en la lista?", [Trazo.texto("n × 4 + 1", 171, 130, 64, .amarillo), .texto("¿45?", 171, 270, 90, .rosa, en: 0.6)].fijos, ve: "n × 4 + 1. ¿45?"),
            ]),
            Paso(frases: [
                Frase("De ida: *por 4*, y luego *más 1*.", ida.fijos, ve: "De n, por 4 y más 1, se llega al número."),
                Frase("De regreso, al revés: ~menos 1~, y luego ~entre 4~.", [.flecha(290, 290, 200, 290, .rosa), .texto("- 1", 246, 268, 44, .rosa, en: 0.4), .flecha(150, 290, 60, 290, .rosa, en: 0.8), .texto("÷ 4", 106, 268, 44, .rosa, en: 1.2)], ve: "Del número a n: menos 1 y entre 4."),
            ]),
            Paso(frases: [
                Frase("Al 45 *le quito 1*: 44.", [.texto("45 - 1 = 44", 171, 120, 60, .amarillo)], ve: "45 − 1 = 44."),
                Frase("44 *entre 4* son 11, exacto.", [.texto("44 ÷ 4 = 11", 171, 210, 60, .amarillo)], ve: "44 ÷ 4 = 11."),
                Frase("¡Sí está! En ~el lugar 11~.", [.texto("n = 11", 171, 330, 80, .rosa)], ve: "n = 11."),
            ]),
            Paso(frases: [
                Frase("Compruébalo de ida: *11 por 4, más 1*, son 45.", [.texto("11 × 4 + 1 = 45", 171, 170, 50, .amarillo), .palomita(171, 270, en: 0.9)], ve: "11 × 4 + 1 = 45, con una palomita."),
            ]),
            Paso(frases: [
                Frase("Con *n × 3 + 2*, ¿en qué lugar está el 20? Tócalo.", juntar([.texto("n × 3 + 2 = 20", 171, 78, 48, .amarillo)], opciones(["n = 3", "n = 9", "n = 6"], tam: 52)), ve: "n × 3 + 2 = 20. Abajo, n = 3, n = 9 y n = 6."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(260, 164), (260, 248), (260, 332)], correcto: 2, marca: "6.º",
                              bien: "¡Eso! 20 menos 2 son 18, y 18 entre 3 son 6.", casi: "Casi. Primero quita 2 y después divide entre 3.")),
            Paso(voz: .estela, frases: [
                Frase("Con las mesas siempre salen pares. ¡25 sillas no puede ser!", [.texto("4  6  8  10  12", 171, 140, 46), .texto("¿25?", 171, 280, 84, .rosa, en: 0.7)], ve: "4, 6, 8, 10 y 12. ¿25?"),
            ], cara: .sorpresa, pose: .baja, boton: "Vamos a ver", estelaSonrie: true),
            Paso(frases: [
                Frase("¡Muy bien visto! Quito las 2 puntas y quedan *23*.", [.texto("25 - 2 = 23", 171, 130, 58, .amarillo)], ve: "25 − 2 = 23."),
                Frase("23 no se reparte de 2 en 2: ~sobra 1~. No está en la lista.", [.texto("23 ÷ 2", 171, 250, 58, .rosa), .texto("sobra 1", 171, 316, 46, .rosa, en: 0.6)], ve: "23 ÷ 2, sobra 1."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿En qué lugar está? La regla: n × 5 + 2", tipo: .escribir([Cuenta("El 17: n =", 3), Cuenta("El 52: n =", 10), Cuenta("El 102: n =", 20)]),
                      guia: "Quita el 2 y reparte de 5 en 5.", casi: "Casi. Primero quita 2 y después divide entre 5.", bien: "Lugares 3, 10 y 20."),
            Ejercicio(instruccion: "¿Qué número está en 3, 6, 9, 12…?", tipo: .elegir(["20", "30", "40"], correcta: 1),
                      guia: "La regla es n × 3. ¿Cuál se reparte de 3 en 3?", casi: "Casi. Divide entre 3: no debe sobrar nada.", bien: "30 ÷ 3 = 10: está en el lugar 10."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Puse 3 mesas en la fiesta y conté 12 sillas.", dibujo: ("sucesiones", TemaSucesiones.v(3, separadas: true)), error: "No juntó las mesas", otras: ["Usó mesas largas", "Le faltó una mesa"],
                arregla: "Ahora arréglalo: junta las 3 mesas", .mesas(Mesas(mesas: 3)), guia: "¡Eso fue! Júntalas y comprueba.")),
                      guia: "Solo hay un error. Mira cómo puso las mesas.", casi: "Casi. Compara su dibujo con una fila de mesas juntas.", bien: "Juntas, 3 mesas tienen 8 sillas."),
            Ejercicio(instruccion: "¿Está el 30 en 5, 9, 13, 17…?", tipo: .elegir(["Sí, en el lugar 7", "No, es muy grande", "No, sobra 1"], correcta: 2),
                      guia: "La regla es n × 4 + 1. Regresa.", casi: "Casi. 30 − 1 = 29. ¿Se reparte de 4 en 4?", bien: "29 ÷ 4 no es exacto: no está."),
            Ejercicio(instruccion: "¿En qué lugar están? La regla: n × 6 − 1", tipo: .escribir([Cuenta("El 17: n =", 3), Cuenta("El 59: n =", 10), Cuenta("El 119: n =", 20)]),
                      guia: "Lo contrario de restar 1 es sumar 1.", casi: "Casi. Suma 1 y después divide entre 6.", bien: "¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: [.texto("n × 4 + 1 = 45", 167, 46, 40, .amarillo), .texto("45 - 1 = 44", 88, 90, 28, .rosa), .texto("44 ÷ 4 = 11", 246, 90, 28, .rosa), .texto("n = 11", 167, 130, 34)],
            descripcion: "n × 4 + 1 = 45. 45 − 1 = 44 y 44 ÷ 4 = 11, así que n = 11.",
            ideas: [.init(titulo: "Para regresar, haz lo contrario.", detalle: "45 − 1 = 44, y 44 ÷ 4 = 11"), .init(titulo: "Si sobra algo, no está en la lista.", detalle: "23 ÷ 2: sobra 1")],
            errorComun: "Dividir antes de quitar lo que se sumó."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    // MARK: Dibujos

    /// Figuras de 1, 2 y 3 columnas, con su número.
    private static let figuras: [Trazo] = {
        var r: [Trazo] = []
        for (n, x) in [(1, 52.0), (2, 116.0), (3, 214.0)] {
            r += Trazo.columnas(n, de: 3, x: x, y: 60, paso: 36, en: Double(n - 1) * 0.5)
            r.append(.texto("\(n * 3)", x + Double(n - 1) * 18, 214, 50, .amarillo, en: 0.4 + Double(n - 1) * 0.5))
        }
        return r
    }()

    /// La cuenta de ida, con flechas de n al número.
    private static let ida: [Trazo] = [
        .texto("n", 36, 218, 54), .flecha(60, 130, 150, 130, .amarillo, en: 0.3), .texto("× 4", 106, 108, 44, .amarillo, en: 0.6),
        .flecha(200, 130, 290, 130, .amarillo, en: 0.9), .texto("+ 1", 246, 108, 44, .amarillo, en: 1.2), .texto("45", 304, 218, 50, en: 1.5),
    ]

    private static func opciones(_ textos: [String], tam: Double = 46) -> [Trazo] {
        var r: [Trazo] = []
        for (i, t) in textos.enumerated() { r.append(.texto(t, 134, 180 + Double(i) * 84, tam, en: 0.5 + Double(i) * 0.2)) }
        return r
    }

    private static func fila(_ numeros: [Int], y: Double, _ tinta: Trazo.Tinta) -> [Trazo] {
        zip(numeros, 0...).map { .texto("\($0)", 130 + Double($1) * 80, y, 52, tinta, en: 0.2 + Double($1) * 0.15) }
    }

    private static func dias(_ n: [Int], x: Double) -> [Trazo] {
        zip(n, 0...).map { .texto("\($0)", x + Double($1) * 74, 100, 30, .tenue, en: Double($1) * 0.1) }
    }

    /// Una lista y su regla en un renglón.
    private static func renglon(_ lista: String, _ regla: String, y: Double, _ tinta: Trazo.Tinta, en inicio: Double) -> [Trazo] {
        [.texto(lista, 84, y, 38, en: inicio), .flecha(160, y - 12, 190, y - 12, .gis, en: inicio + 0.2), .texto(regla, 264, y, 40, tinta, en: inicio + 0.4)]
    }
}

extension Trazo {
    /// Columnas iguales de fichas.
    static func columnas(_ cuantas: Int, de fichas: Int, x: Double, y: Double, paso: Double, _ tinta: Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        (0..<cuantas).map { c in
            let bolas = (0..<fichas).map { circulo(x + Double(c) * paso, y + Double($0) * paso, paso * 0.34) + "Z" }
            return Trazo(forma: .relleno(bolas.joined()), tinta: tinta, inicio: inicio + Double(c) * 0.2, duracion: 0.3)
        }
    }

    /// Cuadrados de palitos pegados en fila. El palito de la orilla puede llevar otro color, o no dibujarse.
    static func palitos(_ cuantos: Int, x: Double, y: Double, lado: Double, orilla: Tinta? = .gis, _ tinta: Tinta = .gis, en inicio: Double = 0) -> [Trazo] {
        let g = lado * 0.09
        var r: [Trazo] = []
        if let orilla { r.append(linea("M\(x) \(y + g)V\(y + lado - g)", orilla, grosor: 7, en: inicio, dura: 0.2)) }
        for i in 0..<cuantos {
            let a = x + Double(i) * lado, b = a + lado
            r.append(linea("M\(a + g) \(y)H\(b - g)M\(b) \(y + g)V\(y + lado - g)M\(b - g) \(y + lado)H\(a + g)", tinta, grosor: 7, en: inicio + 0.2 + Double(i) * 0.3, dura: 0.4))
        }
        return r
    }

    /// Triángulos de palitos pegados en fila, uno para arriba y otro para abajo.
    static func triangulos(_ cuantos: Int, x: Double, y: Double, lado: Double, en inicio: Double = 0) -> [Trazo] {
        let alto = lado * 0.866
        func punto(_ i: Int) -> (Double, Double) { (x + Double(i) * lado / 2, i.isMultiple(of: 2) ? y + alto : y) }
        func palo(_ i: Int, _ j: Int) -> String {
            let (a, b) = (punto(i), punto(j)), t = 0.1
            return "M\(a.0 + (b.0 - a.0) * t) \(a.1 + (b.1 - a.1) * t)L\(b.0 - (b.0 - a.0) * t) \(b.1 - (b.1 - a.1) * t)"
        }
        var r = [linea(palo(0, 1), .rosa, grosor: 6, en: inicio, dura: 0.2)]
        for i in 0..<cuantos { r.append(linea(palo(i, i + 2) + palo(i + 1, i + 2), grosor: 6, en: inicio + 0.2 + Double(i) * 0.3, dura: 0.3)) }
        return r
    }
}
