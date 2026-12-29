import Foundation

// Sucesiones, clases 1 a 4.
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
                    zip([9, 10, 12], 0...).map { .texto("\($0)", 110, 180 + Double($1) * 84, 58, en: 0.5 + Double($1) * 0.2) }), ve: "4, 6, 8 y un signo de interrogación. Abajo, 9, 10 y 12."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(220, 162), (220, 246), (220, 330)], correcto: 1, marca: "+ 2",
                              bien: "¡Eso! 8 más 2 son 10.", casi: "Casi. Cada vez se suman 2. ¿Cuánto es 8 más 2?")),
            Paso(voz: .vale, frases: [
                Frase("Con 2 mesas deberían ser 8 sillas, porque 4 y 4 son 8, ¿no?", [.texto("4 + 4 = 8", 171, 220, 72)], ve: "4 + 4 = 8."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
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
            Paso(voz: .vale, frases: [
                Frase("¿Y para 20 mesas tengo que escribir toda la tabla?", juntar(
                    [.texto("1  2  3  4  5  6", 171, 130, 40), .texto("7  8  9  …", 171, 200, 40, en: 0.5), .texto("20 ¿?", 171, 310, 72, .rosa, en: 1)]), ve: "1, 2, 3, 4, 5, 6, 7, 8, 9… hasta 20."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Hay atajo?"),
            Paso(frases: [
                Frase("Se puede, pero son ~20 lugares~. Es fácil equivocarse.", [.texto("+2 +2 +2 +2 +2", 171, 110, 38, .rosa), .texto("+2 +2 +2 +2 …", 171, 170, 38, .rosa, en: 0.6)], ve: "+ 2 muchas veces."),
                Frase("Hay un atajo: *una regla*. Lo vemos en la próxima clase.", [.texto("regla", 171, 310, 84, .amarillo)], ve: "Regla."),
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
        sigue: "Sigue: calcular el lugar 20 sin contar.")

    static let laRegla = Leccion(
        titulo: "La regla de la fiesta",
        saludo: "¡Ahora son 20 mesas! Hay que calcular rápido.",
        promesa: "Vas a encontrar una regla que da cualquier lugar sin ir uno por uno.",
        idea: "Lo que aumenta, multiplica.",
        pasos: [
            Paso(frases: [
                Frase("Cada mesa pone *2 sillas*: una arriba y otra abajo.", Array(Trazo.mesas(3, x: 62, y: 130, lado: 72, puntas: .rosa).prefix(2)).fijos, ve: "Tres mesas juntas con una silla arriba y otra abajo de cada una."),
                Frase("Y siempre hay ~2 en las puntas~.", Array(Trazo.mesas(3, x: 62, y: 130, lado: 72, puntas: .rosa).suffix(1)).desdeCero, ve: "Una silla más en cada punta."),
            ]),
            Paso(frases: [
                Frase("Con 3 mesas: *3 por 2*…", juntar(Trazo.mesas(3, x: 102, y: 60, lado: 46, puntas: .rosa).fijos, [.texto("3 × 2", 120, 270, 66, .amarillo, en: 1.2)]), ve: "Tres mesas. 3 × 2."),
                Frase("…~más las 2~ de las puntas. ¡Son 8!", [.texto("+ 2", 256, 270, 66, .rosa), .texto("= 8", 171, 366, 72, en: 0.6)], ve: "3 × 2 + 2 = 8."),
            ]),
            Paso(frases: [
                Frase("Con 20 mesas hago lo mismo: *20 por 2*, más 2.", [Trazo.texto("20 × 2", 120, 160, 64, .amarillo), .texto("+ 2", 266, 160, 64, .rosa, en: 0.5)].fijos, ve: "20 × 2 + 2."),
                Frase("¡~42 sillas~ sin dibujar ni una!", [.texto("= 42", 171, 300, 104, .rosa)], ve: "= 42."),
            ]),
            Paso(frases: [
                Frase("Esta es *la regla*, y sirve para cualquier lugar.", [Trazo.texto("lugar × 2 + 2", 171, 120, 54, .amarillo).comoFijo], ve: "Lugar × 2 + 2."),
                Frase("Se multiplica por 2 porque la lista va ~de 2 en 2~.", juntar(
                    (0..<4).map { .texto("\(4 + $0 * 2)", 52 + Double($0) * 80, 270, 54, en: Double($0) * 0.15) },
                    (0..<3).flatMap { i -> [Trazo] in
                        let x = 56 + Double(i) * 80
                        return [.linea("M\(x) 290Q\(x + 38) 326 \(x + 74) 292", .rosa, en: 0.8 + Double(i) * 0.3, dura: 0.3), .texto("+ 2", x + 38, 348, 30, .rosa, en: 1 + Double(i) * 0.3)]
                    }), ve: "4, 6, 8 y 10: aumenta de 2 en 2."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es la regla de *5, 8, 11, 14*? Tócala.", juntar(
                    [.texto("5  8  11  14", 171, 78, 52, .amarillo)],
                    zip(["× 2 + 3", "× 3 + 2", "× 5"], 0...).map { .texto($0, 130, 180 + Double($1) * 84, 46, en: 0.5 + Double($1) * 0.2) }), ve: "5, 8, 11 y 14. Abajo, tres reglas: × 2 + 3, × 3 + 2 y × 5."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(280, 164), (280, 248), (280, 332)], correcto: 1, marca: "sí",
                              bien: "¡Eso! Va de 3 en 3: lugar por 3, más 2.", casi: "Casi. ¿De cuánto en cuánto va? Eso es lo que multiplica.")),
            Paso(voz: .vale, frases: [
                Frase("Ya sé que es por 3. ¿Pero cómo supiste que era más 2?", [.texto("5  8  11  14", 171, 120, 52), .texto("× 3 + ¿?", 171, 270, 72, .rosa, en: 0.6)], ve: "5, 8, 11 y 14. × 3 + un signo de interrogación."),
            ], cara: .sorpresa, pose: .baja, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Prueba con *el lugar 1*: 1 por 3 son 3.", [.texto("lugar 1", 171, 90, 44, .amarillo), .texto("1 × 3 = 3", 171, 170, 60, .amarillo, en: 0.5)], ve: "Lugar 1: 1 × 3 = 3."),
                Frase("Pero ahí va ~un 5~. Faltan 2: eso se suma.", [.texto("3 + 2 = 5", 171, 290, 70, .rosa)], ve: "3 + 2 = 5."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Arma la regla de 4, 6, 8, 10", tipo: .regla(Regla(por: 2, mas: 2)),
                      guia: "Mueve los números hasta que salga la misma lista.", casi: "Casi. Compara tu lista con la que buscas.", bien: "Lugar × 2 + 2: la regla de la fiesta."),
            Ejercicio(instruccion: "Arma la regla de 5, 8, 11, 14", tipo: .regla(Regla(por: 3, mas: 2)),
                      guia: "¿De cuánto en cuánto va? Empieza por ahí.", casi: "Casi. Lo que aumenta multiplica; lo que falta, se suma.", bien: "Lugar × 3 + 2."),
            Ejercicio(instruccion: "¿Cuál es la regla de 7, 12, 17, 22?", tipo: .elegir(["Lugar × 5 + 2", "Lugar × 2 + 5", "Lugar × 7"], correcta: 0),
                      guia: "Va de 5 en 5. Después prueba con el lugar 1.", casi: "Casi. Lo que aumenta es lo que multiplica.", bien: "1 × 5 + 2 = 7, y luego de 5 en 5."),
            Ejercicio(instruccion: "Mesas largas: junta para 14 personas", tipo: .mesas(Mesas(mesas: 3, larga: true)),
                      guia: "Cada mesa larga pone 4 sillas. Las puntas, 2.", casi: "Casi. Cuenta 4 por mesa y 2 más de las puntas.", bien: "3 × 4 + 2 = 14."),
            Ejercicio(instruccion: "Usa la regla: lugar × 2 + 2", tipo: .escribir([Cuenta("Lugar 10:", 22), Cuenta("Lugar 50:", 102), Cuenta("Lugar 100:", 202)]),
                      guia: "Primero multiplica por 2 y luego suma 2.", casi: "Casi. Primero el ×, después el +.", bien: "¡Listo! 100 mesas y ni un dibujo."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.mesas(3, x: 32, y: 48, lado: 38, puntas: .rosa), [.texto("lugar × 2", 218, 60, 32, .amarillo), .texto("+ 2", 304, 60, 32, .rosa), .texto("20 × 2 + 2 = 42", 240, 112, 25)]),
            descripcion: "Tres mesas juntas. Lugar × 2 + 2. Con 20: 20 × 2 + 2 = 42.",
            ideas: [.init(titulo: "Lo que aumenta, multiplica.", detalle: "De 2 en 2: lugar × 2"), .init(titulo: "El lugar 1 dice cuánto sumar.", detalle: "1 × 2 = 2, y hay 4: faltan 2")],
            errorComun: "Multiplicar por el primer número de la lista."),
        sigue: "Sigue: escribir la regla con una sola letra.")

    static let laReglaConN = Leccion(
        titulo: "Una letra para el lugar",
        saludo: "Hoy vamos a escribir la regla bien cortita.",
        promesa: "Vas a escribir reglas con n y a saber si un número está en la lista.",
        idea: "n es el lugar que tú quieras.",
        pasos: [
            Paso(frases: [
                Frase("La regla dice *lugar*, pero el lugar cambia.", [Trazo.texto("lugar × 2 + 2", 171, 130, 54, .amarillo), .subraya(26, 116, y: 148, en: 0.7)], ve: "Lugar × 2 + 2, con la palabra lugar subrayada."),
                Frase("En vez de la palabra pongo una letra: ~n~.", [.texto("n", 86, 280, 80, .rosa), .texto("× 2 + 2", 210, 280, 60, en: 0.5)], ve: "n × 2 + 2."),
            ]),
            Paso(frases: [
                Frase("¿Quiero el lugar 7? Cambio *la n por 7*.", [.texto("n × 2 + 2", 171, 100, 60), .texto("7 × 2 + 2", 171, 200, 60, .amarillo, en: 0.8)], ve: "n × 2 + 2. Abajo, 7 × 2 + 2."),
                Frase("7 por 2, más 2, son ~16~.", [.texto("= 16", 171, 320, 84, .rosa)], ve: "= 16."),
            ]),
            Paso(frases: [
                Frase("¿Habrá un lugar con 50 sillas? Primero quito *las 2 puntas*.", [.texto("50 - 2 = 48", 171, 130, 58, .amarillo)], ve: "50 − 2 = 48."),
                Frase("Y luego reparto ~de 2 en 2~. ¡Sí! Son 24 mesas.", [.texto("48 ÷ 2 = 24", 171, 250, 58, .rosa), .texto("n = 24", 171, 350, 64, en: 0.8)], ve: "48 ÷ 2 = 24. n = 24."),
            ]),
            Paso(frases: [
                Frase("La regla es *n × 3 + 1*. ¿Qué hay en el lugar 4? Tócalo.", juntar(
                    [.texto("n × 3 + 1", 171, 78, 56, .amarillo)],
                    zip([8, 13, 31], 0...).map { .texto("\($0)", 110, 180 + Double($1) * 84, 58, en: 0.5 + Double($1) * 0.2) }), ve: "n × 3 + 1. Abajo, 8, 13 y 31."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(220, 162), (220, 246), (220, 330)], correcto: 1, marca: "4.º",
                              bien: "¡Eso! 4 por 3 son 12, más 1 son 13.", casi: "Casi. Cambia la n por 4: 4 por 3, más 1.")),
            Paso(voz: .vale, frases: [
                Frase("¿Y 25 sillas? Siempre salen pares. ¡El 25 no puede estar!", [.texto("4  6  8  10  12", 171, 140, 46), .texto("¿25?", 171, 280, 84, .rosa, en: 0.7)], ve: "4, 6, 8, 10 y 12. ¿25?"),
            ], cara: .sorpresa, pose: .baja, boton: "¿Tiene razón?", valeSonrie: true),
            Paso(frases: [
                Frase("¡Muy bien visto! Quito las 2 puntas y quedan *23*.", [.texto("25 - 2 = 23", 171, 130, 58, .amarillo)], ve: "25 − 2 = 23."),
                Frase("23 no se reparte de 2 en 2: ~sobra 1~. No está en la lista.", [.texto("23 ÷ 2", 171, 250, 58, .rosa), .texto("sobra 1", 171, 316, 46, .rosa, en: 0.6)], ve: "23 ÷ 2, sobra 1."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "La regla es n × 2 + 2", tipo: .escribir([Cuenta("Si n = 5:", 12), Cuenta("Si n = 9:", 20), Cuenta("Si n = 30:", 62)]),
                      guia: "Cambia la n por el número que te dan.", casi: "Casi. Primero por 2 y después más 2.", bien: "12, 20 y 62."),
            Ejercicio(instruccion: "¿En qué se equivocó Vale?", tipo: .corregir(Correccion(
                dice: "Puse 3 mesas en la fiesta y conté 12 sillas.", dibujo: ("sucesiones", TemaSucesiones.v(3, separadas: true)), error: "No juntó las mesas", otras: ["Usó mesas largas", "Le faltó una mesa"],
                arregla: "Ahora arréglalo: junta las 3 mesas", .mesas(Mesas(mesas: 3)), guia: "¡Eso fue! Júntalas y comprueba.")),
                      guia: "Solo hay un error. Mira cómo puso las mesas.", casi: "Casi. Compara su dibujo con una fila de mesas juntas.", bien: "Juntas, 3 mesas tienen 8 sillas."),
            Ejercicio(instruccion: "Arma la regla de 6, 10, 14, 18", tipo: .regla(Regla(por: 4, mas: 2)),
                      guia: "¿De cuánto en cuánto va?", casi: "Casi. Va de 4 en 4. Revisa el lugar 1.", bien: "n × 4 + 2: la de las mesas largas."),
            Ejercicio(instruccion: "¿Qué número está en 3, 6, 9, 12…?", tipo: .elegir(["20", "30", "40"], correcta: 1),
                      guia: "La regla es n × 3. ¿Cuál se reparte de 3 en 3?", casi: "Casi. Divide entre 3: no debe sobrar nada.", bien: "30 ÷ 3 = 10: está en el lugar 10."),
            Ejercicio(instruccion: "¿Cuántas mesas? La regla es n × 2 + 2", tipo: .escribir([Cuenta("10 sillas, n =", 4), Cuenta("22 sillas, n =", 10), Cuenta("42 sillas, n =", 20)]),
                      guia: "Quita las 2 puntas y reparte de 2 en 2.", casi: "Casi. Primero quita 2 y después divide entre 2.", bien: "¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: [.texto("n × 2 + 2", 167, 48, 42, .amarillo), .texto("n = 7", 70, 112, 32, .rosa), .flecha(116, 102, 146, 102), .texto("7 × 2 + 2 = 16", 240, 112, 28)],
            descripcion: "n × 2 + 2. Si n = 7: 7 × 2 + 2 = 16.",
            ideas: [.init(titulo: "n es el lugar que tú quieras.", detalle: "Si n = 7: 7 × 2 + 2 = 16"), .init(titulo: "Para regresar, haz lo contrario.", detalle: "50 − 2 = 48, y 48 ÷ 2 = 24")],
            errorComun: "Creer que n vale siempre lo mismo."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    // MARK: Dibujos

    private static func fila(_ numeros: [Int], y: Double, _ tinta: Trazo.Tinta, en inicio: Double = 0.2) -> [Trazo] {
        zip(numeros, 0...).map { .texto("\($0)", 134 + Double($1) * 52, y, 42, tinta, en: inicio + Double($1) * 0.2) }
    }

    private static let tabla: [Trazo] = juntar(
        [Trazo.texto("mesas", 56, 142, 30), .texto("sillas", 56, 232, 30), .linea("M20 178H322M104 90V280", dura: 0.3)],
        fila([1, 2, 3, 4], y: 150, .gis, en: 0), fila([4, 6, 8, 10], y: 240, .gis, en: 0)).fijos
}
