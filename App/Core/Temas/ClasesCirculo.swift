import Foundation

// Círculo, perímetro y área: las partes del círculo.
extension Leccion {
    static let laOrillaYLoDeAdentro = Leccion(
        titulo: "La orilla y lo de adentro",
        saludo: "Una pizza tiene orilla y tiene relleno. ¡De eso va hoy!",
        promesa: "Vas a conocer las partes de un círculo y a pasar de radio a diámetro.",
        idea: "El diámetro son dos radios.",
        pasos: [
            Paso(frases: [
                Frase("La orilla de la pizza se llama ~circunferencia~.", [Trazo.rueda(cA, 104, .rosa, grosor: 9), .texto("circunferencia", 171, 318, 42, .rosa, en: 0.8)].fijos, ve: "Solo la orilla de un círculo, en rosa: la circunferencia."),
                Frase("Con todo lo de adentro, es un *círculo*.", [Trazo.punto(cA.x, cA.y, .amarillo, r: 97), .texto("círculo", 171, 376, 42, .amarillo, en: 0.4)], ve: "El mismo dibujo relleno de amarillo: el círculo."),
            ]),
            Paso(frases: [
                Frase("¿Te acuerdas del compás? Se clava en *el centro*.", [Trazo.rueda(cA, 104), .bola(cA, .amarillo, r: 10, en: 0.7), .texto("centro", 171, 196, 32, .amarillo, en: 0.9)].fijos, ve: "Un círculo con su centro marcado."),
                Frase("Del centro a la orilla hay un ~radio~.", [Trazo.seg(cA, cA.a(104, 40), .rosa, grosor: 7), .texto("radio", 171, 318, 44, .rosa, en: 0.4)].fijos, ve: "Una raya rosa va del centro a la orilla: el radio."),
                Frase("Todos miden *igual*: el compás nunca cambió de abertura.", [110, 160, 200, 340].enumerated().map { i, g in .seg(cA, cA.a(104, g), .rosa, en: Double(i) * 0.2) }, ve: "Otros radios hacia todos lados. Todos miden lo mismo."),
            ]),
            Paso(frases: [
                Frase("De orilla a orilla, *pasando por el centro*, va el diámetro.", [Trazo.rueda(cA, 104), .bola(cA, r: 9, en: 0.6), .seg(cA.a(104, 180), cA.a(104, 0), .amarillo, grosor: 7, en: 0.8), .texto("diámetro", 171, 318, 44, .amarillo, en: 1.2)].fijos, ve: "Una raya amarilla cruza el círculo por el centro: el diámetro."),
                Frase("Son ~dos radios~, uno tras otro.", [.texto("4", 119, 136, 36, .rosa), .texto("4", 223, 136, 36, .rosa, en: 0.3)].fijos, ve: "Cada mitad del diámetro es un radio de 4."),
                Frase("Si el radio mide 4, el diámetro mide *8*.", [.texto("2 × 4 = 8", 171, 384, 48, .amarillo)], ve: "2 por 4 es igual a 8."),
            ]),
            Paso(frases: [
                Frase("¿Y al revés? Una mesa mide *10* de lado a lado.", [Trazo.rueda(cA, 104), .seg(cA.a(104, 180), cA.a(104, 0), .amarillo, grosor: 7, en: 0.7), .texto("10", 171, 136, 40, .amarillo, en: 1)].fijos, ve: "Un círculo con diámetro de 10."),
                Frase("El radio es *la mitad*: ~10 ÷ 2 = 5~.", [.texto("10 ÷ 2 = 5", 171, 336, 54, .rosa)], ve: "10 entre 2 es igual a 5."),
            ]),
            Paso(frases: [
                Frase("¿Para qué dos medidas? Las cosas se piden por su *diámetro*…", [Trazo.texto("tapa de 8 cm", 171, 90, 40, .amarillo), .texto("mesa de 120 cm", 171, 150, 40, .amarillo, en: 0.5)].fijos, ve: "Tapa de 8 centímetros. Mesa de 120 centímetros."),
                Frase("…y el compás se abre según el ~radio~: 4 cm para esa tapa.", juntar([.rueda(Lugar(171, 292), 74)], [.seg(Lugar(171, 292), Lugar(245, 292), .rosa, grosor: 7, en: 0.6), .bola(Lugar(171, 292), r: 8, en: 0.5), .texto("4 cm", 206, 278, 26, .rosa, en: 0.9)]), ve: "Un círculo con radio de 4 centímetros."),
            ]),
            Paso(frases: [
                Frase("¿Cuál raya es un *radio*? Tócala.", [Trazo.rueda(Lugar(171, 196), 116), .bola(Lugar(171, 196), r: 9), .seg(Lugar(171, 196).a(116, 90), Lugar(171, 196), grosor: 6, en: 0.6), .seg(Lugar(171, 196).a(116, 190), Lugar(171, 196).a(116, 10), grosor: 6, en: 0.8), .seg(Lugar(171, 196).a(116, 220), Lugar(171, 196).a(116, 320), grosor: 6, en: 1)], ve: "Un círculo con tres rayas: una del centro a la orilla, otra que lo cruza por el centro y otra que lo cruza más abajo."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(171, 48), (308, 172), (171, 298)], correcto: 0, marca: "sí", bien: "¡Eso! Sale del centro y llega a la orilla.", casi: "Casi. El radio empieza en el centro y ahí en la orilla termina.")),
            Paso(voz: .estela, frases: [
                Frase("Si va de orilla a orilla, ¿ya es un diámetro?", [.rueda(cA, 104), .bola(cA, r: 9, en: 0.6), .seg(cA.a(104, 215), cA.a(104, 325), .rosa, grosor: 7, en: 0.8), .texto("¿diámetro?", 171, 330, 46, .rosa, en: 1.2)], ve: "Una raya va de orilla a orilla, pero lejos del centro."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No: esta *no pasa por el centro*. Se queda corta.", [Trazo.rueda(cA, 104), .bola(cA, r: 9), .seg(cA.a(104, 215), cA.a(104, 325), .rosa, grosor: 7, en: 0.5)].fijos, ve: "La raya rosa es más corta que el círculo de ancho."),
                Frase("El diámetro es *la raya más larga* que cabe adentro.", [.seg(cA.a(104, 180), cA.a(104, 0), .amarillo, grosor: 7), .texto("la más larga", 171, 330, 46, .amarillo, en: 0.5)], ve: "El diámetro, en amarillo, es más largo."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cómo se llama la raya amarilla?", tipo: .mira(Lamina([.rueda(cL, 62), .bola(cL, r: 6), .seg(cL, cL.a(62, 35), .amarillo, grosor: 6)], ve: "Un círculo. Una raya amarilla va del centro a la orilla."), .elegir(["Radio", "Diámetro", "Circunferencia"], correcta: 0)),
                      guia: "Mira dónde empieza y dónde termina.", casi: "Casi. Sale del centro, no de la orilla.", bien: "Del centro a la orilla: es un radio."),
            Ejercicio(instruccion: "Pasa de radio a diámetro y al revés", tipo: .escribir([Cuenta("Radio 6: diámetro", 12), Cuenta("Diámetro 14: radio", 7), Cuenta("Radio 15: diámetro", 30)]),
                      guia: "El diámetro son dos radios.", casi: "Casi. ¿Te piden el doble o la mitad?", bien: "El doble para el diámetro; la mitad para el radio."),
            Ejercicio(instruccion: "Vas a pegar encaje en la orilla de un mantel", tipo: .elegir(["Va en la circunferencia", "Va en el radio", "Va en el centro"], correcta: 0),
                      guia: "¿Cómo se llama la orilla de un círculo?", casi: "Casi. Busca el nombre de toda la orilla.", bien: "La circunferencia es la orilla completa."),
            Ejercicio(instruccion: "¿Cuánto mide el diámetro?", tipo: .mira(Lamina([.rueda(cL, 62), .bola(cL, r: 6), .seg(cL, cL.a(62, 0), .rosa, grosor: 6), .texto("9 cm", 198, 66, 24, .rosa)], ve: "Un círculo. Su radio mide 9 centímetros."), .escribir([Cuenta("Diámetro:", 18, " cm")])),
                      guia: "La raya rosa llega solo a la mitad.", casi: "Casi. El diámetro cruza todo el círculo.", bien: "2 × 9 = 18 cm de lado a lado."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Un plato mide 20 cm de lado a lado. Su radio es 40 cm.", dibujo: nil, error: "Sacó el doble, no la mitad", otras: ["Midió la orilla", "20 cm ya era el radio"],
                arregla: "¿Cuánto mide su radio?", .escribir([Cuenta("20 ÷ 2 =", 10, " cm")]), guia: "De lado a lado es el diámetro.")),
                      guia: "¿Puede el radio ser más largo que el plato?", casi: "Casi. De lado a lado es el diámetro. ¿Y el radio?", bien: "¡Listo! El radio es la mitad: 10 cm."),
        ],
        apunte: Apunte(
            trazos: [.rueda(Lugar(86, 69), 56), .bola(Lugar(86, 69), r: 6), .seg(Lugar(30, 69), Lugar(142, 69), .amarillo, grosor: 6), .seg(Lugar(86, 69), Lugar(86, 69).a(56, 60), .rosa, grosor: 6), .texto("radio: 4", 244, 56, 30, .rosa), .texto("diámetro: 8", 244, 100, 30, .amarillo)],
            descripcion: "Un círculo con su radio de 4 y su diámetro de 8.",
            ideas: [.init(titulo: "Diámetro = 2 × radio.", detalle: "Radio 4: diámetro 8"), .init(titulo: "La orilla se llama circunferencia.", detalle: "Con lo de adentro, es el círculo")],
            errorComun: "Confundir el radio con el diámetro."),
        sigue: "Sigue: las otras rectas del círculo.")

    static let lasRectasDelCirculo = Leccion(
        titulo: "Las rectas del círculo",
        saludo: "Tu bici toca el piso en un puntito. ¿Sabes cómo se llama eso?",
        promesa: "Vas a reconocer tangentes, secantes, cuerdas y arcos.",
        idea: "La tangente toca al círculo en un solo punto.",
        pasos: [
            Paso(frases: [
                Frase("La rueda toca el piso *en un solo punto*.", [Trazo.rueda(cB, 90), .seg(Lugar(16, 230), Lugar(326, 230), grosor: 6, en: 0.7), .bola(Lugar(171, 230), .amarillo, r: 11, en: 1.1)].fijos, ve: "Un círculo sobre una línea. Se tocan en un punto."),
                Frase("Esa recta se llama *tangente*: toca y sigue de largo.", [.texto("tangente", 171, 310, 56, .amarillo)], ve: "Tangente."),
            ]),
            Paso(frases: [
                Frase("Si la recta entra, *corta la orilla dos veces*.", [Trazo.rueda(cB, 90), .seg(Lugar(16, 190), Lugar(326, 190), .rosa, grosor: 6, en: 0.7), .bola(cB.a(90, 213.7), .rosa, r: 10, en: 1.1), .bola(cB.a(90, 326.3), .rosa, r: 10, en: 1.3)].fijos, ve: "La recta cruza el círculo y corta su orilla en dos puntos."),
                Frase("Esa es una ~secante~: entra por un lado y sale por el otro.", [.texto("secante", 171, 310, 56, .rosa)], ve: "Secante."),
            ]),
            Paso(frases: [
                Frase("El pedazo que queda *adentro* se llama cuerda.", [Trazo.rueda(cB, 90), .seg(cB.a(90, 213.7), cB.a(90, 326.3), .amarillo, grosor: 8, en: 0.7), .texto("cuerda", 171, 292, 50, .amarillo, en: 1)].fijos, ve: "Una raya de orilla a orilla, sin salirse: es una cuerda."),
                Frase("El pedazo de *orilla* entre los dos puntos es un ~arco~.", [Trazo.arco(cB, 90, 213.7, 326.3, .rosa, grosor: 9), .texto("arco", 171, 350, 50, .rosa, en: 0.4)].fijos, ve: "El pedazo de orilla que está debajo de la cuerda es un arco."),
                Frase("Se llaman así por el arco de flechas: *una cuerda y un arco*.", [.flecha(171, 84, 171, 246, .gis)], ve: "Una flecha se apoya en la cuerda y pasa por el arco."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es la cuerda *más larga*? La que pasa por el centro.", [Trazo.rueda(cB, 90), .seg(cB.a(90, 230), cB.a(90, 310), .tenue, grosor: 6, en: 0.5), .seg(cB.a(90, 205), cB.a(90, 335), .tenue, grosor: 6, en: 0.7), .seg(cB.a(90, 180), cB.a(90, 0), .amarillo, grosor: 8, en: 1), .bola(cB, r: 8, en: 1.3)].fijos, ve: "Varias cuerdas. La que pasa por el centro es la más larga."),
                Frase("Esa ya la conoces: ~es el diámetro~.", [.texto("diámetro", 171, 310, 54, .rosa)], ve: "El diámetro."),
            ]),
            Paso(frases: [
                Frase("Traza el radio hasta *donde toca la tangente*.", [Trazo.rueda(cB, 90), .seg(Lugar(16, 230), Lugar(326, 230), grosor: 6, en: 0.5), .bola(cB, r: 8, en: 0.7), .seg(cB, Lugar(171, 230), .rosa, grosor: 7, en: 0.9)].fijos, ve: "Un radio va del centro al punto donde toca la tangente."),
                Frase("Siempre hacen una esquina de *90°*.", [Trazo.cuadrito(Lugar(171, 230), 28), .texto("90°", 284, 214, 36, .amarillo, en: 0.3)].fijos, ve: "El radio y la tangente forman un ángulo recto."),
                Frase("¿Por qué? Es ~el camino más corto~ del centro al piso.", [.texto("lo más corto: derechito", 171, 320, 28, .rosa)], ve: "El camino más corto va derechito, a 90 grados."),
            ]),
            Paso(frases: [
                Frase("¿Cuál recta es *tangente*? Tócala.", [Trazo.rueda(Lugar(171, 200), 80), .seg(Lugar(44, 60), Lugar(44, 340), grosor: 6, en: 0.5), .seg(Lugar(251, 60), Lugar(251, 340), grosor: 6, en: 0.7), .seg(Lugar(146, 60), Lugar(146, 340), grosor: 6, en: 0.9)], ve: "Un círculo y tres rectas paradas: una lejos, otra que lo cruza y otra que apenas lo toca."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(44, 366), (146, 366), (251, 366)], correcto: 2, marca: "sí", bien: "¡Eso! Apenas lo toca, en un punto.", casi: "Casi. Busca la que toca la orilla una sola vez.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si la recta ni siquiera toca al círculo?", [.rueda(Lugar(171, 130), 80), .seg(Lugar(16, 270), Lugar(326, 270), .rosa, grosor: 6, en: 0.7), .texto("¿y esta?", 171, 340, 44, .rosa, en: 1)], ve: "Un círculo y una recta que pasa lejos."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Es *exterior*: pasa por fuera.", [Trazo.texto("exterior", 120, 100, 44), .texto("0 puntos", 262, 100, 32, en: 0.3)].fijos, ve: "Exterior: 0 puntos."),
                Frase("Cuenta los puntos que toca y *nunca te confundes*.", [.texto("tangente", 120, 190, 44, .amarillo), .texto("1 punto", 262, 190, 32, .amarillo, en: 0.3), .texto("secante", 120, 280, 44, .rosa, en: 0.7), .texto("2 puntos", 262, 280, 32, .rosa, en: 1)], ve: "Tangente: 1 punto. Secante: 2 puntos."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Qué recta es la rosa?", tipo: .mira(Lamina([.rueda(cL, 58), .seg(Lugar(48, 118), Lugar(286, 44), .rosa, grosor: 6)], ve: "Una recta cruza un círculo y corta su orilla en dos puntos."), .elegir(["Tangente", "Secante", "Exterior"], correcta: 1)),
                      guia: "Cuenta en cuántos puntos toca la orilla.", casi: "Casi. Entra y sale: ¿cuántos puntos son?", bien: "2 puntos: es una secante."),
            Ejercicio(instruccion: "¿Cómo se llama lo amarillo?", tipo: .mira(Lamina([.rueda(cL, 62), .seg(cL.a(62, 160), cL.a(62, 50), .amarillo, grosor: 7), .bola(cL, r: 6)], ve: "Una raya amarilla va de orilla a orilla dentro del círculo, sin pasar por el centro."), .elegir(["Un radio", "Un arco", "Una cuerda"], correcta: 2)),
                      guia: "Va de orilla a orilla y no se sale.", casi: "Casi. Es una raya derecha y no llega al centro.", bien: "De orilla a orilla: una cuerda."),
            Ejercicio(instruccion: "Una llanta rueda por la calle. La calle es…", tipo: .elegir(["Tangente a la llanta", "Secante a la llanta", "Una cuerda de la llanta"], correcta: 0),
                      guia: "¿En cuántos puntos toca la llanta al piso?", casi: "Casi. La calle no entra en la llanta.", bien: "La toca en un punto: es su tangente."),
            Ejercicio(instruccion: "La recta es tangente. ¿Cuánto mide el ángulo?", tipo: .mira(Lamina([.rueda(Lugar(167, 66), 54), .seg(Lugar(40, 120), Lugar(294, 120), grosor: 6), .bola(Lugar(167, 66), r: 6), .seg(Lugar(167, 66), Lugar(167, 120), .rosa, grosor: 6), .abre(Lugar(167, 120), 24, 90, .amarillo), .texto("¿?", 244, 106, 26, .amarillo)], ve: "Una recta toca un círculo por abajo. Un radio llega hasta ese punto. El ángulo entre los dos no se sabe."), .escribir([Cuenta("Ángulo:", 90, "°")])),
                      guia: "El radio cae derechito sobre la tangente.", casi: "Casi. Es una esquina recta.", bien: "Radio y tangente siempre hacen 90°."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Mi recta corta la orilla en 2 puntos. Es tangente.", dibujo: nil, error: "Con 2 puntos es secante", otras: ["Con 2 puntos es exterior", "Con 2 puntos es un radio"],
                arregla: "¿En cuántos puntos toca cada una?", .escribir([Cuenta("Tangente:", 1), Cuenta("Secante:", 2), Cuenta("Exterior:", 0)]), guia: "Una apenas toca, otra cruza y otra pasa lejos.")),
                      guia: "La tangente apenas toca. ¿La de Estela también?", casi: "Casi. Si corta dos veces, entra y sale.", bien: "¡Listo! 1 tangente, 2 secante y 0 exterior."),
        ],
        apunte: Apunte(
            trazos: [.rueda(Lugar(104, 72), 44), .seg(Lugar(16, 116), Lugar(192, 116), .amarillo, grosor: 5), .seg(Lugar(16, 58), Lugar(192, 58), .rosa, grosor: 5), .seg(Lugar(16, 14), Lugar(192, 14), grosor: 4), .texto("exterior: 0", 264, 24, 25), .texto("secante: 2", 264, 68, 25, .rosa), .texto("tangente: 1", 264, 124, 25, .amarillo)],
            descripcion: "Un círculo y tres rectas. La exterior no lo toca, la secante lo corta en 2 puntos y la tangente lo toca en 1.",
            ideas: [.init(titulo: "Cuenta los puntos que toca la recta.", detalle: "1 tangente · 2 secante · 0 exterior"), .init(titulo: "La tangente y su radio hacen 90°.", detalle: "Es el camino más corto del centro a ella")],
            errorComun: "Decir que el diámetro no es una cuerda. ¡Es la más larga!"),
        sigue: "Sigue: traza el círculo que tú quieras.")

    static let trazaTuCirculo = Leccion(
        titulo: "Traza tu círculo",
        saludo: "Hoy el compás hace lo que tú le pidas.",
        promesa: "Vas a trazar un círculo del tamaño exacto y a hallar un centro perdido.",
        idea: "Abre el compás lo que mide el radio.",
        pasos: [
            Paso(frases: [
                Frase("Quieres una tapa de *6 cm de diámetro*. ¿Cuánto lo abres?", juntar(Trazo.compas(Lugar(110, 230), Lugar(232, 230), alto: 150), [.texto("diámetro: 6 cm", 171, 50, 38, .amarillo, en: 0.6)]).fijos, ve: "Un compás abierto. El diámetro que quieres es de 6 centímetros."),
                Frase("El compás va del centro a la orilla: ~eso es el radio~.", [Trazo.linea("M110 246H232", .rosa, grosor: 6), .texto("radio", 171, 284, 34, .rosa, en: 0.3)].fijos, ve: "Entre las dos puntas del compás hay un radio."),
                Frase("6 ÷ 2 = 3. *Ábrelo 3 cm*.", [.texto("6 ÷ 2 = 3 cm", 171, 368, 50, .rosa)], ve: "6 entre 2 es igual a 3 centímetros."),
            ]),
            Paso(frases: [
                Frase("Mide los 3 cm *con la regla* y no lo muevas.", juntar([Trazo.linea("M60 110h232v40h-232zM74 110v16M108 110v10M142 110v10M176 110v16M210 110v10M244 110v10M278 110v16")], Trazo.compas(Lugar(74, 108), Lugar(176, 108), alto: 66, en: 0.6), [.texto("3 cm", 125, 194, 32, .rosa, en: 1.2)]), ve: "El compás se abre sobre una regla, del cero al 3."),
                Frase("Clava, *da la vuelta* y ya tienes tu tapa.", [.rueda(Lugar(171, 304), 78, .amarillo, grosor: 6), .bola(Lugar(171, 304), r: 8), .seg(Lugar(171, 304), Lugar(249, 304), .rosa, grosor: 6, en: 0.7), .texto("3 cm", 208, 292, 24, .rosa, en: 0.9)], ve: "Un círculo con radio de 3 centímetros."),
            ]),
            Paso(frases: [
                Frase("¿Y si solo tienes *el diámetro dibujado*?", [Trazo.seg(tA, tB, .amarillo, grosor: 7), .bola(tA, r: 8, en: 0.4), .bola(tB, r: 8, en: 0.4), .letra("A", tA, -20, 12, .gis, 34, en: 0.5), .letra("B", tB, 20, 12, .gis, 34, en: 0.5)].fijos, ve: "Una raya de A a B."),
                Frase("El centro está justo a la mitad. ~¡La mediatriz!~", [Trazo.arco(tA, 116, -58, 58, .gis, grosor: 3.5), .arco(tB, 116, 122, 238, .gis, grosor: 3.5, en: 0.4), .seg(Lugar(171, 84), Lugar(171, 316), .rosa, grosor: 5, en: 0.9), .bola(Lugar(171, 200), .rosa, r: 10, en: 1.3)].fijos, ve: "Con dos arcos iguales y la regla sale la mediatriz. Corta la raya a la mitad."),
                Frase("Clava ahí, abre hasta A *y da la vuelta*.", [.rueda(Lugar(171, 200), 85, .amarillo, grosor: 6)], ve: "Un círculo que pasa por A y por B."),
            ]),
            Paso(frases: [
                Frase("¿Y un círculo de *3 metros*? No hay compás tan grande.", [Trazo.rueda(cA, 104), .bola(cA, .rosa, r: 10, en: 0.7), .seg(cA, cA.a(104, 30), .rosa, grosor: 6, en: 0.9)].fijos, ve: "Un círculo grande. Del centro a la orilla va un hilo."),
                Frase("Pero hay ~un clavo y un hilo~: el hilo es el radio.", [.texto("clavo + hilo", 171, 330, 46, .rosa)], ve: "Un clavo y un hilo."),
                Frase("Así se trazan *fuentes, glorietas y canchas*.", [.texto("fuentes · glorietas · canchas", 171, 384, 24, .amarillo)], ve: "Fuentes, glorietas y canchas."),
            ]),
            Paso(frases: [
                Frase("Para un círculo de *10 cm de diámetro*, ¿cuánto abres? Tócalo.", juntar([.texto("diámetro: 10 cm", 171, 84, 40, .amarillo)], Trazo.opciones(["10 cm", "5 cm", "20 cm"])), ve: "Diámetro de 10 centímetros. Las opciones son 10, 5 y 20 centímetros."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesCirculo, correcto: 1, marca: "sí", bien: "¡Eso! La mitad: el radio mide 5 cm.", casi: "Casi. El compás se abre lo que mide el radio.")),
            Paso(voz: .estela, frases: [
                Frase("Dibujé el mío con un vaso. ¿Dónde quedó el centro?", [.rueda(cO, 104, en: 0.2), .texto("¿?", cO.x, cO.y + 16, 50, .rosa, en: 0.9)], ve: "Un círculo sin su centro."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Traza *una cuerda* y su mediatriz: pasa por el centro.", [Trazo.rueda(cO, 104), .seg(cO.a(104, 200), cO.a(104, 280), .amarillo, grosor: 6, en: 0.6), .seg(cO.a(150, 240), cO.a(150, 60), .tenue, grosor: 5, en: 1)].fijos, ve: "Una cuerda amarilla y su mediatriz, que cruza todo el círculo."),
                Frase("Con ~otra cuerda~, las dos mediatrices se cruzan.", [Trazo.seg(cO.a(104, 350), cO.a(104, 280), .rosa, grosor: 6), .seg(cO.a(150, 315), cO.a(150, 135), .tenue, grosor: 5, en: 0.4)].fijos, ve: "Otra cuerda, en rosa, y su mediatriz."),
                Frase("*Ahí está el centro*: igual de lejos de toda la orilla.", [.bola(cO, .amarillo, r: 12), .texto("¡el centro!", 171, 384, 38, .amarillo, en: 0.3)], ve: "En el cruce está el centro."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "AB es el diámetro y O, el centro. Traza", tipo: .construir(.conDiametro(Lugar(85, 160), Lugar(265, 130), centro: true, guias: ["Pon el dedo en O y jala hasta A."])),
                      guia: "Pon el dedo en O y jala hasta A.", casi: "Casi. Clava en O: es el centro.", bien: "Pasa por A y por B: AB es su diámetro."),
            Ejercicio(instruccion: "Tienes el diámetro. ¿Cuánto abres el compás?", tipo: .escribir([Cuenta("Para 8 cm:", 4, " cm"), Cuenta("Para 22 cm:", 11, " cm"), Cuenta("Para 30 cm:", 15, " cm")]),
                      guia: "El compás se abre lo que mide el radio.", casi: "Casi. Es la mitad del diámetro.", bien: "4, 11 y 15: puros radios."),
            Ejercicio(instruccion: "AB es el diámetro. Halla el centro y traza", tipo: .construir(.conDiametro(Lugar(100, 160), Lugar(250, 140), centro: false, guias: ["Desde A, jala hasta pasar la mitad.", "Misma abertura: toca B.", "Une los dos cruces con la regla.", "Clava en la mitad y jala hasta A."])),
                      guia: "Primero la mediatriz: te da la mitad.", casi: "Casi. El centro está a la mitad de AB.", bien: "Hallaste el centro sin medir. ¡Qué fino!"),
            Ejercicio(instruccion: "Se borró el centro del círculo. ¿Qué trazas?", tipo: .elegir(["Una tangente", "Mediatrices de 2 cuerdas", "Un arco más grande"], correcta: 1),
                      guia: "Busca un punto igual de lejos de toda la orilla.", casi: "Casi. ¿Qué recta de una cuerda pasa por el centro?", bien: "Donde se cruzan, ahí está el centro."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Quería 12 cm de diámetro y abrí el compás 12 cm.", dibujo: nil, error: "Abrió el diámetro, no el radio", otras: ["Debió abrirlo 24 cm", "Clavó fuera del centro"],
                arregla: "¿Cuánto debió abrirlo?", .escribir([Cuenta("12 ÷ 2 =", 6, " cm")]), guia: "Del centro a la orilla hay un radio.")),
                      guia: "Su círculo salió el doble de ancho. ¿Por qué?", casi: "Casi. El compás guarda la distancia del centro a la orilla.", bien: "¡Listo! Con 6 cm sale el de 12 de ancho."),
        ],
        apunte: Apunte(
            trazos: juntar([.rueda(Lugar(82, 69), 54, .amarillo), .bola(Lugar(82, 69), r: 6), .seg(Lugar(82, 69), Lugar(136, 69), .rosa, grosor: 6)], [.texto("diámetro: 6", 238, 52, 30, .amarillo), .texto("abro 6 ÷ 2 = 3", 238, 100, 27, .rosa)]),
            descripcion: "Un círculo con su radio. Si el diámetro es 6, el compás se abre 3.",
            ideas: [.init(titulo: "El compás se abre lo que mide el radio.", detalle: "Diámetro 6: ábrelo 3"), .init(titulo: "¿Centro perdido? Dos mediatrices.", detalle: "Las de dos cuerdas se cruzan en el centro")],
            errorComun: "Abrir el compás lo que mide el diámetro."),
        sigue: "Sigue: ¿cuánto listón rodea una figura?")

    /// Lugares para tocar junto a `Trazo.opciones`.
    static let opcionesCirculo: [(x: Double, y: Double)] = [(84, 155), (84, 245), (84, 335)]

    private static let cA = Lugar(171, 150), cB = Lugar(171, 140), cO = Lugar(171, 190), cL = Lugar(167, 75), tA = Lugar(86, 200), tB = Lugar(256, 200)
}
