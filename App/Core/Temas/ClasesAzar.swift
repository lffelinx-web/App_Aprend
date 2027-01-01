import Foundation

// Datos y azar: lo que puede pasar, qué tan probable es y de cuántas formas.
extension Leccion {
    static let seguroOImposible = Leccion(
        titulo: "¿Seguro o imposible?",
        saludo: "¿Qué canica va a salir? Nadie lo sabe. ¡Eso es el azar!",
        promesa: "Vas a distinguir lo seguro, lo posible y lo imposible.",
        idea: "Hay azar si no sabes qué va a salir.",
        pasos: [
            Paso(frases: [
                Frase("Metes la mano *sin ver*. ¿Qué color sale?", Trazo.bolsa("RARRAR", x: 171, y: 250, ancho: 190, alto: 190, r: 17, columnas: 3).fijos, ve: "Una bolsa con 4 canicas rosas y 2 amarillas."),
                Frase("Puede ser rosa o amarilla. *No hay forma de saberlo antes*.", [Trazo.texto("¿rosa o amarilla?", 171, 318, 38, .amarillo)].fijos, ve: "¿Rosa o amarilla?"),
                Frase("Eso es ~el azar~: sabes qué puede salir, no qué va a salir.", [.texto("azar", 171, 386, 58, .rosa)], ve: "Azar."),
            ]),
            Paso(frases: [
                Frase("Si todas son rosas, ¿sale rosa? *Es seguro*.", juntar(Trazo.bolsa("RRRR", x: 92, y: 200, ancho: 140, alto: 140, columnas: 2), [.texto("rosa:", 250, 110, 32), .texto("seguro", 250, 160, 46, .amarillo, en: 0.9)]).fijos, ve: "Una bolsa con puras canicas rosas. Sacar rosa es seguro."),
                Frase("¿Y una blanca? No hay ninguna: ~es imposible~.", [.texto("blanca:", 171, 286, 32), .texto("imposible", 171, 342, 52, .rosa, en: 0.4)], ve: "Sacar blanca es imposible."),
            ]),
            Paso(frases: [
                Frase("Aquí hay de dos colores. Rosa puede salir… *o no*.", juntar(Trazo.bolsa("RARA", x: 92, y: 200, ancho: 140, alto: 140, columnas: 2), [.texto("rosa:", 250, 110, 32), .texto("posible", 250, 160, 46, .amarillo, en: 0.9)]).fijos, ve: "Una bolsa con 2 rosas y 2 amarillas. Sacar rosa es posible."),
                Frase("*Lo posible* está entre lo imposible y lo seguro.", [.linea("M50 290H292M50 276V304M292 276V304"), .texto("imposible", 62, 344, 24, .rosa, en: 0.3), .texto("posible", 171, 266, 30, .amarillo, en: 0.5), .texto("seguro", 288, 344, 24, en: 0.7)], ve: "Una línea que va de imposible a seguro. En medio está posible."),
            ]),
            Paso(frases: [
                Frase("Ahora un dado. ¿Que salga un *5*? Es *posible*.", juntar(caras(y: 70, [5], .amarillo), [.texto("un 5: posible", 171, 164, 42, .amarillo, en: 0.6)]).fijos, ve: "Las seis caras de un dado. La del 5 está marcada: es posible."),
                Frase("¿Un ~7~? Imposible: no hay esa cara.", [Trazo.texto("un 7: imposible", 171, 244, 42, .rosa)].fijos, ve: "Un 7 es imposible."),
                Frase("¿Menos de 7? *Seguro*: todas las caras cumplen.", [.texto("menos de 7: seguro", 171, 324, 36)], ve: "Menos de 7 es seguro."),
            ]),
            Paso(frases: [
                Frase("No todo tiene azar. *3 + 4 siempre da 7*.", [Trazo.texto("3 + 4 = 7", 171, 90, 54), .texto("sin azar", 171, 146, 36, .amarillo, en: 0.5)].fijos, ve: "3 más 4 es 7: sin azar."),
                Frase("Un volado, un dado o una rifa: ~ahí sí hay azar~.", juntar(Trazo.moneda("A", x: 96, y: 260, r: 38, .rosa), Trazo.dado(4, x: 246, y: 260, lado: 72, .rosa, en: 0.4), [.texto("con azar", 171, 362, 42, .rosa, en: 0.8)]), ve: "Una moneda y un dado: con azar."),
            ]),
            Paso(frases: [
                Frase("Con estas canicas, sacar una *rosa* es… Toca la respuesta.", juntar(Trazo.canicas("ABABAB", x: 76, y: 70, r: 15, paso: 38), Trazo.opciones(["imposible", "posible", "seguro"], 40)), ve: "Tres canicas amarillas y tres blancas. Las opciones son imposible, posible y seguro."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesDatos, correcto: 0, marca: "sí", bien: "¡Eso! No hay ninguna rosa.", casi: "Casi. Busca las rosas. ¿Cuántas hay?")),
            Paso(voz: .estela, frases: [
                Frase("Ya salieron 5 rosas seguidas. ¡Ahora toca amarilla!", juntar(Trazo.canicas("RRRRR", x: 76, y: 110, r: 17, paso: 47), [.texto("¿y ahora?", 171, 230, 54, .amarillo, en: 0.7)]), ve: "Cinco canicas rosas seguidas. ¿Y ahora?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("La bolsa *no se acuerda*: regresaste cada canica.", Trazo.bolsa("RARRAR", x: 171, y: 220, ancho: 180, alto: 180, r: 17, columnas: 3).fijos, ve: "La bolsa sigue con 4 rosas y 2 amarillas."),
                Frase("Está igual que al principio. Amarilla ~es posible, no segura~.", [.texto("amarilla: posible", 171, 320, 40, .rosa)], ve: "Amarilla: posible."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Haz que sea seguro sacar una rosa", tipo: .mezclar(Mezcla(2, 2, 1, .segura(.rosa))),
                      guia: "Pon y quita canicas con los botones.", casi: "Casi. ¿Puede salir otro color?", bien: "Puras rosas: no puede salir otra cosa."),
            Ejercicio(instruccion: "Haz que sea imposible sacar una blanca", tipo: .mezclar(Mezcla(1, 2, 3, .imposible(.blanca))),
                      guia: "Puede haber de los otros dos colores.", casi: "Casi. ¿Todavía queda alguna blanca?", bien: "Sin blancas en la bolsa, no puede salir ninguna."),
            Ejercicio(instruccion: "Tiras un dado. Que salga un número par es…", tipo: .elegir(["Posible", "Seguro", "Imposible"], correcta: 0),
                      guia: "¿Hay caras pares? ¿Y de las otras?", casi: "Casi. También puede salir 1, 3 o 5.", bien: "Puede salir 2, 4 o 6… o puede que no."),
            Ejercicio(instruccion: "¿En cuál hay azar?", tipo: .elegir(["En un volado", "En sumar 8 + 5", "En los lados de un cuadrado"], correcta: 0),
                      guia: "Busca lo que no puedes saber antes.", casi: "Casi. Eso siempre da lo mismo.", bien: "Águila o sol: nadie lo sabe hasta que cae."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Con 4 rosas y 2 amarillas, sacar rosa es seguro.", dibujo: nil, error: "También puede salir amarilla", otras: ["No puede salir ninguna rosa", "En una bolsa no hay azar"],
                arregla: "¿Cuántas quitas para que rosa sea seguro?", .escribir([Cuenta("Quito", 2, " amarillas")]), guia: "Solo deben quedar rosas.")),
                      guia: "Seguro quiere decir que no puede pasar otra cosa.", casi: "Casi. ¿Qué más hay en la bolsa?", bien: "¡Listo! Sin las 2 amarillas, rosa ya es seguro."),
        ],
        apunte: Apunte(
            trazos: [.linea("M44 84H290M44 70V98M290 70V98"), .texto("imposible", 62, 56, 23, .rosa), .texto("posible", 167, 56, 26, .amarillo), .texto("seguro", 284, 56, 23), .texto("un 7", 52, 126, 23, .rosa), .texto("un 5", 167, 126, 23, .amarillo), .texto("menos de 7", 268, 126, 23)],
            descripcion: "Con un dado: un 7 es imposible; un 5, posible, y menos de 7, seguro.",
            ideas: [.init(titulo: "Azar: sabes qué puede salir, no qué saldrá.", detalle: "Un volado, un dado, una rifa"), .init(titulo: "Imposible, posible o seguro.", detalle: "Revisa todo lo que puede salir")],
            errorComun: "Creer que «ya toca» porque no ha salido."),
        sigue: "Sigue: ¿qué es más probable?")

    static let masProbable = Leccion(
        titulo: "Más o menos probable",
        saludo: "Hay 5 rosas y 1 amarilla. ¿A cuál le apuestas?",
        promesa: "Vas a comparar qué es más fácil que salga, sin adivinar.",
        idea: "Más probable: más resultados a favor.",
        pasos: [
            Paso(frases: [
                Frase("Cualquiera *puede* salir. Pero no es igual de fácil.", Trazo.bolsa("RRRARR", x: 171, y: 240, ancho: 190, alto: 190, r: 17, columnas: 3).fijos, ve: "Una bolsa con 5 canicas rosas y 1 amarilla."),
                Frase("Hay más rosas: es ~más probable~ que salga rosa.", [.texto("rosa: más probable", 171, 322, 36, .rosa)], ve: "Rosa es más probable."),
            ]),
            Paso(frases: [
                Frase("Cada canica es *un resultado*. Aquí hay 6.", juntar(Trazo.canicas("RRRRRA", x: 66, y: 70, r: 17, paso: 42), [.texto("6 resultados", 171, 142, 40)]).fijos, ve: "Cinco canicas rosas y una amarilla: 6 resultados."),
                Frase("A favor de rosa hay ~5 de 6~. De amarilla, *1 de 6*.", [Trazo.texto("rosa: 5 de 6", 171, 220, 44, .rosa), .texto("amarilla: 1 de 6", 171, 290, 44, .amarillo, en: 0.5)].fijos, ve: "Rosa, 5 de 6. Amarilla, 1 de 6."),
                Frase("*A favor* quiere decir: los que te sirven.", [.texto("a favor = te sirven", 171, 372, 34)], ve: "A favor: los que te sirven."),
            ]),
            Paso(frases: [
                Frase("Con un dado: que salga *par*. Te sirven 2, 4 y 6.", juntar(caras(y: 60, [2, 4, 6], .amarillo), [.texto("par: 3 de 6", 171, 146, 42, .amarillo, en: 0.6)]).fijos, ve: "Las seis caras de un dado. 2, 4 y 6 están marcadas: 3 de 6."),
                Frase("Que salga ~más de 4~. Te sirven 5 y 6.", juntar(caras(y: 220, [5, 6], .rosa), [.texto("más de 4: 2 de 6", 171, 306, 42, .rosa, en: 0.6)]).fijos, ve: "Ahora 5 y 6 están marcadas: 2 de 6."),
                Frase("3 son más que 2: *par es más probable*.", [.texto("gana par", 171, 384, 48, .amarillo)], ve: "Gana par."),
            ]),
            Paso(frases: [
                Frase("¿Y un volado? *Águila*, 1 de 2; ~sol~, 1 de 2.", juntar(Trazo.moneda("A", x: 100, y: 110, r: 46, .amarillo), Trazo.moneda("S", x: 242, y: 110, r: 46, .rosa, en: 0.3), [.texto("1 de 2", 100, 204, 34, .amarillo, en: 0.6), .texto("1 de 2", 242, 204, 34, .rosa, en: 0.8)]).fijos, ve: "Una moneda con águila, 1 de 2, y otra con sol, 1 de 2."),
                Frase("Son *igual de probables*. Por eso es justo.", [.texto("igual de probables", 171, 306, 38)], ve: "Igual de probables."),
            ]),
            Paso(frases: [
                Frase("Quieres rosa. ¿De qué bolsa sacas: *A* o *B*?", juntar(Trazo.bolsa("RRRA", x: 84, y: 180, ancho: 130, alto: 130, r: 13, columnas: 2), Trazo.bolsa("RARARARARA", x: 250, y: 180, ancho: 156, alto: 150, r: 12, columnas: 4, en: 0.4), [.texto("A", 84, 222, 38), .texto("B", 250, 222, 38)]).fijos, ve: "La bolsa A tiene 3 rosas y 1 amarilla. La B, 5 rosas y 5 amarillas."),
                Frase("B tiene más rosas, pero *también más amarillas*.", [Trazo.texto("3 de 4", 84, 268, 34, .rosa), .texto("5 de 10", 250, 268, 34, .rosa, en: 0.3)].fijos, ve: "A: 3 de 4. B: 5 de 10."),
                Frase("75 % contra 50 %: ~conviene la A~. Mira qué parte es.", [.texto("75 %", 84, 332, 44, .amarillo), .texto("50 %", 250, 332, 44, .amarillo, en: 0.3)], ve: "A, 75 por ciento. B, 50 por ciento."),
            ]),
            Paso(frases: [
                Frase("¿De qué grupo es *más probable* sacar una rosa?", juntar(Trazo.canicas("RRAA", x: 132, y: 76, r: 19, paso: 48), Trazo.canicas("RAAA", x: 132, y: 196, r: 19, paso: 48, en: 0.3), Trazo.canicas("RRRA", x: 132, y: 316, r: 19, paso: 48, en: 0.6)), ve: "Arriba, 2 rosas y 2 amarillas. En medio, 1 rosa y 3 amarillas. Abajo, 3 rosas y 1 amarilla."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(64, 76), (64, 196), (64, 316)], correcto: 2, marca: "sí", bien: "¡Eso! 3 de 4: más que en los otros dos.", casi: "Casi. Todos tienen 4: busca dónde hay más rosas.")),
            Paso(voz: .estela, frases: [
                Frase("Si es menos probable, entonces no sale, ¿no?", juntar(Trazo.bolsa("RRRARR", x: 171, y: 220, ancho: 180, alto: 180, r: 17, columnas: 3), [.texto("¿nunca amarilla?", 171, 318, 40, .amarillo, en: 1)]), ve: "La bolsa con 5 rosas y 1 amarilla. ¿Nunca amarilla?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Sí puede salir. Solo *sale menos veces*.", Trazo.canicas("RRRRRRARRRRRRRRARRRRRRARRR", x: 48, y: 70, r: 11, paso: 35, columnas: 8, cada: 0.05).fijos, ve: "26 canicas que fueron saliendo: casi todas rosas y, de vez en cuando, una amarilla."),
                Frase("Poco probable ~no es lo mismo que imposible~.", [.texto("poco probable", 171, 276, 40, .amarillo), .texto("no es imposible", 171, 334, 40, .rosa, en: 0.4)], ve: "Poco probable no es imposible."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Haz que amarilla sea la más probable", tipo: .mezclar(Mezcla(3, 1, 2, .masProbable(.amarilla))),
                      guia: "Pon y quita canicas con los botones.", casi: "Casi. Cuenta cuántas hay de cada color.", bien: "De amarillas hay más que de cualquier otro color."),
            Ejercicio(instruccion: "Haz que rosa y amarilla sean igual de fáciles", tipo: .mezclar(Mezcla(4, 1, 1, .iguales(.rosa, .amarilla))),
                      guia: "Las blancas no estorban.", casi: "Casi. Deben ser las mismas.", bien: "Las mismas canicas: igual de probables."),
            Ejercicio(instruccion: "Con un dado, ¿cuántas caras te sirven?", tipo: .escribir([Cuenta("Más de 2:", 4, " de 6"), Cuenta("Un 3:", 1, " de 6"), Cuenta("Impar:", 3, " de 6")]),
                      guia: "Recorre las caras: 1, 2, 3, 4, 5 y 6.", casi: "Casi. «Más de 2» empieza en el 3.", bien: "3, 4, 5, 6; solo el 3, y 1, 3, 5."),
            Ejercicio(instruccion: "Con un dado, ¿qué es más probable?", tipo: .elegir(["Que salga menos de 5", "Que salga un 6", "Que salga impar"], correcta: 0),
                      guia: "Cuenta las caras a favor de cada uno.", casi: "Casi. Cuenta otra vez, cara por cara.", bien: "4 de 6, contra 1 de 6 y 3 de 6."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Rosas: en A, 2 de 4; en B, 3 de 10. Conviene la B.", dibujo: nil, error: "No comparó con el total", otras: ["En la A no hay rosas", "Contó las amarillas"],
                arregla: "¿Qué porcentaje es cada una?", .escribir([Cuenta("A: 2 de 4 =", 50, " %"), Cuenta("B: 3 de 10 =", 30, " %")]), guia: "¿Cuántas serían de 100?")),
                      guia: "B tiene más rosas, pero ¿y las demás?", casi: "Casi. Solo vio 2 y 3. ¿Qué le faltó ver?", bien: "¡Listo! 50 % contra 30 %: conviene la A."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.canicas("RRRRRA", x: 32, y: 40, r: 12, paso: 30), [.texto("6 resultados", 262, 48, 23), .texto("rosa: 5 de 6", 84, 108, 25, .rosa), .texto("amarilla: 1 de 6", 244, 108, 23, .amarillo)]),
            descripcion: "Cinco rosas y una amarilla: 6 resultados. Rosa, 5 de 6; amarilla, 1 de 6.",
            ideas: [.init(titulo: "Cuenta los resultados a favor.", detalle: "Dado par: 3 de 6 · más de 4: 2 de 6"), .init(titulo: "Con dos bolsas, compara qué parte es.", detalle: "3 de 4 (75 %) gana a 5 de 10 (50 %)")],
            errorComun: "Creer que poco probable es imposible."),
        sigue: "Sigue: la lista de todo lo que puede salir.")

    static let todoLoQuePuedeSalir = Leccion(
        titulo: "Todo lo que puede salir",
        saludo: "Dos volados seguidos. ¿Cuántas cosas distintas pueden pasar?",
        promesa: "Vas a hacer la lista completa de resultados sin olvidar ninguno.",
        idea: "Deja uno fijo y cambia el otro, en orden.",
        pasos: [
            Paso(frases: [
                Frase("Un volado tiene 2 resultados: *águila* o ~sol~.", juntar(Trazo.moneda("A", x: 100, y: 90, r: 42, .amarillo), Trazo.moneda("S", x: 242, y: 90, r: 42, .rosa, en: 0.3)).fijos, ve: "Una moneda con A de águila y otra con S de sol."),
                Frase("¿Y *dos volados* seguidos? Hay que hacer una lista.", [Trazo.texto("1.º", 120, 220, 36), .texto("2.º", 222, 220, 36), .linea("M74 236H268", grosor: 3, en: 0.2), .texto("¿?", 120, 306, 48, .amarillo, en: 0.4), .texto("¿?", 222, 306, 48, .amarillo, en: 0.6)], ve: "Una lista con dos columnas: el primer volado y el segundo."),
            ]),
            Paso(frases: [
                Frase("*Deja fija* el águila en el primero y cambia el segundo.", juntar(lista(["AA", "AS"], y: 96, .amarillo), [Trazo.texto("1.º", 120, 40, 28), .texto("2.º", 222, 40, 28)]).fijos, ve: "Águila y águila. Águila y sol."),
                Frase("Ya no hay más con águila. ~Ahora deja fijo el sol~.", lista(["SA", "SS"], y: 216, .rosa).fijos, ve: "Sol y águila. Sol y sol."),
                Frase("Son *4 resultados*, y no falta ninguno.", [.texto("4 resultados", 171, 386, 46, .amarillo)], ve: "4 resultados."),
            ]),
            Paso(frases: [
                Frase("¿*AS* y ~SA~ no son lo mismo? No: piensa en dos monedas.", juntar(Trazo.moneda("A", x: 84, y: 100, r: 44, .amarillo), Trazo.moneda("S", x: 212, y: 100, r: 30, .amarillo, en: 0.3)).fijos, ve: "Una moneda grande con águila y una chica con sol."),
                Frase("En una, cae águila *la grande*; en la otra, ~la chica~.", juntar(Trazo.moneda("S", x: 84, y: 240, r: 44, .rosa), Trazo.moneda("A", x: 212, y: 240, r: 30, .rosa, en: 0.3), [.texto("AS", 294, 112, 36, .amarillo), .texto("SA", 294, 252, 36, .rosa, en: 0.5), .texto("son distintos", 171, 364, 44, en: 0.8)]), ve: "La moneda grande con sol y la chica con águila. Son resultados distintos."),
            ]),
            Paso(frases: [
                Frase("También se dibuja como *un árbol*: dos ramas por volado.", arbol(0).fijos, ve: "Un árbol: de un punto salen A y S, y de cada una salen otra vez A y S."),
                Frase("Cada camino completo, ~de inicio a fin~, es un resultado.", juntar(arbol(1), [.texto("este es AS", 171, 388, 36, .rosa, en: 0.8)]), ve: "El camino de águila y luego sol está en rosa."),
            ]),
            Paso(frases: [
                Frase("¿Para qué sirve? ¿Qué sale más fácil: *2 águilas* o *1 y 1*?", [Trazo.texto("AA", 60, 90, 40), .texto("AS", 134, 90, 40, en: 0.1), .texto("SA", 208, 90, 40, en: 0.2), .texto("SS", 282, 90, 40, en: 0.3)].fijos, ve: "AA, AS, SA y SS."),
                Frase("Dos águilas: solo *AA*. Es 1 de 4.", [Trazo.texto("2 águilas: 1 de 4", 171, 190, 40, .amarillo)].fijos, ve: "Dos águilas: 1 de 4."),
                Frase("Una y una: te sirven ~AS y SA~. Son 2 de 4: más probable.", [.texto("1 y 1: 2 de 4", 171, 270, 44, .rosa), .texto("más probable", 171, 346, 44, .rosa, en: 0.5)], ve: "Una y una: 2 de 4, más probable."),
            ]),
            Paso(frases: [
                Frase("Números de dos cifras con *1, 2 y 3*, sin repetir cifra.", Trazo.fila([1, 2, 3], y: 80, paso: 64, tam: 54, .amarillo).fijos, ve: "1, 2 y 3."),
                Frase("Deja fija la primera: *12, 13*; ~21, 23~; 31, 32.", juntar(Trazo.fila([12, 13], y: 170, paso: 96, tam: 50, .amarillo), Trazo.fila([21, 23], y: 244, paso: 96, tam: 50, .rosa, en: 0.5), Trazo.fila([31, 32], y: 318, paso: 96, tam: 50, en: 1), [.texto("son 6", 171, 388, 42, en: 1.5)]), ve: "12 y 13; 21 y 23; 31 y 32. Son 6."),
            ]),
            Paso(frases: [
                Frase("Dos volados. ¿Cuál *falta* en esta lista?", juntar([.texto("AA, SA, SS", 171, 84, 50, .amarillo)], Trazo.opciones(["SS", "AS", "AAS"], 50)), ve: "AA, SA y SS. Las opciones son SS, AS y AAS."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesDatos, correcto: 1, marca: "sí", bien: "¡Eso! Con águila fija van AA y AS.", casi: "Casi. Deja fija el águila: ¿cuáles dos salen?")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si los escribo como se me vayan ocurriendo?", [.texto("13, 31, 12, 32, 13…", 171, 130, 38), .texto("¿ya están?", 171, 250, 52, .rosa, en: 0.6)], ve: "13, 31, 12, 32, 13… ¿Ya están?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("El *13* salió dos veces, y faltan ~21 y 23~.", [Trazo.texto("13, 31, 12, 32, 13", 171, 90, 38), .linea("M40 104H84M262 104H306", .amarillo, grosor: 6, en: 0.4), .texto("faltan 21 y 23", 171, 180, 40, .rosa, en: 0.8)].fijos, ve: "El 13 está repetido y faltan el 21 y el 23."),
                Frase("En orden, ~se nota luego luego~ si falta uno.", [.texto("12 13 · 21 23 · 31 32", 171, 300, 34, .amarillo)], ve: "12, 13; 21, 23; 31, 32."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Volado y ficha del 1 al 3. ¿Cuál falta?", tipo: .mira(Lamina([.texto("A1", 87, 64, 42, .amarillo), .texto("A2", 167, 64, 42, .amarillo), .texto("A3", 247, 64, 42, .amarillo), .texto("S1", 87, 122, 42, .rosa), .texto("¿?", 167, 122, 42), .texto("S3", 247, 122, 42, .rosa)], ve: "A1, A2, A3; S1, uno que falta y S3."), .elegir(["S2", "A4", "SS"], correcta: 0)),
                      guia: "Abajo está fijo el sol.", casi: "Casi. Mira qué cambia en el renglón de arriba.", bien: "Con sol fijo: S1, S2 y S3."),
            Ejercicio(instruccion: "Haz la lista. ¿Cuántos resultados hay?", tipo: .escribir([Cuenta("Un volado:", 2), Cuenta("Un dado:", 6), Cuenta("Dos volados:", 4)]),
                      guia: "Escríbelos en tu libreta, en orden.", casi: "Casi. Revisa tu lista: ¿falta o se repite alguno?", bien: "A, S. Del 1 al 6. Y AA, AS, SA, SS."),
            Ejercicio(instruccion: "Helado en cono o vaso, de fresa o de limón", tipo: .escribir([Cuenta("Hay", 4, " formas")]),
                      guia: "Deja fijo el cono. ¿Cuáles salen? Luego, el vaso.", casi: "Casi. Cono con cada sabor y vaso con cada sabor.", bien: "Cono: fresa, limón. Vaso: fresa, limón."),
            Ejercicio(instruccion: "Echas dos volados. ¿En cuáles caen iguales?", tipo: .elegir(["AA y SS", "Solo AA", "AS y SA"], correcta: 0),
                      guia: "Haz la lista de los 4 y marca los que sirven.", casi: "Casi. Iguales pueden ser dos águilas o…", bien: "Son 2 de 4."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Con 4, 5 y 6 salen 45, 46, 54, 56 y 64. Son todos.", dibujo: nil, error: "Le faltó el 65", otras: ["Repitió el 45", "45 y 54 son el mismo"],
                arregla: "Entonces, ¿cuántos son?", .escribir([Cuenta("Son", 6, " números")]), guia: "Dos por cada primera cifra.")),
                      guia: "Son de dos cifras, sin repetir. Acomódalos por la primera.", casi: "Casi. Con el 4 hay dos. ¿Y con el 6?", bien: "¡Listo! 45, 46, 54, 56, 64 y 65."),
        ],
        apunte: Apunte(
            trazos: [.texto("AA", 60, 54, 42, .amarillo), .texto("AS", 130, 54, 42, .amarillo), .texto("SA", 60, 114, 42, .rosa), .texto("SS", 130, 114, 42, .rosa), .texto("fija A", 232, 50, 28, .amarillo), .texto("fija S", 232, 110, 28, .rosa)],
            descripcion: "Dos volados: con águila fija, AA y AS; con sol fijo, SA y SS.",
            ideas: [.init(titulo: "Deja uno fijo y cambia el otro.", detalle: "AA, AS · SA, SS: son 4"), .init(titulo: "El árbol también los muestra todos.", detalle: "Cada camino completo es un resultado")],
            errorComun: "Creer que AS y SA son el mismo."),
        sigue: "Sigue: cuántos son, sin hacer la lista.")

    static let cuentaSinLista = Leccion(
        titulo: "Cuenta sin hacer la lista",
        saludo: "3 playeras y 2 pantalones. ¿Cuántas formas de vestirte hay?",
        promesa: "Vas a contar combinaciones con una multiplicación, y a saber por qué.",
        idea: "Opciones de uno por opciones del otro.",
        pasos: [
            Paso(frases: [
                Frase("Con la primera playera van *los 2 pantalones*.", ropa(1).fijos, ve: "Una playera unida con raya a cada uno de dos pantalones."),
                Frase("Con la segunda, ~otros 2~. Con la tercera, *otros 2*.", juntar(ropa(2), ropa(3, en: 0.7)).fijos, ve: "Cada una de las tres playeras está unida a los dos pantalones."),
                Frase("2 + 2 + 2 = *6*. Son 6 formas de vestirte.", [.texto("2 + 2 + 2 = 6", 171, 386, 46, .amarillo)], ve: "2 más 2 más 2 es igual a 6."),
            ]),
            Paso(frases: [
                Frase("Sumar 2 tres veces es *multiplicar*.", [Trazo.texto("2 + 2 + 2", 171, 100, 50), .texto("3 × 2 = 6", 171, 190, 62, .amarillo, en: 0.5)].fijos, ve: "2 más 2 más 2 es lo mismo que 3 por 2: 6."),
                Frase("Las de uno ~por~ las del otro. ¡Sin hacer la lista!", [.texto("playeras × pantalones", 171, 300, 32, .rosa)], ve: "Playeras por pantalones."),
            ]),
            Paso(frases: [
                Frase("¿Y si agregas *2 gorras*? Cada una de las 6 sirve con las 2.", [Trazo.texto("6 formas × 2 gorras", 171, 76, 34), .texto("6 × 2 = 12", 171, 150, 60, .amarillo, en: 0.5)].fijos, ve: "6 formas por 2 gorras: 6 por 2 es igual a 12."),
                Frase("Con cada cosa nueva, ~se multiplica otra vez~.", [.texto("3 × 2 × 2 = 12", 171, 270, 50, .rosa)], ve: "3 por 2 por 2 es igual a 12."),
            ]),
            Paso(frases: [
                Frase("Un candado de *2 ruedas*: cada una va del 0 al 9.", [Trazo.linea("M96 60H160V150H96ZM182 60H246V150H182Z", grosor: 5), .texto("4", 128, 124, 54, .amarillo, en: 0.4), .texto("7", 214, 124, 54, .rosa, en: 0.6), .texto("10 opciones", 88, 196, 26, .amarillo, en: 0.8), .texto("10 opciones", 254, 196, 26, .rosa, en: 1)].fijos, ve: "Un candado con dos ruedas. Cada una tiene 10 opciones."),
                Frase("10 × 10 = *100 claves*. ¿Imaginas hacer la lista?", [.texto("10 × 10 = 100", 171, 296, 52, .amarillo)], ve: "10 por 10 es igual a 100."),
            ]),
            Paso(frases: [
                Frase("Con dos volados también sale: *2 × 2 = 4*.", [Trazo.texto("2 × 2 = 4", 171, 110, 60, .amarillo)].fijos, ve: "2 por 2 es igual a 4."),
                Frase("Son las mismas de tu lista: ~AA, AS, SA y SS~.", [.texto("AA, AS, SA, SS", 171, 230, 44, .rosa)], ve: "AA, AS, SA y SS."),
            ]),
            Paso(frases: [
                Frase("4 tortas y 3 aguas. ¿Cuántas *comidas distintas*?", juntar([.texto("4 tortas, 3 aguas", 171, 84, 40, .amarillo)], Trazo.opciones(["12", "7", "43"], 54)), ve: "4 tortas y 3 aguas. Las opciones son 12, 7 y 43."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesDatos, correcto: 0, marca: "sí", bien: "¡Eso! Cada torta va con 3 aguas: 4 × 3.", casi: "Casi. Cada torta puede ir con 3 aguas distintas.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y por qué no se suman, 3 + 2?", [.texto("3 + 2 = 5", 171, 160, 62, .rosa), .texto("¿o 3 × 2?", 171, 270, 50, en: 0.5)], ve: "3 más 2 es igual a 5. ¿O 3 por 2?"),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("El 5 cuenta *prendas sueltas*: 3 playeras y 2 pantalones.", juntar(prendas, [.texto("5 prendas", 171, 160, 40, .amarillo, en: 0.6)]).fijos, ve: "Tres playeras y dos pantalones: 5 prendas."),
                Frase("Tú buscas ~parejas~, y una playera entra en dos.", [Trazo.texto("3 × 2 = 6 parejas", 171, 270, 42, .rosa)], ve: "3 por 2 es igual a 6 parejas."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuántas combinaciones hay?", tipo: .mira(Lamina(vasos, ve: "Vaso chico y vaso grande. De cada uno salen tres ramas: fresa, uva y limón."), .escribir([Cuenta("Hay", 6)])),
                      guia: "Cuenta los caminos, o multiplica.", casi: "Casi. Cada vaso tiene 3 sabores.", bien: "2 vasos × 3 sabores = 6."),
            Ejercicio(instruccion: "¿Cuántas combinaciones hay?", tipo: .escribir([Cuenta("5 panes, 3 quesos:", 15), Cuenta("2 sopas, 4 aguas:", 8)]),
                      guia: "Las opciones de uno por las del otro.", casi: "Casi. Multiplica, no sumes.", bien: "5 × 3 = 15 y 2 × 4 = 8."),
            Ejercicio(instruccion: "Menús con 3 sopas, 2 guisados y 2 postres", tipo: .escribir([Cuenta("Salen", 12, " menús")]),
                      guia: "Con cada cosa nueva, se multiplica otra vez.", casi: "Casi. Primero 3 × 2. ¿Y luego?", bien: "3 × 2 = 6, y 6 × 2 = 12."),
            Ejercicio(instruccion: "Un volado y un dado. ¿Cuántos resultados hay?", tipo: .elegir(["2 × 6 = 12", "2 + 6 = 8", "6 × 6 = 36"], correcta: 0),
                      guia: "El volado tiene 2, y el dado, 6.", casi: "Casi. Cada cara del dado va con águila y con sol.", bien: "Águila con 6 caras y sol con 6 caras: 12."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Con 4 blusas y 5 faldas hay 9 formas de vestirse.", dibujo: nil, error: "Sumó en vez de multiplicar", otras: ["Le faltó una blusa", "Debía dividir"],
                arregla: "¿Cuántas formas hay?", .escribir([Cuenta("4 × 5 =", 20)]), guia: "Cada blusa va con las 5 faldas.")),
                      guia: "¿De dónde salió el 9?", casi: "Casi. 4 + 5 = 9 son prendas, no formas.", bien: "¡Listo! 4 × 5 = 20 formas de vestirse."),
        ],
        apunte: Apunte(
            trazos: juntar(ropaChica, [.texto("3 × 2 = 6", 246, 82, 42)]),
            descripcion: "Tres playeras unidas a dos pantalones: 3 por 2 es 6.",
            ideas: [.init(titulo: "Opciones de uno × opciones del otro.", detalle: "3 playeras × 2 pantalones = 6"), .init(titulo: "¿Algo más que escoger? Multiplica otra vez.", detalle: "3 × 2 × 2 = 12 con dos gorras")],
            errorComun: "Sumar en lugar de multiplicar."),
        sigue: "Sigue: poner el azar a prueba.")

    static let pruebalo = Leccion(
        titulo: "Pruébalo 50 veces",
        saludo: "Ya sabes qué es más probable. ¿De verdad pasa? ¡A probar!",
        promesa: "Vas a comparar lo que esperabas con lo que de verdad sale.",
        idea: "Con más intentos, más cerca de lo esperado.",
        pasos: [
            Paso(frases: [
                Frase("10 canicas: *5 rosas*, 3 amarillas y 2 blancas.", Trazo.bolsa("RARARBRARB", x: 171, y: 236, ancho: 200, alto: 196, r: 16, columnas: 4).fijos, ve: "Una bolsa con 5 canicas rosas, 3 amarillas y 2 blancas."),
                Frase("La mitad son rosas. En 50 sacadas, *esperas la mitad*: 25.", [.texto("50 ÷ 2 = 25 rosas", 171, 318, 40, .rosa)], ve: "50 entre 2 son 25 rosas."),
            ]),
            Paso(frases: [
                Frase("¿Y las amarillas? Son *3 de cada 10*.", [Trazo.texto("3 de cada 10", 171, 96, 50, .amarillo)].fijos, ve: "3 de cada 10."),
                Frase("En 50 hay *5 grupos de 10*: 3 × 5 = 15 amarillas.", [Trazo.texto("3 × 5 = 15", 171, 184, 54, .amarillo)].fijos, ve: "3 por 5 es igual a 15."),
                Frase("Blancas: 2 × 5 = 10. ~25 + 15 + 10 = 50~. ¡Cuadra!", [.texto("2 × 5 = 10", 171, 266, 48), .texto("25 + 15 + 10 = 50", 171, 346, 38, .rosa, en: 0.5)], ve: "2 por 5 es 10. 25 más 15 más 10 son 50."),
            ]),
            Paso(frases: [
                Frase("Eso es *lo esperado*. Ahora, sácalas de verdad.", Trazo.tabla([["", "esperado", "salió"], ["rosa", "25", ""], ["amarilla", "15", ""], ["blanca", "10", ""]], xs: [70, 180, 282], y: 70, paso: 62, tam: 33).fijos, ve: "Se esperan 25 rosas, 15 amarillas y 10 blancas."),
                Frase("Salieron ~27, 13 y 10~. Cerquita, pero no igual.", [Trazo.texto("27", 282, 132, 36, .rosa), .texto("13", 282, 194, 36, .rosa, en: 0.3), .texto("10", 282, 256, 36, .rosa, en: 0.6)].fijos, ve: "Salieron 27 rosas, 13 amarillas y 10 blancas."),
                Frase("¿Está mal? No: *es azar*. Casi nunca sale exacto.", [.texto("¡es azar!", 171, 346, 54, .amarillo)], ve: "Es azar."),
            ]),
            Paso(frases: [
                Frase("Con *pocas* sacadas puede salir muy distinto.", [Trazo.texto("de 10: 8 rosas", 171, 90, 42), .texto("80 %", 171, 146, 44, .amarillo, en: 0.4)].fijos, ve: "De 10 salieron 8 rosas: 80 por ciento."),
                Frase("Con 50 se acerca: ~54 %~.", [Trazo.texto("de 50: 27 rosas", 171, 216, 42), .texto("54 %", 171, 272, 44, .rosa, en: 0.4)].fijos, ve: "De 50 salieron 27: 54 por ciento."),
                Frase("Con mil, *casi clavado*: 50 %.", [.texto("de 1000: 503 rosas", 171, 342, 36), .texto("50.3 %", 171, 394, 42, .amarillo, en: 0.4)], ve: "De mil salieron 503: 50.3 por ciento."),
            ]),
            Paso(frases: [
                Frase("Así *adivinas qué trae* una bolsa sin abrirla.", juntar(Trazo.bolsa("", x: 100, y: 220, ancho: 150, alto: 170), [.texto("¿?", 100, 176, 60, .amarillo, en: 0.6)]).fijos, ve: "Una bolsa cerrada."),
                Frase("De 50 sacadas, 40 son rosas: ~trae casi puras rosas~.", [.texto("40 de 50", 256, 130, 34, .rosa), .texto("80 %", 256, 186, 46, .rosa, en: 0.4), .texto("casi puras rosas", 171, 320, 40, .rosa, en: 0.8)], ve: "40 de 50 es 80 por ciento: casi puras rosas."),
            ]),
            Paso(frases: [
                Frase("100 volados. ¿Cuántas águilas *esperas*?", juntar([.texto("100 volados", 171, 84, 46, .amarillo)], Trazo.opciones(["100", "ni una", "unas 50"], 46)), ve: "100 volados. Las opciones son 100, ni una y unas 50."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesDatos, correcto: 2, marca: "sí", bien: "¡Eso! Más o menos la mitad.", casi: "Casi. Águila es 1 de cada 2: la mitad.")),
            Paso(voz: .estela, frases: [
                Frase("Saqué 7 águilas en 10 volados. ¡Está trucada!", juntar(diezVolados, [.texto("¿trucada?", 171, 276, 50, .rosa, en: 1.2)]), ve: "Diez monedas: 7 águilas y 3 soles. ¿Está trucada?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Con 10 volados *no se puede saber*: 7 no es raro.", [Trazo.texto("7 de 10: normal", 171, 110, 44, .amarillo)].fijos, ve: "7 de 10 es normal."),
                Frase("Si fueran ~700 de 1000~, ahí sí sospecha.", [.texto("700 de 1000: ¡ojo!", 171, 230, 38, .rosa)], ve: "700 de 1000: ojo."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Saca 50 y compara con lo esperado", tipo: .sacar(Sorteo(5, 3, 2, veces: 50, conEsperado: true)),
                      guia: "La raya azul marca lo que esperas.", casi: "Casi. Sigue sacando.", bien: "¿Quedaste cerca de la raya? Saca otras 50: cambia cada vez."),
            Ejercicio(instruccion: "6 rosas y 4 blancas. Si sacas 50, esperas…", tipo: .escribir([Cuenta("Rosas:", 30), Cuenta("Blancas:", 20)]),
                      guia: "Son 10 canicas. En 50 hay 5 grupos de 10.", casi: "Casi. Multiplica cada color por 5.", bien: "6 × 5 = 30 y 4 × 5 = 20. Juntas, 50."),
            Ejercicio(instruccion: "Tiras un dado 60 veces. ¿Cuántos 4 esperas?", tipo: .escribir([Cuenta("Espero unos", 10)]),
                      guia: "El 4 es una de 6 caras.", casi: "Casi. Reparte los 60 tiros entre las 6 caras.", bien: "60 ÷ 6 = 10, más o menos."),
            Ejercicio(instruccion: "Esperabas 25 rosas y salieron 23. ¿Qué pasó?", tipo: .elegir(["Es normal: hay azar", "La bolsa está mal", "Contaste mal"], correcta: 0),
                      guia: "¿Lo esperado sale siempre exacto?", casi: "Casi. 23 queda muy cerca de 25.", bien: "Lo raro sería que siempre saliera exacto."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "En 80 volados van a salir exactamente 40 águilas.", dibujo: nil, error: "Serán unas 40, no exacto", otras: ["Deben salir 80 águilas", "Un volado no tiene azar"],
                arregla: "¿Cuántas esperas en 200 volados?", .escribir([Cuenta("Unas", 100)]), guia: "Águila es la mitad de las veces.")),
                      guia: "La cuenta está bien. Fíjate en «exactamente».", casi: "Casi. 40 es lo esperado. ¿Siempre sale justo?", bien: "¡Listo! Unas 100, aunque casi nunca sean exactas."),
        ],
        apunte: Apunte(
            trazos: Trazo.tabla([["", "esperado", "salió"], ["rosa", "25", "27"], ["amarilla", "15", "13"]], xs: [66, 170, 270], y: 36, paso: 42, tam: 27, de: 14, a: 320),
            descripcion: "Rosa: se esperaban 25 y salieron 27. Amarilla: se esperaban 15 y salieron 13.",
            ideas: [.init(titulo: "Lo esperado: qué parte es, de todos los tiros.", detalle: "La mitad de 50 sacadas son 25"), .init(titulo: "Casi nunca sale exacto, y está bien.", detalle: "Con más intentos, te acercas más")],
            errorComun: "Creer que lo esperado va a salir exacto."),
        sigue: "Sigue: el examen. ¡Con esto terminas 1.º!")

    // MARK: Dibujos

    /// Las seis caras de un dado, con unas marcadas.
    private static func caras(y: Double, _ cuales: Set<Int>, _ tinta: Trazo.Tinta) -> [Trazo] {
        (1...6).flatMap { (c: Int) -> [Trazo] in Trazo.dado(c, x: 32 + Double(c - 1) * 55.6, y: y, lado: 46, cuales.contains(c) ? tinta : .gis) }
    }

    /// Diez volados: 7 águilas y 3 soles.
    private static var diezVolados: [Trazo] {
        var r: [Trazo] = []
        for (i, c) in "AASAASAASA".enumerated() { r += Trazo.moneda(String(c), x: 51 + Double(i % 5) * 60, y: 100 + Double(i / 5) * 64, r: 25, c == "A" ? .amarillo : .gis, en: Double(i) * 0.1) }
        return r
    }

    private static var prendas: [Trazo] {
        [.playera(x: 50, y: 80, .amarillo, escala: 0.8), .playera(x: 116, y: 80, .amarillo, escala: 0.8), .playera(x: 182, y: 80, .amarillo, escala: 0.8),
         .pantalon(x: 242, y: 80, .rosa, escala: 0.8, en: 0.3), .pantalon(x: 294, y: 80, .rosa, escala: 0.8, en: 0.3)]
    }

    private static var ropaChica: [Trazo] {
        var r: [Trazo] = []
        for y in [30.0, 69, 108] {
            r.append(.playera(x: 40, y: y, .amarillo, escala: 0.55))
            for p in [48.0, 92] { r.append(.linea("M62 \(y)L120 \(p)", .tenue, grosor: 3)) }
        }
        for p in [48.0, 92] { r.append(.pantalon(x: 136, y: p, .rosa, escala: 0.55)) }
        return r
    }

    /// Resultados de dos volados, uno por renglón.
    private static func lista(_ parejas: [String], y: Double, _ tinta: Trazo.Tinta) -> [Trazo] {
        parejas.enumerated().flatMap { i, p -> [Trazo] in
            let y = y + Double(i) * 60, t = Double(i) * 0.6
            return [.texto(String(p.first!), 120, y, 48, tinta, en: t), .texto(String(p.last!), 222, y, 48, en: t + 0.3)]
        }
    }

    /// El árbol de dos volados. Con 1 solo se pinta el camino de águila y sol.
    private static func arbol(_ parte: Int) -> [Trazo] {
        let inicio = Lugar(50, 190), a = Lugar(160, 110), s = Lugar(160, 270), hojas = [Lugar(276, 66), Lugar(276, 150), Lugar(276, 230), Lugar(276, 314)]
        func rama(_ p: Lugar, _ q: Lugar, _ tinta: Trazo.Tinta, _ t: Double) -> Trazo { .seg(p.hacia(q, 0.16), p.hacia(q, 0.8), tinta, grosor: tinta == .rosa ? 8 : 5, en: t) }
        func nombre(_ t: String, _ p: Lugar, _ tinta: Trazo.Tinta, _ cuando: Double) -> Trazo { .texto(t, p.x, p.y + 15, 44, tinta, en: cuando) }
        if parte == 1 { return [rama(inicio, a, .rosa, 0), nombre("A", a, .rosa, 0.2), rama(a, hojas[1], .rosa, 0.4), nombre("S", hojas[1], .rosa, 0.6)] }
        var r: [Trazo] = [.bola(inicio, .amarillo, r: 9), rama(inicio, a, .gis, 0.2), rama(inicio, s, .gis, 0.2), nombre("A", a, .gis, 0.5), nombre("S", s, .gis, 0.5)]
        for (i, h) in hojas.enumerated() {
            r.append(rama(i < 2 ? a : s, h, .gis, 0.9))
            r.append(nombre(i.isMultiple(of: 2) ? "A" : "S", h, .gis, 1.2))
        }
        return r
    }

    /// Una de las tres playeras, unida a los dos pantalones. La primera trae los pantalones.
    private static func ropa(_ cual: Int, en inicio: Double = 0) -> [Trazo] {
        let y = 62 + Double(cual - 1) * 116, pantalones = [Lugar(266, 110), Lugar(266, 246)], tinta: Trazo.Tinta = cual == 2 ? .rosa : .amarillo
        var r: [Trazo] = cual == 1 ? pantalones.map { .pantalon(x: $0.x, y: $0.y, .gis, escala: 1.2, en: 0.3) } : []
        r.append(.playera(x: 70, y: y, tinta, escala: 1.15, en: inicio))
        for (i, p) in pantalones.enumerated() { r.append(.seg(Lugar(112, y), Lugar(232, p.y), tinta, grosor: 4, en: inicio + 0.6 + Double(i) * 0.3)) }
        return r
    }

    /// Dos vasos con tres sabores cada uno.
    private static var vasos: [Trazo] {
        var r: [Trazo] = []
        for (i, v) in ["chico", "grande"].enumerated() {
            let y = 42 + Double(i) * 72
            r.append(.texto(v, 84, y + 8, 27, i == 0 ? .amarillo : .rosa))
            for (k, s) in ["fresa", "uva", "limón"].enumerated() {
                let fin = y - 22 + Double(k) * 22
                r += [.linea("M132 \(y)L206 \(fin)", i == 0 ? .amarillo : .rosa, grosor: 3), .texto(s, 246, fin + 7, 20)]
            }
        }
        return r
    }
}
