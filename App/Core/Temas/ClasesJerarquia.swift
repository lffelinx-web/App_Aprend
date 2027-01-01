import Foundation

// Operaciones y jerarquía: charolas, la regla, los paréntesis y las cuentas largas. Las demás están en ClasesJerarquiaNuevas.swift.
extension Leccion {
    static let charolasYSueltas = Leccion(
        titulo: "Charolas y sueltas",
        saludo: "¡Hola! Hoy vamos a la panadería a contar conchas.",
        promesa: "Vas a ver por qué una multiplicación es un paquete que se cuenta junto.",
        idea: "La multiplicación es un paquete.",
        pasos: [
            Paso(frases: [
                Frase("Hay *3 charolas* con 4 conchas cada una.", Trazo.charolas(3, de: 4, x: 38, y: 70).fijos, ve: "Tres charolas con 4 conchas cada una."),
                Frase("Y ~2 conchas~ sueltas. ¿Cuántas son en total?", Trazo.bolitas(2, x: 150, y: 250, r: 15, paso: 44, .rosa), ve: "Dos conchas sueltas."),
            ]),
            Paso(frases: [
                Frase("Una *charola* es un paquete: 3 veces 4 se escribe así.", [.texto("3 × 4", 230, 200, 74, .amarillo)], ve: "3 × 4."),
                Frase("Las ~sueltas~ solo se suman.", [.texto("2 +", 84, 200, 74, .rosa)], ve: "2 + 3 × 4."),
            ]),
            Paso(frases: [
                Frase("Primero el paquete: 3 charolas de 4 son *12*.",
                      [Trazo.texto("2 + 3 × 4", 171, 120, 70).comoFijo, .subraya(150, 296, y: 140, en: 0.7), .texto("12", 224, 218, 70, .amarillo, en: 1.2)], ve: "En 2 + 3 × 4, la parte 3 × 4 está subrayada. Abajo dice 12."),
                Frase("Y luego las ~2 sueltas~. ¡Son 14!", [.texto("2 +", 104, 218, 70, .rosa), .texto("= 14", 171, 334, 80, en: 0.7)], ve: "2 + 12 = 14."),
            ]),
            Paso(frases: [
                Frase("¿Cuál dibujo es *1 + 2 × 3*? Tócalo.", juntar(
                    Trazo.bolitas(1, x: 48, y: 68, r: 14, .rosa), Trazo.charolas(2, de: 3, x: 100, y: 36, lado: 64, paso: 74, en: 0.1),
                    Trazo.charolas(3, de: 3, x: 26, y: 168, lado: 64, paso: 74, en: 0.6),
                    Trazo.bolitas(2, x: 42, y: 332, r: 14, .rosa, en: 1.1), Trazo.charolas(1, de: 3, x: 137, y: 300, lado: 64, en: 1.2)),
                      ve: "Tres dibujos: 1 suelta y 2 charolas de 3; 3 charolas de 3; 2 sueltas y 1 charola de 3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(298, 68), (298, 200), (298, 332)], correcto: 0, marca: "7",
                              bien: "¡Eso! 1 suelta y 2 charolas de 3: son 7.", casi: "Casi. Busca 1 suelta y 2 charolas con 3 cada una.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si voy en orden? 2 más 3 son 5, y 5 por 4 son 20.", [.texto("2 + 3 × 4", 171, 150, 64), .flecha(60, 200, 282, 200, .rosa, en: 0.7), .texto("5 × 4 = 20", 171, 290, 58, .rosa, en: 1.2)], ve: "2 + 3 × 4 con una flecha de izquierda a derecha. 5 × 4 = 20."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Mira: eso serían ~5 charolas~, y solo hay 3.", Trazo.charolas(5, de: 4, x: 16, y: 70, lado: 54, paso: 64, .rosa), ve: "Cinco charolas de 4 conchas."),
                Frase("Las sueltas no vienen en charola. Por eso *primero el ×*.", [.texto("2 + 3 × 4", 171, 236, 60), .subraya(154, 276, y: 254, en: 0.4), .texto("= 2 + 12 = 14", 171, 336, 48, .amarillo, en: 0.9)], ve: "2 + 3 × 4 = 2 + 12 = 14."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Toca el signo que va primero", tipo: .reducir(Reduccion("2 + 3 × 4", dibujo: true)),
                      guia: "Hay 2 conchas sueltas y 3 charolas de 4.", casi: "Casi. Primero cuenta lo que hay en las charolas.", bien: "¡14 conchas! Primero ×, después +."),
            Ejercicio(instruccion: "¿Cuántas conchas hay?", tipo: .reducir(Reduccion("5 + 2 × 6", dibujo: true)),
                      guia: "Toca los signos en el orden que va.", casi: "Casi. Las 5 sueltas no van en charola.", bien: "2 charolas de 6 son 12, y 5 más, 17."),
            Ejercicio(instruccion: "4 sueltas y 2 charolas de 5. ¿Qué cuenta es?", tipo: .elegir(["4 + 2 × 5", "4 × 2 + 5", "4 + 2 + 5"], correcta: 0),
                      guia: "Las charolas son un paquete: se multiplican.", casi: "Casi. ¿Qué número dice cuántas charolas hay?", bien: "4 sueltas más 2 charolas de 5."),
            Ejercicio(instruccion: "Resuelve paso a paso, ahora sin dibujo", tipo: .reducir(Reduccion("3 × 5 + 4")),
                      guia: "Imagina las charolas. ¿Qué cuentas primero?", casi: "Casi. El paquete es 3 × 5.", bien: "15 en charolas y 4 sueltas: 19."),
            Ejercicio(instruccion: "Escribe el resultado", tipo: .escribir([Cuenta("1 + 4 × 2 =", 9), Cuenta("3 × 3 + 2 =", 11), Cuenta("6 + 2 × 2 =", 10)]),
                      guia: "Primero el paquete, después las sueltas.", casi: "Casi. Resuelve el × antes que el +.", bien: "¡Listo! Ya cuentas paquetes y sueltas."),
        ],
        apunte: Apunte(
            trazos: [.texto("2 + 3 × 4", 167, 54, 48), .subraya(154, 250, y: 68), .texto("= 2 + 12 = 14", 167, 118, 38, .amarillo)],
            descripcion: "2 + 3 × 4 = 2 + 12 = 14.",
            ideas: [.init(titulo: "La multiplicación es un paquete.", detalle: "3 charolas de 4: 3 × 4"), .init(titulo: "Primero el paquete, luego las sueltas.", detalle: "2 + 3 × 4 = 14")],
            errorComun: "Sumar primero solo porque está escrito primero."),
        sigue: "Sigue: ¿y si hay que repartir?")

    static let queVaPrimero = Leccion(
        titulo: "¿Qué va primero?",
        saludo: "Hoy vas a conocer la regla que usamos todos para no confundirnos.",
        promesa: "Vas a saber qué hacer primero, aunque no haya dibujo.",
        idea: "Primero × y ÷, después + y −.",
        pasos: [
            Paso(frases: [
                Frase("Compras *3 jugos* de 8 pesos cada uno.", juntar(
                    (0..<3).flatMap { i -> [Trazo] in
                        let x = 66 + Double(i) * 78
                        return [.linea("M\(x) 70h48v76h-48zM\(x + 30) 70L\(x + 40) 48", en: Double(i) * 0.3, dura: 0.4), .texto("$8", x + 24, 120, 30, .amarillo, en: 0.3 + Double(i) * 0.3)]
                    }, [.texto("3 × 8", 236, 262, 60, .amarillo, en: 1.4)]), ve: "Tres jugos de 8 pesos. 3 × 8."),
                Frase("Pagas con ~50~. ¿Cuánto te queda?", [.texto("50 -", 92, 262, 60, .rosa), .texto("= ?", 171, 360, 60, en: 0.6)], ve: "50 − 3 × 8 es igual a un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("Primero el paquete de jugos: *3 por 8* son 24.",
                      [Trazo.texto("50 - 3 × 8", 171, 120, 66).comoFijo, .subraya(178, 302, y: 140, en: 0.7), .texto("24", 240, 216, 66, .amarillo, en: 1.2)], ve: "En 50 − 3 × 8, la parte 3 × 8 está subrayada. Abajo dice 24."),
                Frase("Después la ~resta~: te quedan 26 pesos.", [.texto("50 -", 120, 216, 66, .rosa), .texto("= 26", 171, 336, 80, en: 0.7)], ve: "50 − 24 = 26."),
            ]),
            Paso(frases: [
                Frase("La *división* también va antes, como ya viste.",
                      [Trazo.texto("10 + 12 ÷ 3", 171, 120, 62).comoFijo, .subraya(172, 300, y: 140, en: 0.7), .texto("4", 238, 216, 66, .amarillo, en: 1.2)], ve: "En 10 + 12 ÷ 3, la parte 12 ÷ 3 está subrayada. Abajo dice 4."),
                Frase("Y al final la ~suma~.", [.texto("10 +", 136, 216, 62, .rosa), .texto("= 14", 171, 336, 80, en: 0.6)], ve: "10 + 4 = 14."),
            ]),
            Paso(frases: [
                Frase("Esta es la regla: primero *los paquetes*…", [Trazo.texto("1.º", 80, 150, 54, .amarillo), .texto("× ÷", 226, 158, 86, .amarillo, en: 0.5)].fijos, ve: "Primero, × y ÷."),
                Frase("…y hasta después, ~juntar o quitar~.", [.texto("2.º", 80, 290, 54, .rosa), .texto("+ -", 226, 298, 86, .rosa, en: 0.5)], ve: "Segundo, + y −."),
            ]),
            Paso(frases: [
                Frase("¿Cuál va primero en *20 − 2 × 6*? Toca el lugar del signo.",
                      [.texto("20", 56, 200, 68), .texto("-", 122, 200, 68), .texto("2", 176, 200, 68), .texto("×", 232, 200, 68), .texto("6", 290, 200, 68)], ve: "20 − 2 × 6, con un lugar para tocar debajo de cada signo."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(122, 262), (232, 262)], correcto: 1, marca: "1.º",
                              bien: "¡Eso! 2 por 6 son 12, y 20 menos 12 son 8.", casi: "Casi. Busca el signo que hace un paquete: × o ÷.")),
            Paso(voz: .estela, frases: [
                Frase("¿No es más fácil ir siempre de izquierda a derecha?", [.texto("20 - 2 × 6", 171, 170, 66), .flecha(50, 230, 292, 230, .rosa, en: 0.7)], ve: "20 − 2 × 6 con una flecha de izquierda a derecha."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Así te quedarían ~108~. ¡Más de lo que tenías!", [.texto("20 - 2 = 18", 171, 90, 48, .rosa), .texto("18 × 6 = 108", 171, 150, 48, .rosa, en: 0.8)], ve: "20 − 2 = 18 y 18 × 6 = 108."),
                Frase("Con la regla da *8*, y a todos nos sale lo mismo.", [.texto("2 × 6 = 12", 171, 270, 48, .amarillo), .texto("20 - 12 = 8", 171, 336, 54, .amarillo, en: 0.8)], ve: "2 × 6 = 12 y 20 − 12 = 8."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Toca los signos en orden", tipo: .reducir(Reduccion("20 − 2 × 6")),
                      guia: "¿Cuál de los dos signos hace un paquete?", casi: "Casi. Primero × y ÷; después + y −.", bien: "20 − 12 = 8. Primero ×, después −."),
            Ejercicio(instruccion: "Resuelve paso a paso", tipo: .reducir(Reduccion("10 + 12 ÷ 3")),
                      guia: "Aquí hay una división.", casi: "Casi. La división va antes que la suma.", bien: "12 ÷ 3 = 4, y 10 + 4 = 14."),
            Ejercicio(instruccion: "¿Cuánto es 30 − 4 × 5?", tipo: .elegir(["130", "10", "21"], correcta: 1),
                      guia: "Primero el paquete, después la resta.", casi: "Casi. Empieza por 4 × 5.", bien: "4 × 5 = 20, y 30 − 20 = 10."),
            Ejercicio(instruccion: "Pagas 3 lápices de $4 con $20. ¿Qué te sobra?", tipo: .elegir(["20 − 3 × 4", "20 × 3 − 4", "3 × 4 − 20"], correcta: 0),
                      guia: "Los lápices son un paquete, y se resta de lo que tienes.", casi: "Casi. ¿De dónde se quita el dinero?", bien: "20 − 12 = 8 pesos."),
            Ejercicio(instruccion: "Escribe el resultado", tipo: .escribir([Cuenta("15 − 2 × 4 =", 7), Cuenta("8 ÷ 2 + 6 =", 10), Cuenta("3 + 10 ÷ 5 =", 5)]),
                      guia: "Busca primero × o ÷.", casi: "Casi. ¿Hiciste primero el × o el ÷?", bien: "¡Listo! Ya sabes qué va primero."),
        ],
        apunte: Apunte(
            trazos: [.texto("1.º", 60, 56, 36, .amarillo), .texto("× ÷", 150, 60, 54, .amarillo), .texto("2.º", 60, 118, 36, .rosa), .texto("+ -", 150, 122, 54, .rosa), .texto("20 - 2 × 6", 262, 56, 28), .texto("= 20 - 12", 262, 90, 28), .texto("= 8", 262, 124, 30)],
            descripcion: "Primero × y ÷, segundo + y −. 20 − 2 × 6 = 20 − 12 = 8.",
            ideas: [.init(titulo: "Primero × y ÷.", detalle: "10 + 12 ÷ 3 = 10 + 4"), .init(titulo: "Después + y −.", detalle: "10 + 4 = 14")],
            errorComun: "Ir de izquierda a derecha sin ver los signos."),
        sigue: "Sigue: ¿y si hay dos paquetes?")

    static let losParentesisMandan = Leccion(
        titulo: "Los paréntesis mandan",
        saludo: "¿Y si de verdad quieres sumar primero? Hoy vas a ver cómo.",
        promesa: "Vas a usar paréntesis para decidir qué se hace primero.",
        idea: "Lo que está entre paréntesis va primero.",
        pasos: [
            Paso(frases: [
                Frase("Cada bolsa lleva *2 conchas* y ~3 donas~.", juntar(
                    [.linea("M91 70L107 210H235L251 70", dura: 0.6)], Trazo.bolitas(2, x: 150, y: 118, r: 15, paso: 42, en: 0.6), Trazo.bolitas(3, x: 135, y: 170, r: 15, paso: 36, .rosa, en: 1)).fijos, ve: "Una bolsa con 2 conchas y 3 donas."),
                Frase("Y armas *4 bolsas*. ¿Cuántos panes son?", [.texto("× 4", 171, 320, 90, .amarillo)], ve: "Por 4."),
            ]),
            Paso(frases: [
                Frase("En cada bolsa hay *2 más 3*.", [Trazo.texto("2 + 3", 120, 200, 66, .amarillo).comoFijo], ve: "2 + 3."),
                Frase("Para avisar que va junto, uso ~paréntesis~.", [.texto("(", 40, 200, 80, .rosa), .texto(")", 200, 200, 80, .rosa, en: 0.3), .texto("× 4", 276, 200, 66, en: 0.8)], ve: "(2 + 3) × 4."),
            ]),
            Paso(frases: [
                Frase("Primero lo de *adentro*: 5 panes por bolsa.",
                      [Trazo.texto("(2 + 3) × 4", 171, 120, 62).comoFijo, .subraya(56, 172, y: 142, en: 0.7), .texto("5", 114, 218, 66, .amarillo, en: 1.2)], ve: "En (2 + 3) × 4, el paréntesis está subrayado. Abajo dice 5."),
                Frase("Y luego ~por 4~ bolsas: son 20 panes.", [.texto("× 4", 226, 218, 62, .rosa), .texto("= 20", 171, 336, 80, en: 0.7)], ve: "5 × 4 = 20."),
            ]),
            Paso(frases: [
                Frase("Sin paréntesis serían ~2 y 3 paquetes de 4~: 14.", [.texto("2 + 3 × 4", 171, 100, 58, .rosa), .texto("= 14", 171, 164, 54, .rosa, en: 0.6)], ve: "2 + 3 × 4 = 14."),
                Frase("Con paréntesis son *20*. ¡Cambian toda la cuenta!", [.texto("(2 + 3) × 4", 171, 280, 58, .amarillo), .texto("= 20", 171, 344, 54, .amarillo, en: 0.6)], ve: "(2 + 3) × 4 = 20."),
            ]),
            Paso(frases: [
                Frase("¿Qué va primero en *3 × (8 − 2)*? Toca el lugar del signo.",
                      [.texto("3", 44, 200, 64), .texto("×", 98, 200, 64), .texto("(", 142, 200, 68), .texto("8", 180, 200, 64), .texto("-", 226, 200, 64), .texto("2", 268, 200, 64), .texto(")", 302, 200, 68)], ve: "3 × (8 − 2), con un lugar para tocar debajo de cada signo."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(98, 262), (226, 262)], correcto: 1, marca: "1.º",
                              bien: "¡Eso! 8 menos 2 son 6, y 3 por 6 son 18.", casi: "Casi. Primero va lo que está adentro del paréntesis.")),
            Paso(voz: .estela, frases: [
                Frase("Entonces le pongo paréntesis a todo, por si acaso, ¿no?", [.texto("(2 × 3) + 4", 171, 220, 62)], ve: "(2 × 3) + 4."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Se vale, pero ahí ~no cambian nada~: el × ya iba primero.", [.texto("(2 × 3) + 4 = 10", 171, 90, 44, .rosa), .texto("2 × 3 + 4 = 10", 171, 150, 44, .rosa, en: 0.8)], ve: "(2 × 3) + 4 = 10 y 2 × 3 + 4 = 10."),
                Frase("Úsalos cuando algo *tenga que ir antes*.", [.texto("(2 + 3) × 4", 171, 290, 58, .amarillo)], ve: "(2 + 3) × 4."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Toca los signos en orden", tipo: .reducir(Reduccion("(2 + 3) × 4")),
                      guia: "Los paréntesis avisan qué va primero.", casi: "Casi. Primero lo de adentro del paréntesis.", bien: "5 × 4 = 20 panes."),
            Ejercicio(instruccion: "Resuelve paso a paso", tipo: .reducir(Reduccion("3 × (8 − 2)")),
                      guia: "¿Qué hay adentro del paréntesis?", casi: "Casi. Aquí la resta va antes, por el paréntesis.", bien: "3 × 6 = 18."),
            Ejercicio(instruccion: "6 bolsas con 2 conchas y 1 dona. ¿Cuál es?", tipo: .elegir(["2 + 1 × 6", "(2 + 1) × 6", "6 + 2 × 1"], correcta: 1),
                      guia: "Lo de cada bolsa va junto.", casi: "Casi. Hay que juntar lo de una bolsa antes de multiplicar.", bien: "3 panes por bolsa, 6 bolsas: 18."),
            Ejercicio(instruccion: "Resuelve paso a paso", tipo: .reducir(Reduccion("10 − (3 + 4)")),
                      guia: "Aquí la suma va antes que la resta. ¿Por qué?", casi: "Casi. Primero lo de adentro.", bien: "10 − 7 = 3."),
            Ejercicio(instruccion: "Escribe el resultado", tipo: .escribir([Cuenta("(4 + 1) × 3 =", 15), Cuenta("2 × (9 − 5) =", 8), Cuenta("(6 + 6) ÷ 4 =", 3)]),
                      guia: "Empieza siempre por el paréntesis.", casi: "Casi. Resuelve primero lo de adentro.", bien: "¡Listo! Ya decides qué va primero."),
        ],
        apunte: Apunte(
            trazos: [.texto("(2 + 3) × 4", 167, 54, 46), .subraya(82, 168, y: 70), .texto("= 5 × 4 = 20", 167, 120, 38, .amarillo)],
            descripcion: "(2 + 3) × 4 = 5 × 4 = 20.",
            ideas: [.init(titulo: "Primero lo de adentro del paréntesis.", detalle: "3 × (8 − 2) = 3 × 6"), .init(titulo: "Los paréntesis cambian la cuenta.", detalle: "Con ellos 20, sin ellos 14")],
            errorComun: "Quitar los paréntesis antes de resolver lo de adentro."),
        sigue: "Sigue: ¿y si nadie va primero?")

    static let cuentasLargas = Leccion(
        titulo: "Cuentas largas",
        saludo: "Ya tienes todas las reglas. Hoy trabajan juntas.",
        promesa: "Vas a resolver cuentas largas un paso a la vez, sin perderte.",
        idea: "Un renglón, una operación.",
        pasos: [
            Paso(frases: [
                Frase("Tres pasos: primero, *lo que tiene paréntesis*.", [Trazo.texto("1.º", 76, 100, 46, .amarillo), .texto("(  )", 226, 106, 66, .amarillo, en: 0.4)].fijos, ve: "Primero, los paréntesis."),
                Frase("Luego ~los paquetes~.", [Trazo.texto("2.º", 76, 220, 46, .rosa), .texto("× ÷", 226, 226, 66, .rosa, en: 0.4)].fijos, ve: "Segundo, × y ÷."),
                Frase("Y al final, *juntar o quitar*. Si empatan, de izquierda a derecha.", [.texto("3.º", 76, 340, 46), .texto("+ -", 226, 346, 66, en: 0.4)], ve: "Tercero, + y −."),
            ]),
            Paso(frases: [
                Frase("Ahora una larga. Primero, *el paréntesis*.", [.texto("12 - (1 + 2) × 3", 171, 80, 44), .subraya(116, 214, y: 98, en: 0.7), .texto("12 - 3 × 3", 171, 168, 44, .amarillo, en: 1.2)], ve: "12 − (1 + 2) × 3. Abajo, 12 − 3 × 3."),
                Frase("Luego ~el paquete~: 3 por 3 son 9.", [.subraya(174, 244, y: 186, .rosa), .texto("12 - 9", 171, 256, 44, .rosa, en: 0.6)], ve: "12 − 9."),
                Frase("Y al final *la resta*.", [.texto("3", 171, 352, 66, .amarillo)], ve: "3."),
            ]),
            Paso(frases: [
                Frase("Otra: *el paréntesis* da 5.", [.texto("2 × (4 + 1) - 6 ÷ 3", 171, 70, 36), .texto("2 × 5 - 6 ÷ 3", 171, 150, 42, .amarillo, en: 0.7)], ve: "2 × (4 + 1) − 6 ÷ 3. Abajo, 2 × 5 − 6 ÷ 3."),
                Frase("Hay ~dos paquetes~: 10 y 2.", [.texto("10 - 2", 171, 236, 48, .rosa)], ve: "10 − 2."),
                Frase("Y al final *la resta*.", [.texto("8", 171, 340, 72, .amarillo)], ve: "8."),
            ]),
            Paso(frases: [
                Frase("¿Qué va primero en *8 + 2 × (5 − 1)*? Toca su lugar.",
                      [.texto("8", 28, 200, 50), .texto("+", 72, 200, 50), .texto("2", 114, 200, 50), .texto("×", 156, 200, 50), .texto("(", 192, 200, 54), .texto("5", 220, 200, 50), .texto("-", 260, 200, 50), .texto("1", 292, 200, 50), .texto(")", 318, 200, 54)], ve: "8 + 2 × (5 − 1), con un lugar para tocar debajo de cada signo."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(72, 262), (156, 262), (260, 262)], correcto: 2, marca: "1.º",
                              bien: "¡Eso! 5 menos 1 son 4; luego 2 por 4, 8; y 8 más 8, 16.", casi: "Casi. Primero busca si hay un paréntesis.")),
            Paso(voz: .estela, frases: [
                Frase("Yo escribo un renglón por cada paso. Así no me pierdo.", [.texto("2 × 5 + 3 × 4", 171, 110, 46), .texto("10 + 3 × 4", 171, 190, 46, en: 0.7), .texto("10 + 12", 171, 270, 46, en: 1.4), .texto("22", 171, 350, 52, .amarillo, en: 2.1)], ve: "Cuatro renglones: 2 × 5 + 3 × 4, 10 + 3 × 4, 10 + 12 y 22."),
            ], cara: .sorpresa, pose: .baja, boton: "¡Buena idea!", estelaSonrie: true),
            Paso(frases: [
                Frase("¡Así se hace! *Un renglón, una operación*.", [.texto("20 - (3 + 2) × 2", 171, 80, 42), .texto("20 - 5 × 2", 171, 140, 42, en: 0.6), .texto("20 - 10 = 10", 171, 200, 42, .amarillo, en: 1.2)], ve: "Tres renglones: 20 − (3 + 2) × 2, 20 − 5 × 2 y 20 − 10 = 10."),
                Frase("Y el orden siempre es ~este~.", [.texto("(  )", 66, 326, 58, .rosa), .flecha(108, 308, 130, 308, en: 0.4), .texto("× ÷", 182, 326, 58, .rosa, en: 0.6), .flecha(232, 308, 254, 308, en: 1), .texto("+ -", 294, 324, 46, .rosa, en: 1.2)], ve: "Primero paréntesis, luego × y ÷, al final + y −."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Toca los signos en orden", tipo: .reducir(Reduccion("8 + 2 × (5 − 1)")),
                      guia: "Paréntesis, paquete y al final la suma.", casi: "Casi. ¿Hay algún paréntesis?", bien: "8 + 8 = 16."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Hice 2 + 3 × 4 y me salió 20.", dibujo: ("jerarquia", TemaJerarquia.v(2, 3, 4, TemaJerarquia.juntas)), error: "Sumó antes de multiplicar", otras: ["Se le olvidó sumar", "Multiplicó mal"],
                arregla: "Ahora arréglalo: 2 + 3 × 4", .reducir(Reduccion("2 + 3 × 4")), guia: "¡Eso fue! Toca los signos en el orden correcto.")),
                      guia: "Solo hay un error. ¿Cuántas charolas dibujó?", casi: "Casi. Fíjate qué hizo con las 2 sueltas.", bien: "2 + 12 = 14. Estela ya no se equivoca."),
            Ejercicio(instruccion: "Resuelve paso a paso", tipo: .reducir(Reduccion("12 − (1 + 2) × 3")),
                      guia: "Paréntesis, luego × y al final −.", casi: "Casi. Busca primero el paréntesis; luego, el ×.", bien: "12 − 9 = 3. Tres renglones, sin perderte."),
            Ejercicio(instruccion: "Pagas 2 tacos de 15 con 50. ¿Qué te sobra?", tipo: .elegir(["50 − 2 × 15", "(50 − 2) × 15", "50 × 2 − 15"], correcta: 0),
                      guia: "Los tacos son un paquete: 2 de 15.", casi: "Casi. A los 50 les quitas lo que cuestan los 2 tacos.", bien: "50 − 30 = 20 pesos de cambio."),
            Ejercicio(instruccion: "Escribe el resultado", tipo: .escribir([Cuenta("20 − (3 + 2) × 2 =", 10), Cuenta("2 × (4 + 1) − 3 =", 7), Cuenta("18 ÷ (1 + 2) + 4 =", 10)]),
                      guia: "Un paso a la vez. Usa papel si quieres.", casi: "Casi. Revisa el orden: ( ), × ÷, + −.", bien: "¡Listo! Ninguna cuenta se te va a hacer larga."),
        ],
        apunte: Apunte(
            trazos: [.texto("(  )", 62, 60, 48, .amarillo), .flecha(104, 46, 126, 46), .texto("× ÷", 174, 60, 48, .amarillo), .flecha(220, 46, 242, 46), .texto("+ -", 286, 60, 48, .amarillo), .texto("si empatan", 98, 118, 30), .flecha(178, 108, 300, 108, .rosa)],
            descripcion: "Primero paréntesis, luego × y ÷, al final + y −. Si empatan, de izquierda a derecha.",
            ideas: [.init(titulo: "Un renglón, una operación.", detalle: "Así es fácil encontrar un error"), .init(titulo: "Siempre en este orden.", detalle: "( ), luego × ÷, al final + −")],
            errorComun: "Hacer dos operaciones en el mismo renglón."),
        sigue: "Sigue: ¿importa el orden de los números?")
}
