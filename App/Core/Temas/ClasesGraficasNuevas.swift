import Foundation

// Gráficas y rectas: las clases que se agregaron para no dar nada por sabido.
extension Leccion {
    static let elMapaCompleto = Leccion(
        titulo: "El mapa completo",
        saludo: "El mapa no termina en el cero. ¡Hay mucho más!",
        promesa: "Vas a encontrar puntos con números negativos.",
        idea: "Negativos: a la izquierda y hacia abajo.",
        pasos: [
            Paso(frases: [
                Frase("Antes del cero también hay mapa: *a la izquierda*…", juntar(plano.trazos(cadaY: 1), [plano.flecha((0, 0), (-3, 0), en: 1.1)]).fijos, ve: "Los ejes se cruzan en el centro. Una flecha va hacia la izquierda, a los negativos."),
                Frase("…y ~hacia abajo~.", [plano.flecha((0, 0), (0, -3), .rosa)], ve: "Otra flecha va hacia abajo."),
            ]),
            Paso(frases: [
                Frase("Busco el (−2, 3). El −2 es *2 a la izquierda*…", juntar(plano.trazos(cadaY: 1).fijos, [plano.flecha((0, 0), (-2, 0), en: 1.1)]), ve: "Una flecha va 2 a la izquierda."),
                Frase("…y el 3, ~3 hacia arriba~.", [plano.flecha((-2, 0), (-2, 2.7), .rosa), plano.punto(-2, 3, .rosa, r: 12, en: 0.6)], ve: "Otra flecha sube 3 y llega a un punto."),
            ]),
            Paso(frases: [
                Frase("El (−2, −3) *empieza igual*: 2 a la izquierda…", juntar(plano.trazos(cadaY: 1).fijos, [plano.flecha((0, 0), (-2, 0), en: 1.1)]), ve: "Una flecha va 2 a la izquierda."),
                Frase("…pero luego ~baja 3~.", [plano.flecha((-2, 0), (-2, -2.7), .rosa), plano.punto(-2, -3, .rosa, r: 12, en: 0.6)], ve: "Otra flecha baja 3 y llega a un punto."),
            ]),
            Paso(frases: [
                Frase("Si hay un cero, *hacia ese lado no te mueves*.", juntar(plano.trazos(cadaY: 1).fijos, [plano.punto(0, -2, r: 12, en: 1), .texto("(0, -2)", 246, 306, 38, .amarillo, en: 1.3)]), ve: "Un punto justo abajo del centro: 0 coma −2."),
                Frase("El (−3, 0) está ~sobre la raya acostada~.", [plano.punto(-3, 0, .rosa, r: 12), .texto("(-3, 0)", 70, 172, 38, .rosa, en: 0.4)], ve: "Un punto a la izquierda, sobre el eje: −3 coma 0."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es el *(2, −3)*? Tócalo.", plano.trazos(cadaY: 1), ve: "Los ejes con tres lugares para tocar: −3 y 2, 2 y −3, y −2 y 3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [plano.en(-3, 2), plano.en(2, -3), plano.en(-2, 3)], correcto: 1, marca: "sí",
                              bien: "¡Eso! 2 a la derecha y 3 hacia abajo.", casi: "Casi. El 2 no lleva menos: va a la derecha.")),
            Paso(voz: .estela, frases: [
                Frase("(−3, 2) y (3, −2) tienen los mismos números. ¿Son el mismo?", [.texto("(-3, 2)", 171, 160, 72), .texto("(3, -2)", 171, 280, 72, .rosa, en: 0.5)], ve: "−3 coma 2 y 3 coma −2."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("El *(−3, 2)* está a la izquierda y arriba.", juntar(plano.trazos(cadaY: 1).fijos, [plano.punto(-3, 2, r: 12, en: 1)]), ve: "Un punto a la izquierda y arriba."),
                Frase("El ~(3, −2)~, ¡del otro lado del mapa!", [plano.punto(3, -2, .rosa, r: 12)], ve: "Otro punto a la derecha y abajo."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Toca el punto (−3, 2)", tipo: .plano(Plano(rango: Plano.completo, puntos: [Punto(-3, 2)])),
                      guia: "El −3 va hacia la izquierda.", casi: "Casi. Desde el cero: 3 a la izquierda y 2 arriba.", bien: "3 a la izquierda y 2 arriba."),
            Ejercicio(instruccion: "Estoy 4 a la izquierda y 1 abajo. ¿Dónde?", tipo: .elegir(["(4, −1)", "(−1, −4)", "(−4, −1)"], correcta: 2),
                      guia: "Izquierda y abajo llevan signo menos.", casi: "Casi. Primero se escribe el de los lados.", bien: "Izquierda −4, abajo −1."),
            Ejercicio(instruccion: "Toca el (2, −4) y el (−4, 2)", tipo: .plano(Plano(rango: Plano.completo, puntos: [Punto(2, -4), Punto(-4, 2)])),
                      guia: "El primero es de lado; el segundo, arriba o abajo.", casi: "Casi. Fíjate cuál de los dos lleva el menos.", bien: "Uno abajo a la derecha y otro arriba a la izquierda."),
            Ejercicio(instruccion: "¿Dónde está el (0, −3)?", tipo: .elegir(["Justo abajo del cero", "A la izquierda del cero", "Justo arriba del cero"], correcta: 0),
                      guia: "El 0 dice que hacia los lados no te mueves.", casi: "Casi. El −3 es el segundo número: arriba o abajo.", bien: "Nada hacia los lados y 3 hacia abajo."),
            Ejercicio(instruccion: "Toca (0, −4), (−2, −1) y (4, 0)", tipo: .plano(Plano(rango: Plano.completo, puntos: [Punto(0, -4), Punto(-2, -1), Punto(4, 0)])),
                      guia: "Uno por uno: primero de lado, luego arriba o abajo.", casi: "Casi. Fíjate en los signos y en el orden.", bien: "¡Listo! Ya encuentras cualquier punto."),
        ],
        apunte: Apunte(
            trazos: juntar(notas.trazos(numeros: false), [notas.flecha((0, 0), (-2, 0)), notas.flecha((-2, 0), (-2, -1.6), .rosa), notas.punto(-2, -2, .rosa, r: 7), .texto("(-2, -2)", 248, 54, 40), .texto("izquierda", 206, 106, 24, .amarillo), .texto("abajo", 294, 106, 24, .rosa)]),
            descripcion: "El punto −2 coma −2: 2 a la izquierda y 2 hacia abajo.",
            ideas: [.init(titulo: "Los negativos, izquierda y abajo.", detalle: "(−2, −3): 2 a la izquierda y 3 abajo"), .init(titulo: "El cero: hacia ese lado no te mueves.", detalle: "(0, −3): solo 3 hacia abajo")],
            errorComun: "Ponerle el menos al número que no es."),
        sigue: "Sigue: convertir una tabla en un dibujo.")

    static let dosLetras = Leccion(
        titulo: "Dos letras: 𝒙 y y",
        saludo: "¿Por qué ahora hay dos letras? Hoy lo vas a entender.",
        promesa: "Vas a escribir la regla de una recta con 𝒙 y con y.",
        idea: "Tú escoges la 𝒙, y la regla te da la y.",
        pasos: [
            Paso(frases: [
                Frase("Caen 2 litros por minuto. *Los litros son 2 veces los minutos*.", [.texto("litros", 171, 100, 54, .amarillo), .texto("= 2 veces", 171, 180, 50, en: 0.5), .texto("los minutos", 171, 256, 50, en: 0.9)], ve: "Litros = 2 veces los minutos."),
            ]),
            Paso(frases: [
                Frase("Son *dos cantidades que cambian*, y cada una lleva su letra.", [.texto("minutos", 110, 120, 48, .amarillo), .texto("𝒙", 270, 122, 64, .amarillo, en: 0.6), .texto("litros", 110, 220, 48, .rosa, en: 0.9), .texto("y", 270, 222, 64, .rosa, en: 1.4)], ve: "Minutos: x. Litros: y."),
                Frase("La regla queda ~más corta~.", [.texto("y = 2𝒙", 171, 350, 84, .rosa)], ve: "y = 2x."),
            ]),
            Paso(frases: [
                Frase("Tú escoges *la 𝒙*. Por ejemplo, 3 minutos.", [Trazo.texto("y = 2𝒙", 171, 100, 64).comoFijo, .texto("𝒙 = 3", 171, 190, 60, .amarillo, en: 0.6)], ve: "y = 2x. x = 3."),
                Frase("Y la regla te da ~la y~: 2 por 3, 6 litros.", [.texto("y = 2(3) = 6", 171, 310, 54, .rosa)], ve: "y = 2 por 3 = 6."),
            ]),
            Paso(frases: [
                Frase("Esa pareja es *un punto de la recta*: el (3, 6).", juntar(ejes.trazos().fijos, [ejes.recta((0, 0), (4.6, 9.2), .gis, en: 0.8).comoFijo, ejes.punto(3, 6, r: 13, en: 1.5), .texto("(3, 6)", 250, 226, 38, .amarillo, en: 1.7)]), ve: "La recta y = 2x con el punto 3 coma 6."),
            ]),
            Paso(frases: [
                Frase("Se parece a las listas, donde *la n era el lugar*.", [.texto("lista: 2n", 171, 120, 56, .amarillo)], ve: "Lista: 2n."),
                Frase("Pero la 𝒙 ~sí puede llevar punto~: 1.5 minutos existen.", [.texto("y = 2𝒙", 171, 240, 60, .rosa), .texto("𝒙 = 1.5, y = 3", 171, 330, 48, .rosa, en: 0.6)], ve: "y = 2x. x = 1.5, y = 3."),
            ]),
            Paso(frases: [
                Frase("En *y = 3𝒙*, si 𝒙 = 2, ¿cuánto vale y? Tócalo.", juntar([.texto("y = 3𝒙", 171, 78, 58, .amarillo)], opciones(["5", "6", "32"])), ve: "y = 3x. Abajo, 5, 6 y 32."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(230, 162), (230, 246), (230, 330)], correcto: 1, marca: "y",
                              bien: "¡Eso! 3 por 2 son 6.", casi: "Casi. 3𝒙 es 3 por lo que vale 𝒙.")),
            Paso(voz: .estela, frases: [
                Frase("En las ecuaciones la 𝒙 valía un número. ¿Aquí cuánto vale?", [.texto("y = 2𝒙", 171, 170, 76), .texto("𝒙 = ¿?", 171, 290, 76, .rosa, en: 0.5)], ve: "y = 2x. x = un signo de interrogación."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Aquí la 𝒙 *puede ser cualquiera*…", juntar([.texto("𝒙", 50, 130, 48, .amarillo)], fila([1, 2, 3, 4], y: 130, .amarillo)), ve: "x: 1, 2, 3 y 4."),
                Frase("…y para cada 𝒙 ~hay una y~. Por eso sale una recta.", juntar([.texto("y", 50, 230, 48, .rosa)], fila([2, 4, 6, 8], y: 230, .rosa)), ve: "y: 2, 4, 6 y 8."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "En y = 3𝒙, ¿cuánto vale y?", tipo: .escribir([Cuenta("Si 𝒙 = 2, y =", 6), Cuenta("Si 𝒙 = 4, y =", 12), Cuenta("Si 𝒙 = 0, y =", 0)]),
                      guia: "Cambia la 𝒙 por su número.", casi: "Casi. 3𝒙 es 3 por lo que vale 𝒙.", bien: "6, 12 y 0."),
            Ejercicio(instruccion: "Toca los puntos de y = 𝒙", tipo: .plano(Plano(puntos: [Punto(0, 0), Punto(2, 2), Punto(5, 5), Punto(7, 7)], tabla: true)),
                      guia: "Aquí los dos números son iguales.", casi: "Casi. Mira la tabla: 𝒙 y y valen lo mismo.", bien: "También es una recta, y pasa por el cero."),
            Ejercicio(instruccion: "Cada taco cuesta $15. ¿Cuál es la regla?", tipo: .elegir(["y = 𝒙 + 15", "y = 15𝒙", "y = 15"], correcta: 1),
                      guia: "𝒙 son los tacos; y, lo que pagas.", casi: "Casi. Con 2 tacos pagas 2 veces 15.", bien: "y = 15𝒙: 15 por cada taco."),
            Ejercicio(instruccion: "¿Qué punto está en y = 2𝒙?", tipo: .elegir(["(3, 5)", "(6, 3)", "(4, 8)"], correcta: 2),
                      guia: "El segundo número debe ser el doble del primero.", casi: "Casi. ¿El segundo es el doble del primero?", bien: "8 es el doble de 4."),
            Ejercicio(instruccion: "Con y = 15𝒙, ¿cuánto pagas?", tipo: .escribir([Cuenta("2 tacos: $", 30), Cuenta("4 tacos: $", 60), Cuenta("10 tacos: $", 150)]),
                      guia: "Los tacos son la 𝒙.", casi: "Casi. Multiplica 15 por los tacos.", bien: "¡Listo! Una regla para cualquier pedido."),
        ],
        apunte: Apunte(
            trazos: [.texto("y = 2𝒙", 92, 64, 50, .amarillo), .texto("𝒙 = 3", 72, 118, 30), .flecha(116, 108, 146, 108, .gis), .texto("y = 6", 192, 118, 30, .rosa), .texto("(3, 6)", 278, 76, 38)],
            descripcion: "y = 2x. Si x = 3, y = 6: el punto 3 coma 6.",
            ideas: [.init(titulo: "Tú escoges 𝒙; la regla te da y.", detalle: "y = 2𝒙: si 𝒙 = 3, y = 6"), .init(titulo: "Cada pareja es un punto.", detalle: "𝒙 = 3, y = 6: el (3, 6)")],
            errorComun: "Creer que aquí la 𝒙 vale un solo número."),
        sigue: "Sigue: leer lo que cuenta una gráfica.")

    static let leerUnaGrafica = Leccion(
        titulo: "Leer una gráfica",
        saludo: "Una gráfica cuenta una historia. ¡Vamos a leerla!",
        promesa: "Vas a contestar preguntas mirando una gráfica.",
        idea: "Busca abajo, sube a la línea y lee a un lado.",
        pasos: [
            Paso(frases: [
                Frase("Estela fue a la tienda. Abajo van *los minutos*…", juntar(ejes.trazos(), [.texto("minutos", 250, 404, 26, .amarillo, en: 1)]).fijos, ve: "Los ejes. Abajo dice minutos."),
                Frase("…y a un lado, ~las cuadras que lleva~.", [.texto("cuadras", 104, 32, 28, .rosa), ejes.recta((0, 0), (2, 4), en: 0.6, dura: 0.4), ejes.recta((2, 4), (3, 4), en: 1, dura: 0.3), ejes.recta((3, 4), (5, 8), en: 1.3, dura: 0.4)], ve: "Dice cuadras. Una línea sube hasta 2 y 4, sigue acostada hasta 3 y 4, y sube hasta 5 y 8."),
            ]),
            Paso(frases: [
                Frase("¿Cuánto llevaba al minuto 2? *Subo desde el 2* a la línea…", juntar(viaje, [ejes.flecha((2, 0), (2, 3.8), en: 0.6)]), ve: "Una flecha sube del minuto 2 hasta la línea."),
                Frase("…y leo ~a la izquierda: 4 cuadras~.", [ejes.flecha((2, 4), (0.1, 4), .rosa), .texto("4", 178, 210, 40, .rosa, en: 0.4)], ve: "Otra flecha va a la izquierda y llega al 4."),
            ]),
            Paso(frases: [
                Frase("Al revés: ¿cuándo llevaba 8? *Salgo del 8*…", juntar(viaje, [ejes.flecha((0, 8), (4.9, 8), en: 0.6)]), ve: "Una flecha sale del 8 y llega a la línea."),
                Frase("…y ~bajo: en el minuto 5~.", [ejes.flecha((5, 8), (5, 0.1), .rosa)], ve: "Otra flecha baja hasta el minuto 5."),
            ]),
            Paso(frases: [
                Frase("¿Y aquí, *donde va acostada*? Del 2 al 3 no avanzó.", juntar(viaje, [ejes.recta((2, 4), (3, 4), grosor: 9, en: 0.6)]), ve: "El pedazo acostado de la línea, marcado."),
                Frase("Se detuvo. ~¡Se encontró a una amiga!~", [.texto("se detuvo", 236, 262, 38, .rosa)], ve: "Se detuvo."),
            ]),
            Paso(frases: [
                Frase("Otro día fue así. ¿Dónde *se detuvo*? Tócalo.", juntar(ejes.trazos(), [ejes.recta((0, 0), (1, 5), en: 0.6, dura: 0.4), ejes.recta((1, 5), (3, 5), en: 1, dura: 0.4), ejes.recta((3, 5), (5, 8), en: 1.4, dura: 0.4)]), ve: "Una línea sube hasta 1 y 5, sigue acostada hasta 3 y 5, y sube hasta 5 y 8."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [ejes.en(0.5, 2.5), ejes.en(2, 5), ejes.en(4, 6.5)], correcto: 1, marca: "sí",
                              bien: "¡Eso! Ahí pasan los minutos, pero no avanza.", casi: "Casi. Busca el pedazo que va acostado.")),
            Paso(voz: .estela, frases: [
                Frase("Si la línea sube, ¿es que iba de subida por un cerro?", juntar(ejes.trazos(numeros: false), [ejes.recta((0, 0), (5, 8), .rosa, en: 0.7)]), ve: "Una línea que sube."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No es un dibujo del camino: dice *cuántas cuadras lleva*.", [.texto("cuadras", 171, 130, 64, .amarillo), .texto("1, 2, 3, 4…", 171, 210, 56, .amarillo, en: 0.5)], ve: "Cuadras: 1, 2, 3, 4."),
                Frase("Sube porque ~cada vez lleva más~.", [.flecha(171, 380, 171, 270, .rosa)], ve: "Una flecha hacia arriba."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Toca cuántas cuadras lleva al minuto 2", tipo: .plano(Plano(puntos: [Punto(2, 4)], camino: ida, ejes: ["minutos", "cuadras"])),
                      guia: "Busca el 2 abajo y sube hasta la línea.", casi: "Casi. Desde el 2, sube derechito hasta la línea.", bien: "En el minuto 2 lleva 4 cuadras."),
            Ejercicio(instruccion: "Ahora toca cuando lleva 8 cuadras", tipo: .plano(Plano(puntos: [Punto(5, 8)], camino: ida, ejes: ["minutos", "cuadras"])),
                      guia: "Busca el 8 a un lado y sigue hasta la línea.", casi: "Casi. El 8 son cuadras: está en la raya parada.", bien: "Llegó a 8 cuadras en el minuto 5."),
            Ejercicio(instruccion: "La línea de cuadras va acostada. ¿Qué pasó?", tipo: .elegir(["Va más rápido", "Se detuvo", "Se regresó"], correcta: 1),
                      guia: "Pasa el tiempo. ¿Cambian las cuadras?", casi: "Casi. Las cuadras se quedan igual.", bien: "Pasan los minutos, pero no avanza."),
            Ejercicio(instruccion: "Cuadras que le faltan: toca cuando llega", tipo: .plano(Plano(puntos: [Punto(7, 0)], camino: [Punto(0, 6), Punto(3, 6), Punto(7, 0)], ejes: ["minutos", "cuadras que faltan"])),
                      guia: "Cuando llega a casa, ¿cuántas le faltan?", casi: "Casi. Busca dónde la línea llega al 0.", bien: "En el minuto 7 ya le faltan 0 cuadras."),
            Ejercicio(instruccion: "Lee los puntos: (minuto, cuadras)", tipo: .escribir([Cuenta("(3, 7): minuto", 3), Cuenta("(3, 7): cuadras", 7), Cuenta("(0, 5): cuadras", 5)]),
                      guia: "Primero el de abajo, luego el de un lado.", casi: "Casi. El primero es el minuto.", bien: "¡Listo! Ya lees gráficas."),
        ],
        apunte: Apunte(
            trazos: juntar(chico.trazos(numeros: false), [chico.recta((0, 0), (1.4, 2)), chico.recta((1.4, 2), (2.1, 2), .rosa), chico.recta((2.1, 2), (3, 3.2)), .texto("sube: avanza", 246, 54, 28, .amarillo), .texto("acostada: se detuvo", 238, 108, 19, .rosa)]),
            descripcion: "Una línea que sube, va acostada y vuelve a subir. Sube: avanza. Acostada: se detuvo.",
            ideas: [.init(titulo: "Sube hasta la línea y lee a un lado.", detalle: "Minuto 2: 4 cuadras"), .init(titulo: "Si va acostada, no cambia.", detalle: "Pasa el tiempo, pero no avanza")],
            errorComun: "Creer que la línea es el dibujo del camino."),
        sigue: "Sigue: rectas que suben más rápido.")

    static let esProporcionalONo = Leccion(
        titulo: "¿Es proporcional o no?",
        saludo: "Dos tiendas rentan bicis. ¿Cuál cobra parejo?",
        promesa: "Vas a saber si algo es proporcional viendo su gráfica.",
        idea: "Proporcional: recta que pasa por el cero.",
        pasos: [
            Paso(frases: [
                Frase("Una tienda cobra *2 pesos por hora*.", [Trazo.texto("y = 2𝒙", 171, 130, 76, .amarillo)].fijos, ve: "y = 2x."),
                Frase("La otra, ~3 pesos fijos más 1 por hora~.", [.texto("y = 𝒙 + 3", 171, 280, 76, .rosa)], ve: "y = x + 3."),
            ]),
            Paso(frases: [
                Frase("En la primera, el doble de horas *cuesta el doble*.", [.texto("2 h: $4", 171, 120, 56, .amarillo), .texto("4 h: $8", 171, 190, 56, .amarillo, en: 0.5)], ve: "2 horas, 4 pesos. 4 horas, 8 pesos."),
                Frase("En la segunda, ~no~: de 5 pasa a 7, no a 10.", [.texto("2 h: $5", 171, 300, 56, .rosa), .texto("4 h: $7", 171, 370, 56, .rosa, en: 0.5)], ve: "2 horas, 5 pesos. 4 horas, 7 pesos."),
            ]),
            Paso(frases: [
                Frase("Las dos son rectas. Pero *esta sale del cero*…", juntar(ejes.trazos().fijos, [ejes.recta((0, 0), (4.5, 9), en: 0.9), ejes.punto(0, 0, r: 11, en: 1.5)]), ve: "Una recta que sale del cero."),
                Frase("…y ~esta sale del 3~.", [ejes.recta((0, 3), (5, 8), .rosa), ejes.punto(0, 3, .rosa, r: 11, en: 0.6)], ve: "Otra recta que sale del 3."),
            ]),
            Paso(frases: [
                Frase("Es proporcional si es *recta*…", [.texto("1.", 60, 130, 54, .amarillo), .texto("recta", 200, 130, 60, .amarillo, en: 0.3)], ve: "1: recta."),
                Frase("…y ~pasa por el cero~. Hacen falta las dos cosas.", [.texto("2.", 60, 250, 54, .rosa), .texto("sale del cero", 206, 250, 42, .rosa, en: 0.3)], ve: "2: sale del cero."),
            ]),
            Paso(frases: [
                Frase("¿Cuál regla es *proporcional*? Tócala.", opciones(["y = 𝒙 + 2", "y = 6", "y = 4𝒙"], tam: 52, x: 126), ve: "y = x + 2, y = 6 y y = 4x."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(270, 162), (270, 246), (270, 330)], correcto: 2, marca: "sí",
                              bien: "¡Eso! No hay nada suelto: empieza en cero.", casi: "Casi. Pon 𝒙 = 0. ¿Cuál da 0?")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si sale del cero, pero va chueca?", juntar(ejes.trazos(numeros: false), [curva]), ve: "Una curva que sale del cero."),
            ], cara: .sorpresa, pose: .baja, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Tampoco es: *no crece parejo*.", juntar(ejes.trazos(numeros: false).fijos, [curva.comoFijo, ejes.flecha((1, 0.35), (2, 0.35), en: 1.2), ejes.flecha((3, 2.73), (4, 2.73), en: 1.6)]), ve: "La curva con dos pasos iguales a la derecha."),
                Frase("En un paso sube poquito, y en otro, ~mucho~.", [ejes.flecha((2, 0.35), (2, 1.2), .rosa), ejes.flecha((4, 2.73), (4, 5.1), .rosa, en: 0.5)], ve: "En el primer paso sube poco y en el otro sube mucho."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuál es proporcional?", tipo: .elegir(["y = 3𝒙 + 1", "y = 3𝒙", "y = 𝒙 + 3"], correcta: 1),
                      guia: "Busca la que no tiene número suelto.", casi: "Casi. Esa no empieza en el cero.", bien: "Si 𝒙 = 0, y = 0."),
            Ejercicio(instruccion: "Taxi: $10 fijos y $5 por km. ¿Cuánto cobra?", tipo: .escribir([Cuenta("2 km: $", 20), Cuenta("4 km: $", 30), Cuenta("0 km: $", 10)]),
                      guia: "5 por los km, más 10.", casi: "Casi. No olvides los 10 fijos.", bien: "Con 0 km ya pagas $10: no es proporcional."),
            Ejercicio(instruccion: "Con 𝒙 = 1, 2 y 3, ¿cuál y es proporcional?", tipo: .elegir(["4, 5, 6", "3, 5, 7", "3, 6, 9"], correcta: 2),
                      guia: "De 1 a 2 la 𝒙 se duplica. ¿La y también?", casi: "Casi. ¿El segundo es el doble del primero?", bien: "3, 6, 9: siempre por 3."),
            Ejercicio(instruccion: "Haz que la recta pase por los puntos", tipo: .recta(Recta(sube: 1, empieza: 0)),
                      guia: "Empieza en el cero. ¿Cuánto sube?", casi: "Casi. En cada paso sube 1.", bien: "y = 𝒙: recta y sale del cero. ¡Es proporcional!"),
            Ejercicio(instruccion: "$50 fijos y $2 por GB. ¿Es proporcional?", tipo: .elegir(["Sí, es una recta", "No, no sale del cero", "No, no es una recta"], correcta: 1),
                      guia: "¿Cuánto pagas con 0 GB?", casi: "Casi. Con 0 GB ya pagas $50.", bien: "¡Listo! Es recta, pero empieza en 50."),
        ],
        apunte: Apunte(
            trazos: juntar(chico.trazos(numeros: false), [chico.recta((0, 0), (3, 3.4)), chico.recta((0, 1.2), (3, 2.6), .rosa), .texto("y = 2𝒙: sí", 246, 54, 34, .amarillo), .texto("y = 𝒙 + 3: no", 240, 108, 30, .rosa)]),
            descripcion: "Dos rectas. y = 2x sale del cero: sí es proporcional. y = x + 3 no.",
            ideas: [.init(titulo: "Proporcional: recta y desde el cero.", detalle: "y = 2𝒙 sí; y = 𝒙 + 3 no"), .init(titulo: "El doble da el doble.", detalle: "2 h, $4; 4 h, $8")],
            errorComun: "Creer que toda recta es proporcional."),
        sigue: "Sigue: ¿y si la recta va para abajo?")

    static let rectasQueBajan = Leccion(
        titulo: "Rectas que bajan",
        saludo: "¡La cubeta tiene un hoyo! ¿Cuándo se vacía?",
        promesa: "Vas a leer y a dibujar rectas que bajan.",
        idea: "Si la recta baja, su pendiente es negativa.",
        pasos: [
            Paso(frases: [
                Frase("La cubeta tiene *8 litros*…", juntar(ejes.trazos(), [ejes.punto(0, 8, r: 12, en: 1), .texto("8", 84, 92, 44, .amarillo, en: 1.2)]).fijos, ve: "Los ejes con un punto en el 8."),
                Frase("…y se le salen ~2 cada minuto~.", [ejes.punto(1, 6, .rosa), ejes.punto(2, 4, .rosa, en: 0.3), ejes.punto(3, 2, .rosa, en: 0.6), ejes.punto(4, 0, .rosa, en: 0.9), ejes.recta((0, 8), (4, 0), .gis, en: 1.2)], ve: "Puntos en 1 y 6, 2 y 4, 3 y 2, 4 y 0, unidos por una recta que baja."),
            ]),
            Paso(frases: [
                Frase("Doy *un paso a la derecha*…", juntar(ejes.trazos().fijos, [ejes.recta((0, 8), (4, 0), .gis, en: 0.7).comoFijo, ejes.flecha((1, 6), (2, 6), en: 1.3)]), ve: "En la recta, una flecha avanza 1 a la derecha."),
                Frase("…y la recta ~baja 2~. Su pendiente es −2.", [ejes.flecha((2, 6), (2, 4.2), .rosa), .texto("-2", 186, 194, 46, .rosa, en: 0.4)], ve: "Otra flecha baja 2. Dice −2."),
            ]),
            Paso(frases: [
                Frase("La regla: empieza *en 8* y ~quita 2 por minuto~.", [.texto("y =", 60, 130, 64), .texto("8", 136, 130, 64, .amarillo, en: 0.4), .texto("- 2𝒙", 238, 130, 64, .rosa, en: 0.8)], ve: "y = 8 − 2x."),
                Frase("Restar 2𝒙 es *sumar −2𝒙*. ¿Te acuerdas?", [.texto("8 + (-2𝒙)", 171, 226, 56, .amarillo)], ve: "8 + (−2x)."),
                Frase("Y al sumar, el orden no importa: ~la 𝒙 puede ir primero~.", [.texto("y = -2𝒙 + 8", 171, 330, 62, .rosa)], ve: "y = −2x + 8."),
            ]),
            Paso(frases: [
                Frase("¿Cuándo se vacía? Cuando *la y es cero*.", juntar(ejes.trazos().fijos, [ejes.recta((0, 8), (4, 0), .gis, en: 0.7).comoFijo, ejes.punto(4, 0, r: 13, en: 1.2)]), ve: "Un punto donde la recta llega al eje de abajo: 4 coma 0."),
                Frase("En el minuto 4: ~8 menos 2 por 4~, 0.", [.texto("8 - 2(4) = 0", 214, 60, 34, .rosa)], ve: "8 − 2 por 4 = 0."),
            ]),
            Paso(frases: [
                Frase("¿Cuál recta es *y = 6 − 𝒙*? Tócala.", juntar(ejes.trazos(), [ejes.recta((0, 0), (4, 8), .gis, en: 0.6), ejes.recta((0, 8), (3, 2), .gis, en: 0.9), ejes.recta((0, 6), (5, 1), .gis, en: 1.2)]), ve: "Tres rectas: una sube desde el cero, otra baja rápido desde el 8 y otra baja despacio desde el 6."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [ejes.en(4, 8), ejes.en(3, 2), ejes.en(5, 1)], correcto: 2, marca: "sí",
                              bien: "¡Eso! Empieza en 6 y baja 1 en cada paso.", casi: "Casi. Busca la que empieza en 6 y baja.")),
            Paso(voz: .estela, frases: [
                Frase("Si baja, su pendiente es chiquita, ¿no?", juntar(ejes.trazos(numeros: false), [ejes.recta((0, 8), (4, 0), .rosa, en: 0.7)]), ve: "Una recta que baja."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Si sube, es *positiva*. Si va acostada, es cero.", [.linea("M40 130L120 50", .amarillo, grosor: 6), .texto("positiva", 236, 104, 42, .amarillo, en: 0.4), .linea("M40 210H120", grosor: 6, en: 0.8), .texto("cero", 236, 222, 42, en: 1.1)], ve: "Una raya que sube: positiva. Una acostada: cero."),
                Frase("Y si baja, es ~negativa~.", [.linea("M40 290L120 370", .rosa, grosor: 6), .texto("negativa", 236, 344, 42, .rosa, en: 0.4)], ve: "Una raya que baja: negativa."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Haz que la recta pase por los puntos", tipo: .recta(Recta(sube: -2, empieza: 8)),
                      guia: "¿Dónde empieza? En cada paso, ¿sube o baja?", casi: "Casi. Empieza en 8, y lo que sube es negativo.", bien: "y = −2𝒙 + 8: empieza en 8 y baja 2."),
            Ejercicio(instruccion: "Lee la regla: y = 10 − 3𝒙", tipo: .escribir([Cuenta("Empieza en:", 10), Cuenta("En cada paso baja:", 3), Cuenta("Si 𝒙 = 2, y =", 4)]),
                      guia: "El número suelto dice dónde empieza.", casi: "Casi. Primero 3 por 𝒙, después la resta.", bien: "10, 3 y 4."),
            Ejercicio(instruccion: "Toca los puntos de y = 6 − 𝒙", tipo: .plano(Plano(puntos: [Punto(0, 6), Punto(2, 4), Punto(4, 2), Punto(6, 0)], tabla: true)),
                      guia: "Usa la tabla: primero 𝒙, luego y.", casi: "Casi. 𝒙 va a la derecha; y, hacia arriba.", bien: "Van bajando: su pendiente es −1."),
            Ejercicio(instruccion: "Vela de 12 cm, baja 2 cm por hora. ¿Su regla?", tipo: .elegir(["y = 2𝒙 + 12", "y = 2 − 12𝒙", "y = 12 − 2𝒙"], correcta: 2),
                      guia: "¿Cuánto mide antes de prenderla?", casi: "Casi. Empieza en 12 y se le quita.", bien: "En 6 horas se acaba."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "En y = 9 − 2𝒙, con 𝒙 = 3, me salió y = 15.", dibujo: nil, error: "Sumó en vez de restar", otras: ["Se le olvidó el 3", "Cambió los dos números"],
                arregla: "Ahora arréglalo: y = 9 − 2𝒙", .escribir([Cuenta("Si 𝒙 = 3, y =", 3)]), guia: "¡Eso fue! Escribe el resultado correcto.")),
                      guia: "Solo hay un error. Hizo 9 y 6…", casi: "Casi. 2 por 3 sí son 6. ¿Qué hizo después?", bien: "9 − 6 = 3. ¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: juntar(chico.trazos(numeros: false), [chico.recta((0, 3), (3, 0), .rosa), chico.punto(0, 3, r: 8), .texto("y = 8 - 2𝒙", 240, 56, 38), .texto("empieza", 204, 106, 24, .amarillo), .texto("baja", 288, 106, 24, .rosa)]),
            descripcion: "Una recta que baja. y = 8 − 2x: empieza en 8 y baja 2.",
            ideas: [.init(titulo: "Si baja, la pendiente es negativa.", detalle: "y = 8 − 2𝒙 baja 2 en cada paso"), .init(titulo: "Llega a cero cuando se acaba.", detalle: "8 − 2(4) = 0: minuto 4")],
            errorComun: "Leer 8 − 2𝒙 como si empezara en 2."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    // MARK: Dibujos

    private static let ejes = Trazo.Ejes()
    private static let plano = Trazo.Ejes(x: 171, y: 200, pasoX: 47, pasoY: 47, derecha: 3, arriba: 3, izquierda: 3, abajo: 3)
    private static let notas = Trazo.Ejes(x: 74, y: 68, pasoX: 24, pasoY: 24, derecha: 2, arriba: 2, izquierda: 2, abajo: 2)
    private static let chico = Trazo.Ejes(x: 24, y: 120, pasoX: 38, pasoY: 27, derecha: 3, arriba: 3)

    /// El viaje a la tienda.
    private static let ida = [Punto(0, 0), Punto(2, 4), Punto(3, 4), Punto(5, 8)]
    private static let viaje: [Trazo] = juntar(ejes.trazos(), [ejes.recta((0, 0), (2, 4), .gis), ejes.recta((2, 4), (3, 4), .gis), ejes.recta((3, 4), (5, 8), .gis)]).fijos

    /// Sale del cero y cada vez sube más.
    private static let curva: Trazo = {
        let a = ejes.en(0, 0), medio = ejes.en(3.2, 0.4), b = ejes.en(5, 9)
        return .linea("M\(a.x) \(a.y)Q\(medio.x) \(medio.y) \(b.x) \(b.y)", .rosa, grosor: 5, en: 0.8)
    }()

    private static func opciones(_ textos: [String], tam: Double = 58, x: Double = 116) -> [Trazo] {
        var r: [Trazo] = []
        for (i, t) in textos.enumerated() { r.append(.texto(t, x, 180 + Double(i) * 84, tam, en: 0.5 + Double(i) * 0.2)) }
        return r
    }

    private static func fila(_ numeros: [Int], y: Double, _ tinta: Trazo.Tinta) -> [Trazo] {
        var r: [Trazo] = []
        for (i, n) in numeros.enumerated() { r.append(.texto("\(n)", 124 + Double(i) * 58, y, 46, tinta, en: 0.2 + Double(i) * 0.2)) }
        return r
    }
}
