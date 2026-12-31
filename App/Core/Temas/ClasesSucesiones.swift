import Foundation

// Sucesiones: la lista, la tabla, la regla y la letra n. Las demás están en ClasesSucesionesNuevas.swift.
extension Leccion {
    static let deCuantoEnCuanto = Leccion(
        titulo: "¿De cuánto en cuánto?",
        saludo: "¡Hay fiesta! Ayúdame a acomodar las mesas y las sillas.",
        promesa: "Vas a descubrir cómo crece una lista de números.",
        idea: "Mira cuánto aumenta cada vez.",
        pasos: [
            Paso(frases: [
                Frase("Una mesa sola tiene *4 sillas*.", juntar(Trazo.mesas(1, x: 60, y: 90, lado: 60), [.texto("4", 236, 142, 70, .amarillo, en: 1.2)]).fijos, ve: "Una mesa con 4 sillas."),
                Frase("Si le junto otra mesa, ¿~cuántas~ caben?", juntar(Trazo.mesas(2, x: 60, y: 260, lado: 60, .rosa), [.texto("¿?", 280, 312, 60, .rosa, en: 1.2)]), ve: "Dos mesas juntas y un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("Donde se tocan ya no caben sillas. Quedan *6*.", juntar(
                    Trazo.mesas(2, x: 60, y: 90, lado: 60), [.texto("6", 280, 142, 70, .amarillo, en: 1.2), .linea("M120 78V162", .rosa, grosor: 7, en: 1.5, dura: 0.3)]).fijos, ve: "Dos mesas juntas con 6 sillas. La orilla donde se tocan está marcada."),
                Frase("Y con 3 mesas caben ~8~.", juntar(Trazo.mesas(3, x: 40, y: 260, lado: 60, .rosa), [.texto("8", 296, 312, 70, .rosa, en: 1.2)]), ve: "Tres mesas juntas con 8 sillas."),
            ]),
            Paso(frases: [
                Frase("Ahora mira solo *los números*.", (0..<4).map { Trazo.texto("\(4 + $0 * 2)", 52 + Double($0) * 80, 170, 66, .amarillo, en: Double($0) * 0.35) }.fijos, ve: "4, 6, 8 y 10."),
                Frase("Cada mesa nueva agrega ~2 sillas~.", (0..<3).flatMap { i -> [Trazo] in
                    let x = 56 + Double(i) * 80
                    return [.linea("M\(x) 196Q\(x + 38) 240 \(x + 74) 198", .rosa, en: Double(i) * 0.5, dura: 0.4), .texto("+ 2", x + 38, 262, 34, .rosa, en: 0.2 + Double(i) * 0.5)]
                }, ve: "Entre un número y el siguiente, + 2."),
                Frase("Una lista así, con *un orden*, tiene nombre.", [.texto("sucesión", 171, 360, 60, .amarillo)], ve: "Sucesión."),
            ]),
            Paso(frases: [
                Frase("¿Qué número sigue en *4, 6, 8*? Tócalo.", juntar(
                    [.texto("4", 60, 78, 58, .amarillo), .texto("6", 140, 78, 58, .amarillo), .texto("8", 220, 78, 58, .amarillo), .texto("?", 294, 78, 58, .rosa)],
                    zip([10, 9, 12], 0...).map { .texto("\($0)", 110, 180 + Double($1) * 84, 58, en: 0.5 + Double($1) * 0.2) }), ve: "4, 6, 8 y un signo de interrogación. Abajo, 10, 9 y 12."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(220, 162), (220, 246), (220, 330)], correcto: 0, marca: "+ 2",
                              bien: "¡Eso! 8 más 2 son 10.", casi: "Casi. Cada vez se suman 2. ¿Cuánto es 8 más 2?")),
            Paso(voz: .estela, frases: [
                Frase("Con 2 mesas deberían ser 8 sillas, porque 4 y 4 son 8, ¿no?", [.texto("4 + 4 = 8", 171, 220, 72)], ve: "4 + 4 = 8."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Si están ~separadas~, sí: son 8.", juntar(Trazo.mesas(2, x: 46, y: 90, lado: 56, separadas: true, .rosa), [.texto("8", 296, 138, 66, .rosa, en: 1.2)]), ve: "Dos mesas separadas con 8 sillas."),
                Frase("Al juntarlas se pierden las 2 de en medio. Quedan *6*.", juntar(Trazo.mesas(2, x: 66, y: 266, lado: 56), [.texto("6", 296, 314, 66, .amarillo, en: 1.2)]), ve: "Dos mesas juntas con 6 sillas."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Junta mesas para 8 personas", tipo: .mesas(Mesas(mesas: 3)),
                      guia: "Junta mesas y cuenta las sillas. Después comprueba.", casi: "Casi. Tiene que haber justo una silla por persona.", bien: "Con 3 mesas caben 8 personas."),
            Ejercicio(instruccion: "Llegaron más: junta para 12 personas", tipo: .mesas(Mesas(mesas: 5)),
                      guia: "Cada mesa que juntas agrega 2 sillas.", casi: "Casi. Cuenta otra vez las sillas.", bien: "Con 5 mesas caben 12 personas."),
            Ejercicio(instruccion: "¿Qué número sigue?", tipo: .escribir([Cuenta("4, 6, 8,", 10), Cuenta("5, 10, 15,", 20), Cuenta("7, 10, 13,", 16)]),
                      guia: "Primero busca cuánto aumenta cada vez.", casi: "Casi. Resta dos números seguidos para ver cuánto aumenta.", bien: "Aumentan 2, 5 y 3."),
            Ejercicio(instruccion: "3, 7, 11, 15… ¿De cuánto en cuánto va?", tipo: .elegir(["De 3 en 3", "De 4 en 4", "De 7 en 7"], correcta: 1),
                      guia: "¿Cuánto hay del 3 al 7? ¿Y del 7 al 11?", casi: "Casi. No es el primer número: es lo que aumenta.", bien: "Del 3 al 7 hay 4, y del 7 al 11, también."),
            Ejercicio(instruccion: "Escribe el número que falta", tipo: .escribir([Cuenta("2, 5,", 8, ", 11"), Cuenta("10, 20,", 30, ", 40"), Cuenta("1, 5,", 9, ", 13")]),
                      guia: "Lo que aumenta es lo mismo en toda la lista.", casi: "Casi. Revisa cuánto aumenta entre los primeros dos.", bien: "¡Listo! Ya sabes cómo crece una lista."),
        ],
        apunte: Apunte(
            trazos: juntar(
                (0..<4).map { .texto("\(4 + $0 * 2)", 60 + Double($0) * 72, 62, 48, .amarillo) },
                (0..<3).flatMap { i -> [Trazo] in
                    let x = 64 + Double(i) * 72
                    return [.linea("M\(x) 78Q\(x + 34) 104 \(x + 66) 78", .rosa), .texto("+ 2", x + 34, 124, 26, .rosa)]
                }),
            descripcion: "4, 6, 8 y 10: aumenta de 2 en 2.",
            ideas: [.init(titulo: "Una sucesión es una lista con orden.", detalle: "4, 6, 8, 10…"), .init(titulo: "Mira cuánto aumenta cada vez.", detalle: "De 4 a 6 hay 2; de 6 a 8, también")],
            errorComun: "Contar las sillas de en medio, que ya no caben."),
        sigue: "Sigue: poner la fiesta en una tabla.")

    static let laTabla = Leccion(
        titulo: "Una tabla lo dice todo",
        saludo: "Hoy vamos a poner la fiesta en una tabla.",
        promesa: "Vas a leer una tabla y a encontrar cualquier lugar de la lista.",
        idea: "El lugar y el número son cosas distintas.",
        pasos: [
            Paso(frases: [
                Frase("Arriba van *las mesas*: 1, 2, 3 y 4.", juntar([.texto("mesas", 56, 142, 30, .amarillo)], fila([1, 2, 3, 4], y: 150, .amarillo), [.linea("M20 178H322M104 90V280", en: 0.9)]).fijos, ve: "Una tabla. Arriba, mesas: 1, 2, 3 y 4."),
                Frase("Abajo, ~las sillas~ que caben en cada una.", juntar([.texto("sillas", 56, 232, 30, .rosa)], fila([4, 6, 8, 10], y: 240, .rosa)), ve: "Abajo, sillas: 4, 6, 8 y 10."),
            ]),
            Paso(frases: [
                Frase("El número de arriba dice *el lugar* en la lista.", juntar(tabla, [.encerrar(x: 238, y: 138, .amarillo, en: 0.3)]), ve: "La tabla con el 3 de arriba encerrado."),
                Frase("En el lugar 3 está el ~8~.", [.encerrar(x: 238, y: 228, .rosa, en: 0), .texto("lugar 3: 8", 171, 352, 48, .rosa, en: 0.7)], ve: "El 8 de abajo encerrado. Lugar 3: 8."),
            ]),
            Paso(frases: [
                Frase("¿Y el lugar 6? Sigo sumando *2*.", juntar(
                    [.texto("lugar 4:", 110, 100, 40), .texto("10", 250, 100, 52), .texto("lugar 5:", 110, 180, 40, en: 0.6), .texto("12", 250, 180, 52, .amarillo, en: 0.9)]).fijos, ve: "Lugar 4: 10. Lugar 5: 12."),
                Frase("En el lugar 6 caben ~14~.", [.texto("lugar 6:", 110, 260, 40), .texto("14", 250, 260, 52, .rosa, en: 0.4)], ve: "Lugar 6: 14."),
            ]),
            Paso(frases: [
                Frase("¿Cuál está en *el lugar 3*? Toca abajo del número.",
                      zip([5, 8, 11, 14], 0...).map { .texto("\($0)", 48 + Double($1) * 82, 190, 62, en: Double($1) * 0.2) }, ve: "5, 8, 11 y 14, con un lugar para tocar debajo de cada número."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(48, 250), (130, 250), (212, 250), (294, 250)], correcto: 2, marca: "3.º",
                              bien: "¡Eso! En el lugar 3 está el 11.", casi: "Casi. Cuenta los lugares desde el principio: 1, 2, 3.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y para 20 mesas tengo que escribir toda la tabla?", juntar(
                    [.texto("1  2  3  4  5  6", 171, 130, 40), .texto("7  8  9  …", 171, 200, 40, en: 0.5), .texto("20 ¿?", 171, 310, 72, .rosa, en: 1)]), ve: "1, 2, 3, 4, 5, 6, 7, 8, 9… hasta 20."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Se puede, pero son ~20 lugares~. Es fácil equivocarse.", [.texto("+2 +2 +2 +2 +2", 171, 110, 38, .rosa), .texto("+2 +2 +2 +2 …", 171, 170, 38, .rosa, en: 0.6)], ve: "+ 2 muchas veces."),
                Frase("Hay un atajo con *×*. Lo aprendes en las próximas 2 clases.", [.texto("20 mesas", 112, 290, 46), .texto("×", 262, 306, 100, .amarillo, en: 0.3), .texto("próximamente", 171, 376, 38, .amarillo, en: 0.6)].fijos, ve: "20 mesas y un signo de multiplicar. Próximamente."),
            ]),
            Paso(frases: [
                Frase("Hoy practica con *listas cortas*: ahí sumar sale rápido.", juntar(
                    (0..<4).map { .texto("\(4 + $0 * 2)", 56 + Double($0) * 76, 190, 58, .amarillo, en: Double($0) * 0.3) },
                    (0..<3).flatMap { i -> [Trazo] in
                        let x = 60 + Double(i) * 76
                        return [.linea("M\(x) 208Q\(x + 36) 244 \(x + 72) 208", .rosa, en: 0.2 + Double(i) * 0.3, dura: 0.3), .texto("+ 2", x + 36, 268, 32, .rosa, en: 0.3 + Double(i) * 0.3)]
                    }), ve: "4, 6, 8 y 10. Entre un número y el siguiente, + 2."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Arma el lugar 4 de la lista", tipo: .mesas(Mesas(mesas: 4)),
                      guia: "El lugar 4 lleva 4 mesas. Júntalas y comprueba.", casi: "Casi. El lugar dice cuántas mesas van.", bien: "En el lugar 4 caben 10 personas."),
            Ejercicio(instruccion: "Sigue la lista 4, 6, 8, 10…", tipo: .escribir([Cuenta("Lugar 5:", 12), Cuenta("Lugar 6:", 14), Cuenta("Lugar 7:", 16)]),
                      guia: "El 10 está en el lugar 4. Suma 2 cada vez.", casi: "Casi. Empieza en el 10, que es el lugar 4.", bien: "12, 14 y 16 sillas."),
            Ejercicio(instruccion: "En 3, 6, 9, 12, ¿dónde está el 9?", tipo: .elegir(["En el lugar 2", "En el lugar 3", "En el lugar 9"], correcta: 1),
                      guia: "Cuenta los lugares desde el principio.", casi: "Casi. El 9 es el número, no el lugar.", bien: "El 9 está en el lugar 3."),
            Ejercicio(instruccion: "Sigue la lista 5, 8, 11…", tipo: .escribir([Cuenta("Lugar 4:", 14), Cuenta("Lugar 5:", 17)]),
                      guia: "Primero busca cuánto aumenta.", casi: "Casi. Va de 3 en 3, y el 11 es el lugar 3.", bien: "14 y 17: va de 3 en 3."),
            Ejercicio(instruccion: "¿Cuál lista va de 5 en 5?", tipo: .elegir(["5, 6, 7, 8", "2, 7, 12, 17", "5, 15, 25, 35"], correcta: 1),
                      guia: "No importa dónde empieza: mira cuánto aumenta.", casi: "Casi. Resta dos números seguidos: debe dar 5.", bien: "De 2 a 7 hay 5, y de 7 a 12, también."),
        ],
        apunte: Apunte(
            trazos: juntar([.texto("lugar", 50, 56, 28, .amarillo), .texto("número", 54, 112, 28, .rosa), .linea("M12 76H322M104 20V124")],
                           zip([1, 2, 3, 4], 0...).map { .texto("\($0)", 134 + Double($1) * 54, 58, 36, .amarillo) },
                           zip([4, 6, 8, 10], 0...).map { .texto("\($0)", 134 + Double($1) * 54, 114, 36, .rosa) }),
            descripcion: "Tabla: a los lugares 1, 2, 3 y 4 les tocan 4, 6, 8 y 10.",
            ideas: [.init(titulo: "El lugar dice la posición.", detalle: "Lugar 3: el tercero de la lista"), .init(titulo: "El número es lo que hay ahí.", detalle: "En el lugar 3 está el 8")],
            errorComun: "Confundir el lugar con el número que está ahí."),
        sigue: "Sigue: un atajo para no sumar tanto.")

    static let laRegla = Leccion(
        titulo: "Encuentra la regla",
        saludo: "¿Te acuerdas de las 20 mesas de Estela? ¡Hoy sale!",
        promesa: "Vas a encontrar la regla de una lista con dos preguntas.",
        idea: "El extra es lo que iría antes del primero.",
        pasos: [
            Paso(frases: [
                Frase("Cada mesa pone *2 sillas*, y hay ~2 en las puntas~.", Trazo.mesas(3, x: 102, y: 60, lado: 46, puntas: .rosa).fijos, ve: "Tres mesas juntas: una silla arriba y otra abajo de cada una, y una en cada punta."),
                Frase("Con 20 mesas son *20 por 2*, ~más 2~. ¡42 sillas!", [.texto("20 × 2", 118, 240, 62, .amarillo), .texto("+ 2", 262, 240, 62, .rosa, en: 0.5), .texto("= 42", 171, 340, 80, en: 1)], ve: "20 × 2 + 2 = 42."),
            ]),
            Paso(frases: [
                Frase("Esa es la regla *de esta lista*. Otra lista tiene otra.", [.texto("4  6  8  10", 171, 140, 56), .texto("lugar × 2 + 2", 171, 270, 54, .amarillo, en: 0.6)], ve: "4, 6, 8 y 10. Lugar × 2 + 2."),
            ]),
            Paso(frases: [
                Frase("Primera pregunta: ¿de cuánto en cuánto va? *De 4 en 4*.", juntar(
                    lugares([1, 2, 3, 4], x: 70), numeros([5, 9, 13, 17], x: 70),
                    (0..<3).flatMap { i -> [Trazo] in
                        let x = 74 + Double(i) * 72
                        return [.linea("M\(x) 184Q\(x + 32) 218 \(x + 64) 184", .amarillo, en: 0.9 + Double(i) * 0.3, dura: 0.3), .texto("+ 4", x + 32, 240, 30, .amarillo, en: 1.1 + Double(i) * 0.3)]
                    }).fijos, ve: "En los lugares 1, 2, 3 y 4 están 5, 9, 13 y 17. Aumenta de 4 en 4."),
                Frase("Entonces la regla empieza con *lugar por 4*.", [.texto("lugar × 4", 171, 340, 70, .amarillo)], ve: "Lugar × 4."),
            ]),
            Paso(frases: [
                Frase("Segunda: ¿qué iría ~antes del 5~? 5 menos 4: un 1.", juntar(
                    lugares([1, 2, 3], x: 130), numeros([5, 9, 13], x: 130),
                    [.linea("M124 186Q90 222 58 190M58 190l2 18M58 190l18 3", .rosa, en: 0.9), .texto("- 4", 92, 240, 30, .rosa, en: 1.2), .texto("0", 52, 100, 30, .rosa, en: 1.4), .texto("1", 52, 160, 56, .rosa, en: 1.6)]).fijos, ve: "Una flecha va del 5 hacia atrás: menos 4. En el lugar 0 iría un 1."),
                Frase("Ese ~1~ es lo que se suma.", [.texto("lugar × 4", 136, 340, 58, .amarillo), .texto("+ 1", 288, 340, 58, .rosa, en: 0.4)], ve: "Lugar × 4 + 1."),
            ]),
            Paso(frases: [
                Frase("¿Por qué sirve? En el lugar 0, *el × da cero*…", [Trazo.texto("0 × 4 + 1", 171, 130, 64).comoFijo, .subraya(50, 170, y: 150, en: 0.6), .texto("0", 110, 226, 64, .amarillo, en: 1)], ve: "En 0 × 4 + 1, la parte 0 × 4 está subrayada. Abajo dice 0."),
                Frase("…así que ahí ~solo queda el extra~.", [.texto("+ 1", 236, 226, 64, .rosa), .texto("= 1", 171, 340, 84, .rosa, en: 0.6)], ve: "0 + 1 = 1."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es la regla de *8, 11, 14, 17*? Tócala.", juntar(
                    [.texto("8  11  14  17", 171, 78, 52, .amarillo)],
                    zip(["× 3 + 2", "× 3 + 5", "× 8 + 3"], 0...).map { .texto($0, 130, 180 + Double($1) * 84, 46, en: 0.5 + Double($1) * 0.2) }), ve: "8, 11, 14 y 17. Abajo, tres reglas: × 3 + 2, × 3 + 5 y × 8 + 3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(280, 164), (280, 248), (280, 332)], correcto: 1, marca: "sí",
                              bien: "¡Eso! Va de 3 en 3, y antes del 8 iría un 5.", casi: "Casi. ¿De cuánto en cuánto va? ¿Y qué iría antes del 8?")),
            Paso(voz: .estela, frases: [
                Frase("Con las mesas sumamos 2. ¿Entonces siempre se suma 2?", [.texto("+ 2", 171, 180, 96, .rosa), .texto("¿siempre?", 171, 290, 60, en: 0.6)], ve: "+ 2. ¿Siempre?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No: *lo que multiplica* y ~lo que se suma~ cambian.", juntar(regla("4, 6, 8", "× 2", "+ 2", y: 80, en: 0), regla("5, 9, 13", "× 4", "+ 1", y: 150, en: 0.7), regla("8, 11, 14", "× 3", "+ 5", y: 220, en: 1.4)), ve: "Tres listas con su regla. 4, 6, 8: × 2 + 2. 5, 9, 13: × 4 + 1. 8, 11, 14: × 3 + 5."),
                Frase("Compruébala: en 5, 9, 13, *el lugar 3* debe dar 13.", [.texto("3 × 4 + 1 = 13", 171, 340, 54, .amarillo)], ve: "3 × 4 + 1 = 13."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Arma la regla de 7, 10, 13, 16", tipo: .regla(Regla(por: 3, mas: 4)),
                      guia: "¿De cuánto en cuánto va? ¿Qué iría antes del 7?", casi: "Casi. Compara tu lista con la que buscas.", bien: "Va de 3 en 3, y antes del 7 iría un 4."),
            Ejercicio(instruccion: "Las dos preguntas de 6, 11, 16, 21", tipo: .escribir([Cuenta("Cada vez aumenta:", 5), Cuenta("Antes del 6 iría:", 1), Cuenta("Lugar 10:", 51)]),
                      guia: "Con las dos primeras armas la regla.", casi: "Casi. Resta dos números seguidos: 11 menos 6.", bien: "Lugar × 5 + 1. En el lugar 10 hay 51."),
            Ejercicio(instruccion: "Arma la regla de 9, 11, 13, 15", tipo: .regla(Regla(por: 2, mas: 7)),
                      guia: "Haz las dos preguntas.", casi: "Casi. Antes del 9 iría 9 menos lo que aumenta.", bien: "Va de 2 en 2, y antes del 9 iría un 7."),
            Ejercicio(instruccion: "¿Cuál es la regla de 5, 10, 15, 20?", tipo: .elegir(["Lugar × 5 + 2", "Lugar × 5 + 5", "Lugar × 5"], correcta: 2),
                      guia: "¿Qué iría antes del 5? 5 menos 5.", casi: "Casi. Prueba tu regla con el lugar 1: debe dar 5.", bien: "Antes del 5 iría un 0: no se suma nada."),
            Ejercicio(instruccion: "Usa la regla: lugar × 4 + 1", tipo: .escribir([Cuenta("Lugar 10:", 41), Cuenta("Lugar 50:", 201), Cuenta("Lugar 100:", 401)]),
                      guia: "Primero multiplica por 4 y luego suma 1.", casi: "Casi. Primero el ×, después el +.", bien: "¡Listo! El lugar 100, sin escribir la lista."),
        ],
        apunte: Apunte(
            trazos: [.texto("5, 9, 13, 17", 167, 42, 38), .texto("¿de cuánto en cuánto?", 130, 84, 26, .amarillo), .texto("× 4", 294, 84, 34, .amarillo), .texto("¿qué iría antes?", 130, 124, 26, .rosa), .texto("+ 1", 294, 124, 34, .rosa)],
            descripcion: "5, 9, 13 y 17. ¿De cuánto en cuánto? × 4. ¿Qué iría antes? + 1.",
            ideas: [.init(titulo: "1. ¿De cuánto en cuánto va?", detalle: "5, 9, 13 va de 4 en 4: lugar × 4"), .init(titulo: "2. ¿Qué iría antes del primero?", detalle: "5 − 4 = 1: lugar × 4 + 1")],
            errorComun: "Usar la misma regla en todas las listas."),
        sigue: "Sigue: sacar la regla de un dibujo.")

    static let laReglaConN = Leccion(
        titulo: "Una letra para el lugar",
        saludo: "Hoy vamos a escribir la regla bien cortita.",
        promesa: "Vas a escribir cualquier regla con la letra n.",
        idea: "n es el lugar que tú quieras.",
        pasos: [
            Paso(frases: [
                Frase("La regla dice *lugar*, pero el lugar cambia.", [Trazo.texto("lugar × 4 + 1", 171, 130, 54, .amarillo), .subraya(26, 140, y: 148, en: 0.7)], ve: "Lugar × 4 + 1, con la palabra lugar subrayada."),
                Frase("En vez de la palabra pongo una letra: ~n~.", [.texto("n", 86, 280, 80, .rosa), .texto("× 4 + 1", 210, 280, 60, en: 0.5)], ve: "n × 4 + 1."),
            ]),
            Paso(frases: [
                Frase("¿Quiero el lugar 7? Cambio *la n por 7*.", [.texto("n × 4 + 1", 171, 100, 60), .texto("7 × 4 + 1", 171, 200, 60, .amarillo, en: 0.8)], ve: "n × 4 + 1. Abajo, 7 × 4 + 1."),
                Frase("7 por 4, más 1, son ~29~.", [.texto("= 29", 171, 320, 84, .rosa)], ve: "= 29."),
            ]),
            Paso(frases: [
                Frase("Con la n se escribe *cualquier regla*. Las que restan…", [Trazo.texto("lugar × 3 - 1", 171, 90, 44), .texto("n × 3 - 1", 171, 160, 56, .amarillo, en: 0.6)].fijos, ve: "Lugar × 3 − 1 se escribe n × 3 − 1."),
                Frase("…y ~las que bajan~.", [.texto("23 - 3 × lugar", 171, 266, 44), .texto("23 - 3 × n", 171, 336, 56, .rosa, en: 0.6)], ve: "23 − 3 × lugar se escribe 23 − 3 × n."),
            ]),
            Paso(frases: [
                Frase("La regla es *n × 3 + 5*. ¿Qué hay en el lugar 4? Tócalo.", juntar(
                    [.texto("n × 3 + 5", 171, 78, 56, .amarillo)],
                    zip([17, 12, 35], 0...).map { .texto("\($0)", 110, 180 + Double($1) * 84, 58, en: 0.5 + Double($1) * 0.2) }), ve: "n × 3 + 5. Abajo, 17, 12 y 35."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(220, 162), (220, 246), (220, 330)], correcto: 0, marca: "4.º",
                              bien: "¡Eso! 4 por 3 son 12, más 5 son 17.", casi: "Casi. Cambia la n por 4: 4 por 3, más 5.")),
            Paso(voz: .estela, frases: [
                Frase("¿Entonces la n puede valer lo que yo quiera? ¿Hasta 2.5?", [.texto("n = 2.5", 171, 200, 84, .rosa), .texto("¿?", 171, 320, 84, en: 0.6)], ve: "n = 2.5 y un signo de interrogación."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Aquí la n es *un lugar*: 1, 2, 3, 4…", [.texto("1   2   3   4  …", 171, 130, 54, .amarillo)], ve: "1, 2, 3, 4 y así."),
                Frase("Entre el 2.º y el 3.º ~no hay nadie~. No hay lugar 2.5.", [.texto("2.º", 84, 280, 58), .texto("3.º", 258, 280, 58, en: 0.3), .texto("nadie", 171, 340, 40, .rosa, en: 0.7)], ve: "Entre 2.º y 3.º, nadie."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "La regla es n × 3 + 4", tipo: .escribir([Cuenta("Si n = 5:", 19), Cuenta("Si n = 9:", 31), Cuenta("Si n = 30:", 94)]),
                      guia: "Cambia la n por el número que te dan.", casi: "Casi. Primero por 3 y después más 4.", bien: "19, 31 y 94."),
            Ejercicio(instruccion: "¿Cómo escribes «lugar por 6, menos 1»?", tipo: .elegir(["6 − n × 1", "n × 6 − 1", "n − 1 × 6"], correcta: 1),
                      guia: "Cambia la palabra lugar por la n.", casi: "Casi. Sigue el mismo orden de la frase.", bien: "n × 6 − 1."),
            Ejercicio(instruccion: "Una que baja: 40 − 3 × n", tipo: .escribir([Cuenta("Si n = 5:", 25), Cuenta("Si n = 10:", 10), Cuenta("Si n = 13:", 1)]),
                      guia: "Primero 3 por n, después la resta.", casi: "Casi. Multiplica y luego quítaselo a 40.", bien: "25, 10 y 1."),
            Ejercicio(instruccion: "Cuadrados de palitos: 4, 7, 10. ¿Cuál es?", tipo: .elegir(["n × 4", "n + 3", "n × 3 + 1"], correcta: 2),
                      guia: "3 por cuadrado, y el de la orilla.", casi: "Casi. Pruébala con n = 2: debe dar 7.", bien: "Si n = 2: 2 × 3 + 1 = 7."),
            Ejercicio(instruccion: "Escribe lo que falta en la regla", tipo: .escribir([Cuenta("6, 11, 16: n ×", 5, "+ 1"), Cuenta("9, 12, 15: n × 3 +", 6), Cuenta("8, 16, 24: n ×", 8)]),
                      guia: "Haz las dos preguntas en cada lista.", casi: "Casi. ¿Qué te falta: lo que multiplica o el extra?", bien: "¡Listo! Ya escribes reglas con n."),
        ],
        apunte: Apunte(
            trazos: [.texto("n × 4 + 1", 167, 48, 42, .amarillo), .texto("n = 7", 70, 112, 32, .rosa), .flecha(116, 102, 146, 102), .texto("7 × 4 + 1 = 29", 240, 112, 28)],
            descripcion: "n × 4 + 1. Si n = 7: 7 × 4 + 1 = 29.",
            ideas: [.init(titulo: "n es el lugar que tú quieras.", detalle: "Si n = 7: 7 × 4 + 1 = 29"), .init(titulo: "Con n se escribe cualquier regla.", detalle: "n × 3 − 1, o 23 − 3 × n")],
            errorComun: "Creer que n vale siempre lo mismo."),
        sigue: "Sigue: usar la regla de regreso.")

    // MARK: Dibujos

    private static func lugares(_ n: [Int], x: Double) -> [Trazo] {
        zip(n, 0...).map { .texto("\($0)", x + Double($1) * 72, 100, 30, .tenue, en: Double($1) * 0.1) }
    }

    private static func numeros(_ n: [Int], x: Double) -> [Trazo] {
        zip(n, 0...).map { .texto("\($0)", x + Double($1) * 72, 160, 52, en: 0.2 + Double($1) * 0.15) }
    }

    /// Una lista con su regla en un renglón.
    private static func regla(_ lista: String, _ por: String, _ mas: String, y: Double, en inicio: Double) -> [Trazo] {
        [.texto(lista, 88, y, 36, en: inicio), .flecha(170, y - 11, 196, y - 11, .gis, en: inicio + 0.2), .texto(por, 242, y, 42, .amarillo, en: inicio + 0.4), .texto(mas, 304, y, 42, .rosa, en: inicio + 0.6)]
    }

    private static func fila(_ numeros: [Int], y: Double, _ tinta: Trazo.Tinta, en inicio: Double = 0.2) -> [Trazo] {
        zip(numeros, 0...).map { .texto("\($0)", 130 + Double($1) * 54, y, 42, tinta, en: inicio + Double($1) * 0.2) }
    }

    private static let tabla: [Trazo] = juntar(
        [Trazo.texto("mesas", 56, 142, 30), .texto("sillas", 56, 232, 30), .linea("M20 178H322M104 90V280", dura: 0.3)],
        fila([1, 2, 3, 4], y: 150, .gis, en: 0), fila([4, 6, 8, 10], y: 240, .gis, en: 0)).fijos
}
