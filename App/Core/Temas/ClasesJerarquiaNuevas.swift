import Foundation

// Operaciones y jerarquía: las clases que se agregaron para no dar nada por sabido.
extension Leccion {
    static let repartirVaAntes = Leccion(
        titulo: "Repartir también va antes",
        saludo: "Ayer juntamos charolas. Hoy las vamos a repartir.",
        promesa: "Vas a ver por qué la división va antes que la suma.",
        idea: "Dividir también es un paquete.",
        pasos: [
            Paso(frases: [
                Frase("Hay *12 conchas* y 3 charolas vacías.", rejilla(2, 6, x: 76, y: 50, paso: 38).fijos, ve: "Doce conchas."),
                Frase("Las reparto igual: quedan ~4 en cada una~.", Trazo.charolas(3, de: 4, x: 38, y: 150, .rosa), ve: "Tres charolas con 4 conchas cada una."),
                Frase("Repartir es *dividir*: 12 entre 3 son 4.", [.texto("12 ÷ 3 = 4", 171, 330, 66, .amarillo)], ve: "12 ÷ 3 = 4."),
            ]),
            Paso(frases: [
                Frase("Tú ya tenías ~2 conchas~…", juntar(Trazo.bolitas(2, x: 68, y: 110, r: 16, paso: 44, .rosa), [.texto("2", 90, 200, 66, .rosa, en: 0.5)]).fijos, ve: "Dos conchas sueltas y el número 2."),
                Frase("…y te llevas *una charola* de las repartidas.", juntar(Trazo.charolas(1, de: 4, x: 196, y: 70), [.texto("+", 134, 200, 54, en: 0.6), .texto("12 ÷ 3", 238, 200, 54, .amarillo, en: 0.9)]).fijos, ve: "Una charola de 4. 2 + 12 ÷ 3."),
            ]),
            Paso(frases: [
                Frase("Primero *el reparto*: 12 entre 3 son 4.",
                      [Trazo.texto("2 + 12 ÷ 3", 171, 120, 66).comoFijo, .subraya(142, 296, y: 140, en: 0.7), .texto("4", 222, 218, 70, .amarillo, en: 1.2)], ve: "En 2 + 12 ÷ 3, la parte 12 ÷ 3 está subrayada. Abajo dice 4."),
                Frase("Y luego ~las 2 que ya tenías~: son 6.", [.texto("2 +", 116, 218, 70, .rosa), .texto("= 6", 171, 334, 80, en: 0.7)], ve: "2 + 4 = 6."),
            ]),
            Paso(frases: [
                Frase("¿Cuál va primero en *10 − 8 ÷ 2*? Toca el lugar del signo.", enFila([("10", 52), ("-", 116), ("8", 170), ("÷", 228), ("2", 286)]), ve: "10 − 8 ÷ 2, con un lugar para tocar debajo de cada signo."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(116, 262), (228, 262)], correcto: 1, marca: "1.º",
                              bien: "¡Eso! 8 entre 2 son 4, y 10 menos 4 son 6.", casi: "Casi. Busca el signo que reparte.")),
            Paso(voz: .estela, frases: [
                Frase("Yo fui en orden: 2 más 12 son 14, entre 3… ¡no sale exacto!", [.texto("2 + 12 = 14", 171, 150, 58), .texto("14 ÷ 3 = ¿?", 171, 260, 58, .rosa, en: 0.8)], ve: "2 + 12 = 14. 14 ÷ 3 es igual a un signo de interrogación."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Así repartes ~también tus 2 conchas~.", juntar(rejilla(2, 6, x: 76, y: 60, paso: 38), Trazo.bolitas(2, x: 152, y: 150, r: 13, paso: 38, .rosa, en: 0.8)), ve: "Doce conchas y otras 2, todas juntas."),
                Frase("Pero las tuyas no se reparten. Por eso *primero el ÷*.", [.texto("2 + 12 ÷ 3", 171, 260, 60), .subraya(146, 284, y: 278, en: 0.4), .texto("= 2 + 4 = 6", 171, 356, 52, .amarillo, en: 0.9)], ve: "2 + 12 ÷ 3 = 2 + 4 = 6."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Toca el signo que va primero", tipo: .reducir(Reduccion("2 + 12 ÷ 3")),
                      guia: "Tus 2 conchas no se reparten.", casi: "Casi. Primero el reparto.", bien: "12 ÷ 3 = 4, y 2 + 4 = 6."),
            Ejercicio(instruccion: "Resuelve paso a paso", tipo: .reducir(Reduccion("10 − 8 ÷ 2")),
                      guia: "¿Cuál signo reparte?", casi: "Casi. La división va antes que la resta.", bien: "10 − 4 = 6."),
            Ejercicio(instruccion: "Tienes $5 y te toca la mitad de $6. ¿Cuál es?", tipo: .elegir(["6 + 5 ÷ 2", "5 + 6 + 2", "5 + 6 ÷ 2"], correcta: 2),
                      guia: "La mitad es dividir entre 2. ¿Qué se divide?", casi: "Casi. Solo los $6 se reparten.", bien: "5 + 3 = 8 pesos."),
            Ejercicio(instruccion: "Resuelve paso a paso: el ÷ está al principio", tipo: .reducir(Reduccion("20 ÷ 4 + 3")),
                      guia: "No importa dónde esté: el ÷ va antes.", casi: "Casi. Primero 20 ÷ 4.", bien: "5 + 3 = 8."),
            Ejercicio(instruccion: "Escribe el resultado", tipo: .escribir([Cuenta("8 ÷ 2 + 6 =", 10), Cuenta("3 + 10 ÷ 5 =", 5), Cuenta("9 − 6 ÷ 3 =", 7)]),
                      guia: "Primero el reparto.", casi: "Casi. Resuelve primero el ÷.", bien: "¡Listo! Ya sabes repartir a tiempo."),
        ],
        apunte: Apunte(
            trazos: [.texto("2 + 12 ÷ 3", 167, 54, 48), .subraya(148, 258, y: 68), .texto("= 2 + 4 = 6", 167, 118, 38, .amarillo)],
            descripcion: "2 + 12 ÷ 3 = 2 + 4 = 6.",
            ideas: [.init(titulo: "Dividir es repartir un paquete.", detalle: "12 conchas en 3 charolas: 4"), .init(titulo: "Primero el reparto, luego lo demás.", detalle: "10 − 8 ÷ 2 = 10 − 4 = 6")],
            errorComun: "Repartir también lo que estaba aparte."),
        sigue: "Sigue: una regla para todas las cuentas.")

    static let dosPaquetes = Leccion(
        titulo: "Dos paquetes juntos",
        saludo: "¿Y si en la misma cuenta hay dos multiplicaciones?",
        promesa: "Vas a resolver cuentas con dos paquetes.",
        idea: "Primero todos los paquetes.",
        pasos: [
            Paso(frases: [
                Frase("En una mesa hay *2 charolas de 5*…", Trazo.charolas(2, de: 5, x: 86, y: 50).fijos, ve: "Dos charolas con 5 conchas."),
                Frase("…y en la otra, ~3 charolas de 4~. ¿Cuántas son?", Trazo.charolas(3, de: 4, x: 38, y: 220, .rosa).fijos, ve: "Tres charolas con 4 conchas."),
            ]),
            Paso(frases: [
                Frase("Cada mesa es un paquete: *2 por 5*…", [Trazo.texto("2 × 5", 80, 180, 54, .amarillo)].fijos, ve: "2 × 5."),
                Frase("…y ~3 por 4~. Se juntan con un más.", [.texto("+", 171, 180, 52), .texto("3 × 4", 262, 180, 54, .rosa, en: 0.4)], ve: "2 × 5 + 3 × 4."),
            ]),
            Paso(frases: [
                Frase("Primero *un paquete*: son 10.", [Trazo.texto("2 × 5 + 3 × 4", 171, 100, 52).comoFijo, .subraya(40, 132, y: 118, en: 0.7), .texto("10", 86, 190, 60, .amarillo, en: 1.1)], ve: "En 2 × 5 + 3 × 4, la parte 2 × 5 está subrayada. Abajo dice 10."),
                Frase("Luego ~el otro~: son 12.", [.subraya(210, 302, y: 118, .rosa), .texto("12", 256, 190, 60, .rosa, en: 0.5)], ve: "La parte 3 × 4 está subrayada. Abajo dice 12."),
                Frase("Y al final *los junto*: 22.", [.texto("+", 171, 188, 52, .amarillo), .texto("= 22", 171, 320, 84, .amarillo, en: 0.5)], ve: "10 + 12 = 22."),
            ]),
            Paso(frases: [
                Frase("Puedes empezar por *el que quieras*.", [Trazo.texto("10 + 3 × 4", 171, 110, 52), .texto("2 × 5 + 12", 171, 190, 52, en: 0.7)].fijos, ve: "10 + 3 × 4 y 2 × 5 + 12."),
                Frase("Los dos caminos ~llegan a 22~.", [.texto("22", 171, 330, 90, .rosa)], ve: "22."),
            ]),
            Paso(frases: [
                Frase("¿Cuál signo va *al final* en 4 × 2 + 6 ÷ 3? Tócalo.", enFila([("4", 34), ("×", 84), ("2", 132), ("+", 178), ("6", 224), ("÷", 268), ("3", 312)], tam: 56), ve: "4 × 2 + 6 ÷ 3, con un lugar para tocar debajo de cada signo."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(84, 262), (178, 262), (268, 262)], correcto: 1, marca: "3.º",
                              bien: "¡Eso! Primero 8 y 2, y al final se juntan: 10.", casi: "Casi. × y ÷ son paquetes. ¿Cuál los junta?")),
            Paso(voz: .estela, frases: [
                Frase("2 por 5, 10. Más 3, 13. Por 4, 52. ¿Voy bien?", [.texto("2 × 5 = 10", 171, 120, 50), .texto("10 + 3 = 13", 171, 200, 50, .rosa, en: 0.6), .texto("13 × 4 = 52", 171, 280, 50, .rosa, en: 1.2)], ve: "2 × 5 = 10. 10 + 3 = 13. 13 × 4 = 52."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Ahí rompiste un paquete: ~el 3 va con el 4~.", [Trazo.texto("2 × 5 + 3 × 4", 171, 110, 52).comoFijo, .linea("M197 58h122v68h-122z", .rosa, grosor: 5, en: 0.6)], ve: "En 2 × 5 + 3 × 4, un marco encierra 3 × 4."),
                Frase("Termina *todos los paquetes* antes de juntar.", [.texto("10 + 12 = 22", 171, 250, 58, .amarillo)], ve: "10 + 12 = 22."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Resuelve paso a paso", tipo: .reducir(Reduccion("2 × 5 + 3 × 4")),
                      guia: "Hay dos paquetes. Empieza por el que quieras.", casi: "Casi. Resuelve los dos × antes de sumar.", bien: "10 + 12 = 22. Los dos paquetes primero."),
            Ejercicio(instruccion: "2 jugos de $8 y 3 panes de $5. ¿Cuál es?", tipo: .elegir(["2 × 8 + 3 × 5", "2 + 8 × 3 + 5", "2 × 8 × 3 × 5"], correcta: 0),
                      guia: "Los jugos son un paquete y los panes, otro.", casi: "Casi. Cada paquete lleva su ×, y se juntan con +.", bien: "16 + 15 = 31 pesos."),
            Ejercicio(instruccion: "Resuelve paso a paso: hay una resta en medio", tipo: .reducir(Reduccion("4 × 6 − 10 ÷ 2")),
                      guia: "¿Cuáles son los dos paquetes?", casi: "Casi. La resta va hasta el final.", bien: "24 − 5 = 19."),
            Ejercicio(instruccion: "Resuelve paso a paso", tipo: .reducir(Reduccion("12 ÷ 3 + 2 × 4")),
                      guia: "Uno reparte y el otro junta charolas.", casi: "Casi. Deja la suma para el final.", bien: "4 + 8 = 12."),
            Ejercicio(instruccion: "Escribe el resultado", tipo: .escribir([Cuenta("3 × 3 + 2 × 2 =", 13), Cuenta("5 × 4 − 6 ÷ 2 =", 17), Cuenta("8 ÷ 4 + 9 ÷ 3 =", 5)]),
                      guia: "Anota lo que da cada paquete.", casi: "Casi. Resuelve los dos paquetes por separado.", bien: "¡Listo! Ya puedes con dos paquetes."),
        ],
        apunte: Apunte(
            trazos: [.texto("2 × 5 + 3 × 4", 167, 50, 44), .subraya(56, 134, y: 64), .subraya(200, 278, y: 64, .rosa), .texto("10", 95, 118, 40, .amarillo), .texto("+", 167, 118, 36), .texto("12", 239, 118, 40, .rosa)],
            descripcion: "2 × 5 + 3 × 4 = 10 + 12.",
            ideas: [.init(titulo: "Primero todos los paquetes.", detalle: "2 × 5 + 3 × 4 = 10 + 12"), .init(titulo: "Al final se juntan o se quitan.", detalle: "10 + 12 = 22")],
            errorComun: "Sumar antes de terminar el segundo paquete."),
        sigue: "Sigue: cómo avisar que quieres sumar primero.")

    static let empateSumaYResta = Leccion(
        titulo: "Cuando empatan + y −",
        saludo: "Hoy no hay paquetes. Entonces, ¿quién va primero?",
        promesa: "Vas a resolver sumas y restas seguidas sin equivocarte.",
        idea: "Si empatan, de izquierda a derecha.",
        pasos: [
            Paso(frases: [
                Frase("Tienes 10 pesos, *gastas 4* y te regalan 3.", [Trazo.texto("10 - 4 + 3", 171, 180, 66).comoFijo], ve: "10 − 4 + 3."),
                Frase("Aquí no hay paquetes. ¿Cuál va ~primero~?", [.flecha(128, 280, 128, 206, .rosa), .flecha(218, 280, 218, 206, .rosa, en: 0.3), .texto("¿?", 172, 330, 54, .rosa, en: 0.7)], ve: "Dos flechas señalan el signo menos y el signo más."),
            ]),
            Paso(frases: [
                Frase("El + y el − *empatan*: ninguno le gana al otro.", [.linea("M70 50H272V152H70z", .amarillo, grosor: 5), .texto("+ -", 171, 126, 76, .amarillo, en: 0.6)], ve: "+ y − dentro del mismo marco."),
                Frase("Entonces voy ~de izquierda a derecha~, como leo.", [.texto("10 - 4 + 3", 171, 270, 66), .flecha(50, 316, 292, 316, .rosa, en: 0.7)], ve: "10 − 4 + 3 con una flecha de izquierda a derecha."),
            ]),
            Paso(frases: [
                Frase("Es lo que pasó: *gasto 4* y me quedan 6…", [Trazo.texto("10 - 4 + 3", 171, 100, 66).comoFijo, .subraya(46, 198, y: 118, en: 0.6), .texto("6", 116, 200, 66, .amarillo, en: 1)], ve: "En 10 − 4 + 3, la parte 10 − 4 está subrayada. Abajo dice 6."),
                Frase("…y luego ~me regalan 3~: tengo 9.", [.texto("+ 3", 236, 200, 66, .rosa), .texto("= 9", 171, 320, 84, en: 0.6)], ve: "6 + 3 = 9."),
            ]),
            Paso(frases: [
                Frase("Con dos restas es igual: *12 menos 5* son 7…", [Trazo.texto("12 - 5 - 2", 171, 100, 66).comoFijo, .subraya(46, 198, y: 118, en: 0.6), .texto("7", 116, 200, 66, .amarillo, en: 1)], ve: "En 12 − 5 − 2, la parte 12 − 5 está subrayada. Abajo dice 7."),
                Frase("…y ~7 menos 2~ son 5.", [.texto("- 2", 236, 200, 66, .rosa), .texto("= 5", 171, 320, 84, en: 0.6)], ve: "7 − 2 = 5."),
            ]),
            Paso(frases: [
                Frase("¿Qué va primero en *8 − 3 + 2*? Toca el lugar del signo.", enFila([("8", 56), ("-", 114), ("3", 171), ("+", 228), ("2", 286)]), ve: "8 − 3 + 2, con un lugar para tocar debajo de cada signo."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(114, 262), (228, 262)], correcto: 0, marca: "1.º",
                              bien: "¡Eso! 8 menos 3 son 5, y 5 más 2 son 7.", casi: "Casi. Empatan: va el que está más a la izquierda.")),
            Paso(voz: .estela, frases: [
                Frase("Yo sumé primero: 4 más 3 son 7, y 10 menos 7 son 3.", [.texto("4 + 3 = 7", 171, 150, 60, .rosa), .texto("10 - 7 = 3", 171, 260, 60, .rosa, en: 0.7)], ve: "4 + 3 = 7 y 10 − 7 = 3."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Así ~gastaste también los 3~ que te regalaron.", [.texto("10 - 7", 171, 110, 66, .rosa), .tacha(96, 246, y: 90, .gis, en: 0.6)], ve: "10 − 7, tachado."),
                Frase("El menos solo le toca *al 4*. El 3 se suma.", [Trazo.texto("10", 60, 230, 62).comoFijo, .texto("- 4", 154, 230, 62, .amarillo, en: 0.3), .texto("+ 3", 264, 230, 62, .rosa, en: 0.8)], ve: "10, − 4 y + 3."),
                Frase("10 menos 4 son 6, y 6 más 3 son *9*.", [.texto("= 9", 171, 350, 84, .amarillo)], ve: "= 9."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Toca los signos en orden", tipo: .reducir(Reduccion("10 − 4 + 3")),
                      guia: "Los dos signos empatan. ¿Cuál va primero?", casi: "Casi. Si empatan, de izquierda a derecha.", bien: "6 + 3 = 9."),
            Ejercicio(instruccion: "Resuelve paso a paso: hay dos restas", tipo: .reducir(Reduccion("15 − 5 − 3")),
                      guia: "Primero gastas 5 y luego 3.", casi: "Casi. Empieza por la resta de la izquierda.", bien: "10 − 3 = 7."),
            Ejercicio(instruccion: "Camión: van 9, bajan 4, suben 6. ¿Qué cuenta?", tipo: .elegir(["9 + 4 − 6", "9 − 4 + 6", "9 − 4 − 6"], correcta: 1),
                      guia: "Bajar quita, subir suma.", casi: "Casi. Escríbelo en el orden en que pasó.", bien: "9 − 4 + 6 = 11 pasajeros."),
            Ejercicio(instruccion: "Resuelve paso a paso", tipo: .reducir(Reduccion("20 − 6 + 4 − 3")),
                      guia: "Son tres signos, y todos empatan.", casi: "Casi. Siempre el que está más a la izquierda.", bien: "14, luego 18 y al final 15."),
            Ejercicio(instruccion: "Escribe el resultado", tipo: .escribir([Cuenta("9 − 5 + 1 =", 5), Cuenta("14 − 6 − 2 =", 6), Cuenta("3 + 8 − 5 =", 6)]),
                      guia: "De izquierda a derecha.", casi: "Casi. Haz primero los dos primeros números.", bien: "¡Listo! Ya no te confunden los empates."),
        ],
        apunte: Apunte(
            trazos: [.texto("10 - 4 + 3", 167, 48, 46), .flecha(70, 66, 264, 66, .rosa), .texto("= 6 + 3 = 9", 167, 122, 38, .amarillo)],
            descripcion: "10 − 4 + 3 = 6 + 3 = 9, de izquierda a derecha.",
            ideas: [.init(titulo: "El + y el − empatan.", detalle: "Ninguno va antes por ser suma o resta"), .init(titulo: "Van de izquierda a derecha.", detalle: "12 − 5 − 2 = 7 − 2 = 5")],
            errorComun: "Sumar antes de restar: 10 − 4 + 3 no es 3."),
        sigue: "Sigue: el × y el ÷ también empatan.")

    static let empatePorYEntre = Leccion(
        titulo: "Cuando empatan × y ÷",
        saludo: "El × y el ÷ también son del mismo equipo.",
        promesa: "Vas a resolver cuentas que multiplican y dividen.",
        idea: "El × no le gana al ÷: empatan.",
        pasos: [
            Paso(frases: [
                Frase("Reparten *12 conchas* en 3 charolas…", Trazo.charolas(3, de: 4, x: 38, y: 60).fijos, ve: "Tres charolas con 4 conchas cada una."),
                Frase("…y tú te llevas ~2 de esas charolas~.", [.linea("M30 51H214V147H30z", .rosa, grosor: 5), .texto("¿cuántas?", 122, 200, 38, .rosa, en: 0.6)], ve: "Un marco encierra dos charolas."),
            ]),
            Paso(frases: [
                Frase("Repartir en 3 es *÷ 3*, y llevarte 2 es ~× 2~.", [Trazo.texto("12", 60, 130, 66).comoFijo, .texto("÷ 3", 156, 130, 66, .amarillo, en: 0.4), .texto("× 2", 268, 130, 66, .rosa, en: 0.9)], ve: "12 ÷ 3 × 2."),
                Frase("El ÷ y el × empatan: voy *de izquierda a derecha*.", [.flecha(40, 170, 302, 170)], ve: "Una flecha de izquierda a derecha."),
                Frase("12 entre 3 son 4, y ~4 por 2~ son 8.", [.texto("4 × 2", 171, 258, 60, .rosa), .texto("= 8", 171, 356, 80, en: 0.7)], ve: "4 × 2 = 8."),
            ]),
            Paso(frases: [
                Frase("Con dos repartos es igual: *20 entre 2* son 10…", [Trazo.texto("20 ÷ 2 ÷ 5", 171, 100, 62).comoFijo, .subraya(46, 202, y: 118, en: 0.6), .texto("10", 116, 200, 62, .amarillo, en: 1)], ve: "En 20 ÷ 2 ÷ 5, la parte 20 ÷ 2 está subrayada. Abajo dice 10."),
                Frase("…y ~10 entre 5~ son 2.", [.texto("÷ 5", 236, 200, 62, .rosa), .texto("= 2", 171, 320, 84, en: 0.6)], ve: "10 ÷ 5 = 2."),
            ]),
            Paso(frases: [
                Frase("¿Qué va primero en *18 ÷ 3 × 2*? Toca el lugar del signo.", enFila([("18", 54), ("÷", 118), ("3", 172), ("×", 230), ("2", 288)]), ve: "18 ÷ 3 × 2, con un lugar para tocar debajo de cada signo."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(118, 262), (230, 262)], correcto: 0, marca: "1.º",
                              bien: "¡Eso! 18 entre 3 son 6, y 6 por 2 son 12.", casi: "Casi. × y ÷ empatan: va el que está más a la izquierda.")),
            Paso(voz: .estela, frases: [
                Frase("¿El × no va antes? Siempre lo dicen primero: «por y entre».", [.texto("3 × 2 = 6", 171, 150, 60, .rosa), .texto("12 ÷ 6 = 2", 171, 260, 60, .rosa, en: 0.7)], ve: "3 × 2 = 6 y 12 ÷ 6 = 2."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Te llevaste 2 charolas de 4. ¿~Solo 2 conchas~? No puede ser.", juntar(Trazo.charolas(2, de: 4, x: 86, y: 30), [.texto("= 2", 171, 176, 56, .rosa, en: 0.9), .tacha(122, 220, y: 158, .gis, en: 1.4)]), ve: "Dos charolas de 4. = 2, tachado."),
                Frase("Se dicen en ese orden, pero *son del mismo equipo*.", [.linea("M86 208H256V290H86z", .amarillo, grosor: 5), .texto("× ÷", 171, 269, 62, .amarillo, en: 0.6)], ve: "× y ÷ dentro del mismo marco."),
                Frase("Va primero el ÷: 12 entre 3 son 4, y ~4 por 2 son 8~.", [.texto("4 × 2 = 8", 171, 366, 62, .rosa)], ve: "4 × 2 = 8."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Toca los signos en orden", tipo: .reducir(Reduccion("12 ÷ 3 × 2")),
                      guia: "Empatan. ¿Cuál está más a la izquierda?", casi: "Casi. Aquí primero se reparte.", bien: "4 × 2 = 8."),
            Ejercicio(instruccion: "Resuelve paso a paso: hay dos divisiones", tipo: .reducir(Reduccion("20 ÷ 2 ÷ 5")),
                      guia: "De izquierda a derecha.", casi: "Casi. Empieza por 20 ÷ 2.", bien: "10 ÷ 5 = 2."),
            Ejercicio(instruccion: "¿Cuánto es 16 ÷ 4 × 2?", tipo: .elegir(["2", "8", "32"], correcta: 1),
                      guia: "Primero 16 ÷ 4.", casi: "Casi. El × no va antes: empatan.", bien: "4 × 2 = 8."),
            Ejercicio(instruccion: "Resuelve paso a paso", tipo: .reducir(Reduccion("3 × 8 ÷ 6")),
                      guia: "Aquí el × está a la izquierda.", casi: "Casi. Va el de la izquierda.", bien: "24 ÷ 6 = 4."),
            Ejercicio(instruccion: "Escribe el resultado", tipo: .escribir([Cuenta("10 ÷ 5 × 3 =", 6), Cuenta("24 ÷ 4 ÷ 2 =", 3), Cuenta("6 × 4 ÷ 3 =", 8)]),
                      guia: "De izquierda a derecha.", casi: "Casi. Haz primero los dos primeros números.", bien: "¡Listo! Ya resuelves cualquier empate."),
        ],
        apunte: Apunte(
            trazos: [.texto("12 ÷ 3 × 2", 167, 48, 46), .flecha(70, 66, 264, 66, .rosa), .texto("= 4 × 2 = 8", 167, 122, 38, .amarillo)],
            descripcion: "12 ÷ 3 × 2 = 4 × 2 = 8, de izquierda a derecha.",
            ideas: [.init(titulo: "El × y el ÷ empatan.", detalle: "Son del mismo equipo"), .init(titulo: "Van de izquierda a derecha.", detalle: "20 ÷ 2 ÷ 5 = 10 ÷ 5 = 2")],
            errorComun: "Creer que el × siempre va antes que el ÷."),
        sigue: "Sigue: juntar todas las reglas.")

    static let importaElOrden = Leccion(
        titulo: "¿Importa el orden?",
        saludo: "¿Da lo mismo 3 × 4 que 4 × 3? Hoy lo comprobamos.",
        promesa: "Vas a saber cuándo puedes cambiar el orden de los números.",
        idea: "Al sumar y multiplicar, el orden no importa.",
        pasos: [
            Paso(frases: [
                Frase("*3 renglones de 4* conchas: son 12.", juntar(rejilla(3, 4, x: 40, y: 70, paso: 36), [.texto("3 × 4", 94, 220, 46, .amarillo, en: 0.8)]).fijos, ve: "Conchas en 3 renglones de 4. 3 × 4."),
                Frase("Giro la hoja: ~4 renglones de 3~. ¡Son las mismas!", juntar(rejilla(4, 3, x: 218, y: 52, paso: 36, .rosa), [.texto("4 × 3", 254, 220, 46, .rosa, en: 0.8)]).fijos, ve: "Conchas en 4 renglones de 3. 4 × 3."),
            ]),
            Paso(frases: [
                Frase("Al multiplicar, *cambiar el orden no cambia nada*.", [.texto("3 × 4 = 4 × 3", 171, 110, 52, .amarillo)], ve: "3 × 4 = 4 × 3."),
                Frase("Al sumar, ~tampoco~.", [.texto("2 + 5 = 5 + 2", 171, 200, 52, .rosa)], ve: "2 + 5 = 5 + 2."),
                Frase("Esto se llama *propiedad conmutativa*.", [.texto("conmutativa", 171, 320, 54, .amarillo)], ve: "Conmutativa."),
            ]),
            Paso(frases: [
                Frase("En la resta ~sí importa~: 5 − 2 es 3, y 2 − 5 es −3.", [.texto("5 - 2 = 3", 171, 110, 54, .rosa), .texto("2 - 5 = -3", 171, 180, 54, .rosa, en: 0.6)], ve: "5 − 2 = 3 y 2 − 5 = −3."),
                Frase("Y al dividir *también*: 6 entre 2 no es 2 entre 6.", [.texto("6 ÷ 2 = 3", 171, 290, 54, .amarillo), .texto("2 ÷ 6 = 0.333…", 171, 360, 46, .amarillo, en: 0.6)], ve: "6 ÷ 2 = 3 y 2 ÷ 6 = 0.333…"),
            ]),
            Paso(frases: [
                Frase("Si son puras sumas, también puedes *elegir cuáles juntar*.", [Trazo.texto("17 + 8 + 2", 171, 110, 62).comoFijo, .subraya(168, 296, y: 128, en: 0.6), .texto("10", 232, 206, 62, .amarillo, en: 1)], ve: "En 17 + 8 + 2, la parte 8 + 2 está subrayada. Abajo dice 10."),
                Frase("17 más 10 son ~27~. ¡Más fácil!", [.texto("17 +", 116, 206, 62, .rosa), .texto("= 27", 171, 310, 76, .rosa, en: 0.5)], ve: "17 + 10 = 27."),
                Frase("Se llama *propiedad asociativa*.", [.texto("asociativa", 171, 388, 46, .amarillo)], ve: "Asociativa."),
            ]),
            Paso(frases: [
                Frase("¿Cuál vale lo mismo que *7 × 5*? Tócala.", juntar([.texto("7 × 5", 171, 78, 58, .amarillo)], respuestas(["7 + 5", "5 × 7", "75"])), ve: "7 × 5. Abajo, 7 + 5, 5 × 7 y 75."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(246, 162), (246, 246), (246, 330)], correcto: 1, marca: "sí",
                              bien: "¡Eso! 7 filas de 5 o 5 filas de 7: son 35.", casi: "Casi. Busca la que solo cambió el orden.")),
            Paso(voz: .estela, frases: [
                Frase("En 25 × 7 × 4, ¿puedo hacer primero 25 × 4?", [.texto("25 × 7 × 4", 171, 180, 62), .texto("¿25 × 4?", 171, 290, 56, .rosa, en: 0.6)], ve: "25 × 7 × 4. ¿25 × 4?"),
            ], cara: .sorpresa, pose: .baja, boton: "Vamos a ver", estelaSonrie: true),
            Paso(frases: [
                Frase("¡Sí! 25 por 4 son *100*, y por 7 son 700.", [.texto("25 × 4 = 100", 171, 110, 54, .amarillo), .texto("100 × 7 = 700", 171, 180, 50, .amarillo, en: 0.7)], ve: "25 × 4 = 100 y 100 × 7 = 700."),
                Frase("Pero solo con ~puros ×~ o ~puros +~.", [.texto("× × ×", 92, 310, 54, .rosa), .texto("+ + +", 250, 310, 54, .rosa, en: 0.5)], ve: "Puros por, o puros más."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Completa: mismo resultado, otro orden", tipo: .escribir([Cuenta("6 × 4 = 4 ×", 6), Cuenta("9 + 5 = 5 +", 9), Cuenta("7 × 8 = 8 ×", 7)]),
                      guia: "Son los mismos números, volteados.", casi: "Casi. ¿Qué número falta del otro lado?", bien: "Solo cambió el orden."),
            Ejercicio(instruccion: "¿Cuál da lo mismo si la volteas?", tipo: .elegir(["9 − 4", "8 ÷ 2", "9 × 4"], correcta: 2),
                      guia: "Pruébalas al revés.", casi: "Casi. En la resta y la división sí importa.", bien: "9 × 4 y 4 × 9 son 36."),
            Ejercicio(instruccion: "En 5 × 9 × 2, ¿qué conviene hacer primero?", tipo: .elegir(["5 × 2", "5 × 9", "9 × 2"], correcta: 0),
                      guia: "Busca los que dan 10.", casi: "Casi. También sale, pero hay una más fácil.", bien: "5 × 2 = 10, y 10 × 9 = 90."),
            Ejercicio(instruccion: "Junta primero los que hacen 10 o 100", tipo: .escribir([Cuenta("17 + 8 + 2 =", 27), Cuenta("36 + 9 + 4 =", 49), Cuenta("4 × 7 × 25 =", 700)]),
                      guia: "¿Cuáles dos números se juntan fácil?", casi: "Casi. Revisa cuáles juntaste primero.", bien: "27, 49 y 700. ¡De memoria!"),
            Ejercicio(instruccion: "¿8 ÷ 2 es lo mismo que 2 ÷ 8?", tipo: .elegir(["Sí, son iguales", "No, el orden importa", "Solo si son pares"], correcta: 1),
                      guia: "8 conchas para 2, o 2 conchas para 8.", casi: "Casi. Haz las dos cuentas.", bien: "¡Listo! 8 ÷ 2 = 4 y 2 ÷ 8 = 0.25."),
        ],
        apunte: Apunte(
            trazos: [.texto("3 × 4 = 4 × 3", 167, 48, 42, .amarillo), .texto("5 - 2", 84, 116, 38, .rosa), .texto("no es", 167, 112, 26), .texto("2 - 5", 250, 116, 38, .rosa)],
            descripcion: "3 × 4 = 4 × 3. En cambio, 5 − 2 no es 2 − 5.",
            ideas: [.init(titulo: "Al sumar o multiplicar, da igual el orden.", detalle: "Se llama conmutativa"), .init(titulo: "También puedes elegir cuáles juntar.", detalle: "Asociativa: 17 + (8 + 2) = 27")],
            errorComun: "Voltear una resta o una división."),
        sigue: "Sigue: multiplicar números grandes de memoria.")

    static let porPartes = Leccion(
        titulo: "Multiplicar por partes",
        saludo: "Hoy vas a multiplicar números grandes sin escribir.",
        promesa: "Vas a cambiar una multiplicación difícil por dos fáciles.",
        idea: "Parte, multiplica cada parte y junta.",
        pasos: [
            Paso(frases: [
                Frase("Hay 6 charolas con *14 conchas* cada una.", rejilla(6, 14, x: 31, y: 60, paso: 21.5).fijos, ve: "Seis renglones de 14 conchas."),
                Frase("¿Cuántas son? La cuenta es ~6 × 14~.", [.texto("6 × 14 = ¿?", 171, 268, 60, .rosa)], ve: "6 × 14 = ¿?"),
                Frase("Casi nadie se sabe la tabla del 14. ¡Y no hace falta!", [.texto("¿la tabla del 14?", 171, 356, 34)], ve: "¿La tabla del 14?"),
            ]),
            Paso(frases: [
                Frase("El truco es partir el 14 en *10* y ~4~.", juntar(dosMontones(y: 60), [.texto("10", 121, 226, 46, .amarillo, en: 1), .texto("4", 286, 226, 46, .rosa, en: 1)]).fijos, ve: "Las mismas conchas en dos montones: 10 y 4 en cada renglón."),
                Frase("¿Por qué en 10? Porque por 10 es fácil: *agregas un 0*.", [.texto("6 × 10 = 60", 171, 326, 56, .amarillo)], ve: "6 × 10 = 60."),
            ]),
            Paso(frases: [
                Frase("Cuento las amarillas: *6 por 10, 60*.", juntar(dosMontones(y: 50), [.texto("6 × 10", 121, 214, 38, .amarillo, en: 0.8), .texto("60", 121, 266, 54, .amarillo, en: 1.1)]).fijos, ve: "Debajo de las amarillas, 6 × 10 = 60."),
                Frase("Cuento las rosas: ~6 por 4, 24~.", [Trazo.texto("6 × 4", 286, 214, 38, .rosa), .texto("24", 286, 266, 54, .rosa, en: 0.4)].fijos, ve: "Debajo de las rosas, 6 × 4 = 24."),
                Frase("Las junto: 60 más 24 son *84 conchas*.", [.texto("60 + 24 = 84", 171, 360, 54, .amarillo)], ve: "60 + 24 = 84."),
            ]),
            Paso(frases: [
                Frase("¿Por qué sale bien? Son *las mismas conchas*.", juntar(rejilla(2, 14, x: 31, y: 60, paso: 21.5), [.texto("14", 171, 140, 46, .amarillo, en: 0.5)]).fijos, ve: "Dos renglones de 14 conchas."),
                Frase("Solo las conté en dos montones. ~Ninguna se quedó fuera~.", juntar(dosMontones(filas: 2, y: 220), [.texto("10 y 4", 171, 300, 46, .rosa, en: 0.6)]), ve: "Los mismos renglones, partidos en 10 y 4."),
            ]),
            Paso(frases: [
                Frase("¿Y para qué sirve? Compras *5 boletos de 23 pesos*.", [Trazo.texto("5 × 23", 171, 100, 64)].fijos, ve: "5 × 23."),
                Frase("Parto el 23 en *20* y ~3~.", [Trazo.texto("20", 110, 210, 60, .amarillo), .texto("y", 171, 210, 46, en: 0.2), .texto("3", 228, 210, 60, .rosa, en: 0.4)], ve: "20 y 3."),
            ]),
            Paso(frases: [
                Frase("5 por 2 son 10, y agrego un 0: *5 por 20, 100*.", [Trazo.texto("5 × 23", 171, 74, 52), .texto("5 × 20 = 100", 171, 160, 50, .amarillo, en: 0.4)].fijos, ve: "5 × 20 = 100."),
                Frase("~5 por 3 son 15~.", [Trazo.texto("5 × 3 = 15", 171, 232, 50, .rosa)].fijos, ve: "5 × 3 = 15."),
                Frase("100 más 15: *115 pesos*. ¡Sin escribir nada!", [.texto("100 + 15 = 115", 171, 346, 46, .amarillo)], ve: "100 + 15 = 115."),
            ], cara: .risa, pose: .arriba),
            Paso(frases: [
                Frase("Vas a hacer 7 × 12. ¿Cómo partes *el 12*? Tócalo.", juntar([.texto("7 × 12", 171, 80, 56, .amarillo)], respuestas(["10 + 2", "1 + 2", "10 + 20"], tam: 48)), ve: "7 × 12. Abajo, 10 + 2, 1 + 2 y 10 + 20."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(270, 162), (270, 246), (270, 330)], correcto: 0, marca: "sí",
                              bien: "¡Eso! 7 por 10 son 70, y 7 por 2 son 14: 84.", casi: "Casi. Las dos partes juntas tienen que dar 12.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si parto el 14 en 7 y 7? ¿También sale?", [.texto("14 = 7 + 7", 171, 170, 60), .texto("¿?", 171, 290, 84, .rosa, en: 0.6)], ve: "14 = 7 + 7 y un signo de interrogación."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("¡Sale! 6 por 7 son 42, *y otra vez 42*.", [Trazo.texto("6 × 7 = 42", 171, 90, 52), .texto("6 × 7 = 42", 171, 160, 52, .amarillo, en: 0.5)].fijos, ve: "6 × 7 = 42, dos veces."),
                Frase("42 y 42 son ~84~. Es lo mismo que antes.", [.texto("42 + 42 = 84", 171, 256, 54, .rosa)], ve: "42 + 42 = 84."),
                Frase("Pártelo como quieras. *Con 10 casi siempre es más fácil*.", [.texto("60 + 24 = 84", 171, 356, 54, .amarillo)], ve: "60 + 24 = 84."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Parte cada número: ¿cuánto falta?", tipo: .escribir([Cuenta("13 = 10 +", 3), Cuenta("17 = 10 +", 7), Cuenta("26 = 20 +", 6)]),
                      guia: "Ya está lo grande. ¿Cuánto falta para llegar?", casi: "Casi. Las dos partes juntas tienen que dar el número.", bien: "10 y 3, 10 y 7, 20 y 6."),
            Ejercicio(instruccion: "Haz 4 × 13 por partes", tipo: .escribir([Cuenta("4 × 10 =", 40), Cuenta("4 × 3 =", 12), Cuenta("40 + 12 =", 52)]),
                      guia: "13 es 10 y 3. Multiplica cada parte y junta.", casi: "Casi. Ve una parte a la vez.", bien: "4 × 13 = 52, en tres cuentas fáciles."),
            Ejercicio(instruccion: "¿Cuál es igual a 5 × 16?", tipo: .elegir(["50 + 6", "50 + 30", "10 + 6"], correcta: 1),
                      guia: "16 es 10 y 6. El 5 va con las dos partes.", casi: "Casi. 5 × 10 son 50, y también falta 5 × 6.", bien: "5 × 10 son 50 y 5 × 6 son 30: 80."),
            Ejercicio(instruccion: "¿Cuánto falta sumar?", tipo: .escribir([Cuenta("7 × 15 = 70 +", 35), Cuenta("5 × 13 = 50 +", 15), Cuenta("3 × 21 = 60 +", 3)]),
                      guia: "Ya está la parte grande. Multiplica la chica.", casi: "Casi. La parte chica también se multiplica.", bien: "105, 65 y 63."),
            Ejercicio(instruccion: "Multiplica de memoria", tipo: .escribir([Cuenta("7 × 12 =", 84), Cuenta("4 × 15 =", 60), Cuenta("8 × 11 =", 88)]),
                      guia: "Parte, multiplica cada parte y junta.", casi: "Casi. Primero por 10, luego por lo que falta, y suma.", bien: "¡Listo! Números grandes, y sin escribir."),
        ],
        apunte: Apunte(
            trazos: juntar(dosMontones(x: 20, y: 20, paso: 14), [.texto("10", 81, 124, 30, .amarillo), .texto("4", 198, 124, 30, .rosa), .texto("6 × 14", 276, 46, 36), .texto("60 + 24", 276, 84, 30, .amarillo), .texto("= 84", 276, 122, 36, .rosa)]),
            descripcion: "6 renglones de 14 conchas partidos en 10 y 4: 60 más 24 son 84.",
            ideas: [.init(titulo: "Parte el número en 10 y lo que falta.", detalle: "Para 6 × 14: 14 = 10 + 4"), .init(titulo: "Multiplica cada parte y junta.", detalle: "60 + 24 = 84")],
            errorComun: "Sumar el 4 sin multiplicarlo: 6 × 14 no es 64."),
        sigue: "Sigue: cómo se escribe eso con un paréntesis.")

    static let repartirElPor = Leccion(
        titulo: "Repartir el ×",
        saludo: "Lo que hiciste por partes también se escribe.",
        promesa: "Vas a saber cuándo conviene repartir y cuándo no.",
        idea: "El de afuera multiplica a todos los de adentro.",
        pasos: [
            Paso(frases: [
                Frase("Partiste el 14 en 10 y 4. Se escribe *con un paréntesis*.", [Trazo.texto("6 × 14", 171, 80, 56), .texto("6 × (10 + 4)", 171, 170, 56, .amarillo, en: 0.6)].fijos, ve: "6 × 14 es 6 × (10 + 4)."),
                Frase("Adentro está ~una charola~: 10 conchas y 4 más.", [.linea("M136 196H290", .rosa, grosor: 5), .texto("una charola", 210, 244, 38, .rosa, en: 0.4)], ve: "Una raya debajo del paréntesis dice: una charola."),
                Frase("Y afuera, *cuántas charolas son*: 6.", [.texto("6 charolas", 171, 350, 50, .amarillo)], ve: "6 charolas."),
            ]),
            Paso(frases: [
                Frase("El 6 *le toca al 10*…", juntar([.texto("6 × (10 + 4)", 171, 140, 56)], flecha("M70 92Q120 46 176 86", punta: (176, 86), .amarillo, en: 0.4), [.texto("6 × 10", 96, 236, 46, .amarillo, en: 0.9)]).fijos, ve: "Una flecha va del 6 al 10. Abajo, 6 × 10."),
                Frase("…y ~también le toca al 4~.", juntar(flecha("M70 92Q160 -4 256 86", punta: (256, 86), .rosa), [.texto("+ 6 × 4", 244, 236, 46, .rosa, en: 0.5)]).fijos, ve: "Otra flecha va del 6 al 4. Abajo, + 6 × 4."),
                Frase("Eso es repartir. Se llama *propiedad distributiva*.", [.texto("distributiva", 171, 346, 54, .amarillo)], ve: "Distributiva."),
            ]),
            Paso(frases: [
                Frase("¿Por qué a los dos? Son 6 renglones, con *10* y ~4~ cada uno.", dosMontones(y: 50).fijos, ve: "Seis renglones, cada uno con 10 amarillas y 4 rosas."),
                Frase("Si el 6 solo va con el 10, cuentas ~un solo renglón de rosas~.", [.linea("M242 38H330V62H242Z", .gis, grosor: 4), .texto("6 × 10 + 4 = 64", 171, 252, 44, .rosa, en: 0.5)], ve: "Un cuadro encierra solo 4 conchas rosas. 6 × 10 + 4 = 64."),
                Frase("Eran 84: te faltan 20. *Por eso va con los dos*.", [.texto("84 − 64 = 20", 171, 346, 50, .amarillo)], ve: "84 − 64 = 20."),
            ]),
            Paso(frases: [
                Frase("¿Siempre conviene repartir? *No*. Mira 3 × (2 + 4).", [Trazo.texto("3 × (2 + 4)", 171, 90, 58)].fijos, ve: "3 × (2 + 4)."),
                Frase("2 más 4 es fácil. *Lo sumo primero*: 3 por 6, 18.", [.texto("3 × 6 = 18", 171, 190, 56, .amarillo)], ve: "3 × 6 = 18."),
                Frase("Si reparto, también da 18, ~pero doy más vueltas~.", [.texto("3 × 2 + 3 × 4", 171, 286, 44, .rosa), .texto("6 + 12 = 18", 171, 350, 44, .rosa, en: 0.5)], ve: "3 × 2 + 3 × 4 = 6 + 12 = 18."),
            ]),
            Paso(frases: [
                Frase("¿Adentro es fácil de sumar? *Suma primero*.", [Trazo.texto("3 × (2 + 4)", 171, 80, 48), .texto("suma primero", 171, 136, 40, .amarillo, en: 0.5)].fijos, ve: "3 × (2 + 4): suma primero."),
                Frase("¿Te queda un número difícil, como 14? ~Reparte~.", [.linea("M40 180H302", .tenue, grosor: 4), .texto("6 × (10 + 4)", 171, 250, 48, en: 0.2), .texto("reparte", 171, 306, 40, .rosa, en: 0.7)], ve: "6 × (10 + 4): reparte."),
            ]),
            Paso(frases: [
                Frase("¿Y si adentro hay un *número escondido*?", juntar([.texto("3 × (", 84, 100, 56)], caja(x: 146, y: 62, lado: 40, en: 0.3), [.texto("+ 2)", 250, 100, 56, en: 0.5)]).fijos, ve: "3 × (caja con un signo de interrogación + 2)."),
                Frase("No lo puedes sumar. ~No hay de otra: repartes~.", juntar([.texto("3 ×", 60, 220, 46, .amarillo)], caja(x: 104, y: 187, lado: 36, en: 0.3), [.texto("+ 3 × 2", 236, 220, 46, .amarillo, en: 0.6)]).fijos, ve: "3 × caja + 3 × 2."),
                Frase("Para eso la vas a usar mucho en *álgebra*.", [.texto("álgebra", 171, 340, 60, .rosa)], ve: "Álgebra."),
            ]),
            Paso(frases: [
                Frase("¿Cuál vale lo mismo que *5 × (2 + 3)*? Tócala.", juntar([.texto("5 × (2 + 3)", 171, 74, 52, .amarillo)], respuestas(["5 × 2 + 5 × 3", "5 × 2 + 3", "5 + 2 × 3"], tam: 36, x: 140)), ve: "5 × (2 + 3). Abajo, 5 × 2 + 5 × 3, 5 × 2 + 3 y 5 + 2 × 3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(296, 162), (296, 246), (296, 330)], correcto: 0, marca: "sí",
                              bien: "¡Eso! El 5 le toca al 2 y también al 3: son 25.", casi: "Casi. El 5 les toca a los dos de adentro.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si adentro hay una resta? ¿También se reparte?", [.texto("5 × (20 − 1)", 171, 160, 56), .texto("¿?", 171, 290, 84, .rosa, en: 0.6)], ve: "5 × (20 − 1) y un signo de interrogación."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("¡También! Sirve para 5 × 19: *19 es 20 menos 1*.", [Trazo.texto("5 × 19", 171, 80, 56), .texto("5 × (20 − 1)", 171, 160, 52, .amarillo, en: 0.6)].fijos, ve: "5 × 19 = 5 × (20 − 1)."),
                Frase("5 por 20 son *100*. Le quito ~5 por 1, que es 5~.", [.texto("100 − 5", 171, 250, 58, .rosa)], ve: "100 − 5."),
                Frase("Quedan *95*. ¡Y sin escribir nada!", [.texto("95", 171, 360, 84, .amarillo)], ve: "95."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuál vale lo mismo que 4 × (10 + 2)?", tipo: .elegir(["4 × 10 + 2", "4 + 10 × 2", "4 × 10 + 4 × 2"], correcta: 2),
                      guia: "¿A quiénes les toca el 4?", casi: "Casi. El 4 multiplica al 10 y también al 2.", bien: "40 + 8 = 48."),
            Ejercicio(instruccion: "Ahora resuélvelo", tipo: .reducir(Reduccion("4 × 10 + 4 × 2")),
                      guia: "Son dos paquetes.", casi: "Casi. Termina los dos paquetes antes de sumar.", bien: "40 + 8 = 48, igual que 4 × 12."),
            Ejercicio(instruccion: "¿Qué conviene en 7 × (3 + 2)?", tipo: .elegir(["Sumar: 7 × 5", "Repartir: 21 + 2", "Da lo mismo: 7 + 5"], correcta: 0),
                      guia: "¿Es fácil sumar lo de adentro?", casi: "Casi. 3 + 2 son 5, y 7 × 5 ya te la sabes.", bien: "7 × 5 = 35. Aquí no hacía falta repartir."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Hice 4 × (5 + 2) y me salió 22.", dibujo: nil, error: "No multiplicó el 2", otras: ["Se le olvidó sumar", "Multiplicó mal 4 × 5"],
                arregla: "Ahora arréglalo: 4 × (5 + 2)", .escribir([Cuenta("4 × (5 + 2) =", 28)]), guia: "¡Eso fue! Escribe el resultado correcto.")),
                      guia: "Hizo 20 + 2. ¿A quién le faltó el 4?", casi: "Casi. El 4 les toca a los dos de adentro.", bien: "20 + 8 = 28. Estela ya no se equivoca."),
            Ejercicio(instruccion: "Reparte y calcula", tipo: .escribir([Cuenta("8 × (10 + 3) =", 104), Cuenta("3 × (20 + 5) =", 75), Cuenta("5 × (20 − 1) =", 95)]),
                      guia: "Multiplica a cada uno. El último lleva resta.", casi: "Casi. El de afuera va con los dos de adentro.", bien: "¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: [.texto("6 × (10 + 4)", 167, 80, 40), .linea("M96 46Q126 22 166 44M153 34l13 10-1-17", .amarillo), .linea("M96 46Q152 -8 224 42M209 34l15 8-3-17", .rosa), .texto("= 60 + 24 = 84", 167, 126, 34, .amarillo)],
            descripcion: "6 × (10 + 4) = 60 + 24 = 84. El 6 multiplica a los dos.",
            ideas: [.init(titulo: "El de afuera multiplica a todos.", detalle: "Se llama distributiva"), .init(titulo: "¿Fácil de sumar? Suma. ¿Difícil? Reparte.", detalle: "3 × (2 + 4) = 3 × 6, y 6 × 14 = 60 + 24")],
            errorComun: "Multiplicar solo al primero: 4 × (5 + 2) no es 22."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    // MARK: Dibujos

    /// Los renglones de 14 conchas partidos en 10 y 4.
    private static func dosMontones(filas: Int = 6, x: Double = 25, y: Double, paso: Double = 21.5) -> [Trazo] {
        juntar(rejilla(filas, 10, x: x, y: y, paso: paso), rejilla(filas, 4, x: x + paso * 10.6, y: y, paso: paso, .rosa, en: 0.3))
    }

    /// Una flecha curva. `punta` es donde termina.
    private static func flecha(_ curva: String, punta: (x: Double, y: Double), _ tinta: Trazo.Tinta, en inicio: Double = 0) -> [Trazo] {
        [.linea(curva, tinta, grosor: 5, en: inicio, dura: 0.4), .linea("M\(punta.x - 16) \(punta.y - 5)L\(punta.x) \(punta.y)L\(punta.x + 1) \(punta.y - 18)", tinta, grosor: 5, en: inicio + 0.4, dura: 0.1)]
    }

    /// Un número escondido.
    private static func caja(x: Double, y: Double, lado: Double, en inicio: Double) -> [Trazo] {
        [.linea("M\(x) \(y)h\(lado)v\(lado)h-\(lado)Z", .rosa, grosor: 4, en: inicio, dura: 0.3), .texto("?", x + lado / 2, y + lado * 0.8, lado * 0.92, .rosa, en: inicio + 0.2)]
    }

    /// Conchas acomodadas en renglones iguales.
    private static func rejilla(_ filas: Int, _ columnas: Int, x: Double, y: Double, paso: Double, _ tinta: Trazo.Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        var r: [Trazo] = []
        for f in 0..<filas {
            let conchas = (0..<columnas).map { Trazo.circulo(x + Double($0) * paso, y + Double(f) * paso, paso * 0.34) + "Z" }
            r.append(Trazo(forma: .relleno(conchas.joined()), tinta: tinta, inicio: inicio + Double(f) * 0.2, duracion: 0.3))
        }
        return r
    }

    /// Una cuenta con cada pieza en su lugar, para poder tocar debajo de los signos.
    private static func enFila(_ piezas: [(String, Double)], tam: Double = 68) -> [Trazo] { piezas.map { Trazo.texto($0.0, $0.1, 200, tam) } }

    private static func respuestas(_ textos: [String], tam: Double = 52, x: Double = 120) -> [Trazo] {
        var r: [Trazo] = []
        for (i, t) in textos.enumerated() { r.append(.texto(t, x, 178 + Double(i) * 84, tam, en: 0.5 + Double(i) * 0.2)) }
        return r
    }
}
