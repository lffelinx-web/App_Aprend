import Foundation

// Números con signo: las clases que se agregaron para no dar nada por sabido.
extension Leccion {
    static let cualEsMayor = Leccion(
        titulo: "¿Cuál es mayor?",
        saludo: "¿Dónde hace más frío: a −2 o a −5 grados?",
        promesa: "Vas a comparar números con signo y a usar los signos < y >.",
        idea: "El que está más arriba es el mayor.",
        pasos: [
            Paso(frases: [
                Frase("En un pueblo hay *−2 grados*, y en otro, ~−5~.", [.texto("-2 °C", 171, 140, 84, .amarillo), .texto("-5 °C", 171, 270, 84, .rosa, en: 0.6)], ve: "−2 grados y −5 grados."),
            ]),
            Paso(frases: [
                Frase("Mira dónde están. ~Menos 5~ queda más abajo: hace más frío.", juntar(
                    Trazo.recta(x: 84, cero: 60, paso: 56, -5...0).fijos,
                    [Trazo.encerrar(x: 54, y: 172, .amarillo, en: 1.2), .encerrar(x: 54, y: 340, .rosa, en: 2)].fijos), ve: "Una recta del 0 al −5, con el −2 y el −5 encerrados."),
                Frase("El que está más arriba es *el mayor*: gana el −2.", [.linea("M124 334V176M110 194l14-20 14 20", .amarillo, grosor: 5), .texto("gana", 236, 160, 44, .amarillo, en: 0.6), .texto("-2", 236, 222, 72, .amarillo, en: 0.8)], ve: "Una flecha sube del −5 al −2. Gana el −2."),
            ]),
            Paso(frases: [
                Frase("Hay un signo para escribirlo. *Se abre hacia el mayor*.", [.texto("-2", 78, 150, 84, .amarillo), .texto(">", 171, 150, 96, en: 0.6), .texto("-5", 266, 150, 84, en: 1)], ve: "−2, el signo mayor que, −5. La parte abierta mira al −2."),
                Frase("Se lee: ~menos 2 es mayor que menos 5~.", [.texto("mayor que", 171, 250, 52, .rosa)], ve: "Mayor que."),
            ]),
            Paso(frases: [
                Frase("También se puede escribir al revés: *menor que*.", [.texto("-5", 78, 150, 84), .texto("<", 171, 150, 96, .amarillo, en: 0.6), .texto("-2", 266, 150, 84, en: 1), .texto("menor que", 171, 250, 52, .amarillo, en: 1.4)], ve: "−5, el signo menor que, −2."),
                Frase("La punta siempre ~señala al más chico~.", [.linea("M96 36Q66 40 70 84M56 70l14 16 14-16", .rosa, grosor: 5), .texto("más chico", 192, 48, 38, .rosa, en: 0.4)], ve: "Una flecha señala al −5: el más chico."),
            ]),
            Paso(frases: [
                Frase("La recta también se dibuja acostada. *Arriba es la derecha*…", juntar(acostada(y: 150), [.flecha(190, 80, 300, 80, en: 1), .texto("mayores", 246, 60, 34, .amarillo, en: 1.2)]).fijos, ve: "Una recta acostada del −4 al 4. Una flecha hacia la derecha: mayores."),
                Frase("…y ~abajo, la izquierda~.", [.flecha(152, 270, 42, 270, .rosa), .texto("menores", 96, 250, 34, .rosa, en: 0.3)], ve: "Una flecha hacia la izquierda: menores."),
            ]),
            Paso(frases: [
                Frase("El 3 y el −3 están *igual de lejos del cero*…", juntar(acostada(y: 130), [.linea(Trazo.circulo(58.5, 162, 17), .amarillo, en: 0.9), .linea(Trazo.circulo(283.5, 162, 17), .amarillo, en: 1.3)]).fijos, ve: "En la recta acostada, el −3 y el 3 encerrados."),
                Frase("…pero en lados contrarios. Se llaman ~opuestos~.", [.texto("opuestos", 171, 260, 60, .rosa)], ve: "Opuestos."),
            ]),
            Paso(frases: [
                Frase("¿Qué signo va entre *−4 y 1*? Tócalo.", juntar(
                    [.texto("-4", 96, 84, 62, .amarillo), .linea("M146 40h50v52h-50z", .amarillo, en: 0.3), .texto("1", 246, 84, 62, .amarillo, en: 0.4)],
                    signos), ve: "−4, un hueco y 1. Abajo, mayor que, menor que e igual."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(226, 162), (226, 246), (226, 330)], correcto: 1, marca: "sí",
                              bien: "¡Eso! −4 es menor que 1: la punta señala al −4.", casi: "Casi. Se abre hacia el mayor. ¿Cuál está más arriba?")),
            Paso(voz: .estela, frases: [
                Frase("Menos 5 es más que menos 2, ¿no? Porque 5 es más que 2.",
                      [.texto("¿cuál es mayor?", 171, 110, 38, .amarillo), .texto("-5", 88, 250, 96, en: 0.5), .texto("o", 171, 240, 40, en: 0.7), .texto("-2", 254, 250, 96, en: 0.9)], ve: "¿Cuál es mayor, −5 o −2?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Es al revés: ~el −5~ queda más abajo que *el −2*.", juntar(
                    Trazo.recta(x: 84, cero: 40, paso: 44, -5...0).fijos,
                    [Trazo.encerrar(x: 54, y: 128, .amarillo, en: 0.9), .encerrar(x: 54, y: 260, .rosa, en: 1.4)].fijos), ve: "Una recta del 0 al −5, con el −2 y el −5 encerrados."),
                Frase("Está ~más lejos del cero~. Allá abajo, más lejos es más chico.", [
                    .flecha(128, 40, 128, 128), .texto("2 pasos", 142, 94, 28, .amarillo, ancla: .inicio, en: 0.3),
                    .flecha(256, 40, 256, 260, .rosa, en: 0.9), .texto("5 pasos", 256, 294, 28, .rosa, en: 1.2)], ve: "Del cero al −2 hay 2 pasos. Del cero al −5 hay 5 pasos."),
                Frase("Por eso *−5 es menor que −2*, aunque 5 sea mayor que 2.", [.texto("-5 < -2", 171, 376, 64, .amarillo)], ve: "−5 es menor que −2."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Dónde hace más frío?", tipo: .elegir(["−3 °C", "−8 °C", "2 °C"], correcta: 1),
                      guia: "El más frío es el que está más abajo.", casi: "Casi. ¿Cuál queda más lejos, hacia abajo del cero?", bien: "−8 está más abajo que −3."),
            Ejercicio(instruccion: "Ordénalos de menor a mayor", tipo: .ordenar([2, -3, 0, -6]),
                      guia: "Toca primero el menor: el que está más abajo.", casi: "Casi. De los que quedan, ¿cuál está más a la izquierda en la recta?", bien: "−6, −3, 0 y 2: así van de abajo hacia arriba."),
            Ejercicio(instruccion: "¿Qué signo va en medio?", tipo: .comparar([.init(-1, -6), .init(-4, 2), .init(0, -3)]),
                      guia: "La parte abierta del signo siempre mira al mayor.", casi: "Casi. Busca los dos en la recta: el de la derecha es el mayor.", bien: "¡Eso! La punta siempre señala al menor."),
            Ejercicio(instruccion: "¿Cuál es el opuesto de −4?", tipo: .elegir(["0", "−4", "4"], correcta: 2),
                      guia: "Está igual de lejos del cero, del otro lado.", casi: "Casi. Cambia de lado, pero no de distancia.", bien: "4 y −4 están a 4 pasos del cero."),
            Ejercicio(instruccion: "Ordena estos del menor al mayor", tipo: .ordenar([-1, 5, -9, -4]),
                      guia: "Abajo del cero, más lejos es más chico.", casi: "Casi. −9 está más abajo que −4.", bien: "¡Listo! Ya comparas cualquier número con signo."),
        ],
        apunte: Apunte(
            trazos: [.texto("-5", 60, 62, 48), .texto("<", 120, 62, 48, .amarillo), .texto("-2", 180, 62, 48), .texto("se abre al mayor", 122, 116, 26, .amarillo), .linea("M226 20V124", .rosa), .texto("4 y -4", 282, 62, 34, .rosa), .texto("opuestos", 282, 108, 24, .rosa)],
            descripcion: "−5 es menor que −2: el signo se abre al mayor. 4 y −4 son opuestos.",
            ideas: [.init(titulo: "El que está más arriba es el mayor.", detalle: "−2 > −5"), .init(titulo: "El signo se abre hacia el mayor.", detalle: "−4 < 1: −4 es menor que 1")],
            errorComun: "Pensar que −5 es mayor porque 5 es mayor que 2."),
        sigue: "Sigue: ¿y si debes dinero y te dan más?")

    static let subirDesdeAbajo = Leccion(
        titulo: "Subir desde abajo",
        saludo: "Debes 4 pesos y te dan 6. ¿Con cuánto te quedas?",
        promesa: "Vas a sumar cuando empiezas abajo del cero.",
        idea: "Sumar un positivo es subir.",
        pasos: [
            Paso(frases: [
                Frase("Debo ~4 pesos~: estoy en −4.", juntar([.texto("debo", 171, 80, 40, .rosa)], deudas(4, x: 72, y: 110, en: 0.4)).fijos, ve: "Cuatro papeles de −1: lo que debo."),
                Frase("Me dan *6*. ¿Cómo quedo?", juntar(monedas(3, x: 137, y: 236), monedas(3, x: 137, y: 300), [.texto("me dan", 171, 384, 40, .amarillo, en: 1.2)]), ve: "Seis monedas de 1 peso: lo que me dan."),
            ]),
            Paso(frases: [
                Frase("Salgo del −4 y subo. Los primeros 4 *pagan la deuda*…", juntar(
                    Trazo.recta(x: 100, cero: 154, paso: 50, -4...2).fijos,
                    Trazo.saltos(4, x: 114, desde: 354, paso: -50, en: 1.2, cada: 0.4)), ve: "En la recta, cuatro saltos hacia arriba, del −4 al 0."),
                Frase("…y con los otros 2 ~llego al 2~.", juntar(
                    Trazo.saltos(2, x: 114, desde: 154, paso: -50, cuenta: 5, cada: 0.5),
                    [.encerrar(x: 70, y: 54, .rosa, en: 1.1)]), ve: "Dos saltos más: llego al 2."),
            ]),
            Paso(frases: [
                Frase("Se escribe *así*: menos 4 más 6 es 2.", [.texto("-4 + 6 = 2", 171, 200, 72, .amarillo)], ve: "−4 + 6 = 2."),
            ]),
            Paso(frases: [
                Frase("¿Y si no alcanza? Debo ~7~ y me dan *3*.", [Trazo.texto("-7", 104, 130, 84, .rosa).comoFijo, Trazo.texto("+ 3", 226, 130, 84, .amarillo, en: 0.6).comoFijo], ve: "−7 + 3."),
                Frase("Subo 3, pero *sigo abajo del cero*.", [.texto("= -4", 171, 260, 96, .amarillo)], ve: "= −4."),
                Frase("Todavía debo ~4 pesos~.", [.texto("debo 4", 171, 354, 52, .rosa)], ve: "Debo 4."),
            ]),
            Paso(frases: [
                Frase("Sales del *−3*. ¿Dónde termina −3 + 5? Toca el lugar.", juntar(
                    Trazo.recta(x: 130, cero: 214, paso: 52, -3...3, sin: [2, 1, -1]),
                    [.encerrar(x: 100, y: 370, .amarillo, en: 1.1), .texto("-3 + 5", 250, 300, 50, .amarillo, en: 1.6)]), ve: "Una recta del −3 al 3, con lugares vacíos en vez del 2, el 1 y el −1. El −3 está encerrado."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(130, 110), (130, 162), (130, 266)], correcto: 0, marca: "2",
                              bien: "¡Eso! 3 para llegar al cero y 2 más.", casi: "Casi. Sube 5 lugares desde el −3, uno por uno.")),
            Paso(voz: .estela, frases: [
                Frase("−4 + 6… Veo un más. ¿No son 10?", [.texto("-4 + 6 = 10", 171, 220, 66, .rosa)], ve: "−4 + 6 = 10."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Serían 10 si los dos fueran dinero. Pero ~4 son deuda~.", [.texto("4 + 6 = 10", 171, 120, 58), .texto("-4 + 6 = 2", 171, 210, 58, .rosa, en: 0.6)], ve: "4 + 6 = 10. −4 + 6 = 2."),
                Frase("La deuda y el dinero *se descuentan*: 6 menos 4 son 2.", [.texto("6 - 4 = 2", 171, 330, 72, .amarillo)], ve: "6 − 4 = 2."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Sube del −5 al 1 con globos", tipo: .elevador(Elevador(inicio: -5, meta: 1, rango: -6...2, pieza: .globo, marca: true)),
                      guia: "Cada globo suma 1. Mira cómo se va escribiendo.", casi: "Te pasaste. Toca los globos de arriba para quitar uno.", bien: "−5 + 6 = 1: cinco hasta el cero y uno más."),
            Ejercicio(instruccion: "Calcula −6 + 4 con el elevador", tipo: .elevador(Elevador(inicio: -6, meta: -2, rango: -6...2, pieza: .globo, marca: false)),
                      guia: "Pon los globos que pide la suma y comprueba.", casi: "Casi. Sumar 4 es poner 4 globos.", bien: "−6 + 4 = −2. Subiste, pero sigues bajo cero."),
            Ejercicio(instruccion: "−7 + 5: ¿dónde quedas?", tipo: .elegir(["Arriba del cero", "Abajo del cero", "Justo en el cero"], correcta: 1),
                      guia: "¿Alcanzan 5 para pagar una deuda de 7?", casi: "Casi. Debes 7 y solo tienes 5.", bien: "Todavía faltan 2: quedas en −2."),
            Ejercicio(instruccion: "Calcula −4 + 6 con el elevador", tipo: .elevador(Elevador(inicio: -4, meta: 2, rango: -5...3, pieza: .globo, marca: false)),
                      guia: "Es la misma cuenta de la clase.", casi: "Casi. Sumar 6 es poner 6 globos.", bien: "−4 + 6 = 2. Cuatro pisos hasta el cero y dos más."),
            Ejercicio(instruccion: "Resuelve sin dibujo", tipo: .escribir([Cuenta("−3 + 8 =", 5), Cuenta("−7 + 3 =", -4), Cuenta("−5 + 5 =", 0)]),
                      guia: "Piensa en dinero: ¿alcanza para pagar la deuda?", casi: "Casi. Descuenta la deuda. Si falta, queda negativo.", bien: "¡Listo! Ya sumas desde abajo del cero."),
        ],
        apunte: Apunte(
            trazos: juntar(rectaCorta(-4...2), [.linea("M\(212 - 4 * 38) 58Q\(212 - 38) 6 \(212 + 2 * 38) 60M\(212 + 2 * 38 - 16) 60l16 0-2-16", .amarillo, grosor: 5), .texto("+ 6", 178, 28, 28, .amarillo)]),
            descripcion: "En la recta, una flecha va del −4 al 2: sumar 6.",
            ideas: [.init(titulo: "Sumar un positivo es subir.", detalle: "−4 + 6 = 2"), .init(titulo: "Si no alcanza, quedas bajo cero.", detalle: "−7 + 3 = −4")],
            errorComun: "Juntar los dos números sin ver el signo."),
        sigue: "Sigue: ¿y si lo que sumas es una deuda?")

    static let restarYCruzar = Leccion(
        titulo: "Restar y cruzar el cero",
        saludo: "Tienes 1 peso y algo cuesta 4. ¿Se puede restar?",
        promesa: "Vas a restar aunque el número de arriba sea más chico.",
        idea: "Restar un positivo es bajar.",
        pasos: [
            Paso(frases: [
                Frase("Tengo *1 peso* y compro algo de ~4~.", juntar(monedas(1, x: 96, y: 110), [.texto("tengo", 206, 122, 44, .amarillo, en: 0.4), .texto("cuesta 4", 171, 250, 60, .rosa, en: 0.9)]), ve: "Una moneda: lo que tengo. Cuesta 4."),
            ]),
            Paso(frases: [
                Frase("Gasto mi peso y *llego al cero*…", juntar(
                    Trazo.recta(x: 100, cero: 114, paso: 60, -3...1).fijos,
                    Trazo.salto(x: 114, de: 54, a: 114, 1, en: 1.1)), ve: "En la recta, un salto del 1 al 0."),
                Frase("…y ~me faltan 3~: los quedo a deber.", juntar(
                    Trazo.saltos(3, x: 114, desde: 114, paso: 60, cuenta: 2, cada: 0.5),
                    [.encerrar(x: 70, y: 294, .rosa, en: 1.6)]), ve: "Tres saltos más: llego al −3."),
            ]),
            Paso(frases: [
                Frase("Se escribe *así*: 1 menos 4 es menos 3.", [.texto("1 - 4 = -3", 171, 160, 72, .amarillo)], ve: "1 − 4 = −3."),
                Frase("En el elevador, ~quitar 4 globos~ baja 4 pisos.", [.flecha(171, 220, 171, 350, .rosa)], ve: "Una flecha hacia abajo."),
            ]),
            Paso(frases: [
                Frase("¿Y si ya debía 2 y gasto otros 3? *Bajo todavía más*.", juntar(
                    Trazo.recta(x: 84, cero: 60, paso: 56, -5...0).fijos,
                    Trazo.saltos(3, x: 98, desde: 172, paso: 56, en: 1.2, cada: 0.5)), ve: "En la recta, tres saltos hacia abajo, del −2 al −5."),
                Frase("Menos 2 menos 3 es ~menos 5~.", [.texto("-2 - 3", 246, 180, 54), .texto("= -5", 246, 250, 64, .rosa, en: 0.5)], ve: "−2 − 3 = −5."),
            ]),
            Paso(frases: [
                Frase("Sales del *1*. ¿Dónde termina 1 − 5? Toca el lugar.", juntar(
                    Trazo.recta(x: 130, cero: 100, paso: 56, -5...1, sin: [-2, -3, -4]),
                    [.encerrar(x: 100, y: 44, .amarillo, en: 1.1), .texto("1 - 5", 250, 200, 50, .amarillo, en: 1.6)]), ve: "Una recta del 1 al −5, con tres lugares vacíos entre el −1 y el −5. El 1 está encerrado."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(130, 212), (130, 268), (130, 324)], correcto: 2, marca: "-4",
                              bien: "¡Eso! 1 para llegar al cero y 4 más abajo.", casi: "Casi. Baja 5 lugares desde el 1, uno por uno.")),
            Paso(voz: .estela, frases: [
                Frase("4 − 1 y 1 − 4 tienen los mismos números. Dan lo mismo, ¿no?", [.texto("4 - 1", 171, 160, 76), .texto("1 - 4", 171, 280, 76, .rosa, en: 0.5)], ve: "4 − 1 y 1 − 4."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("En la suma sí, pero en la resta *el orden importa*.", [.texto("4 - 1 = 3", 171, 130, 66, .amarillo), .texto("1 - 4 = -3", 171, 220, 66, .amarillo, en: 0.6)], ve: "4 − 1 = 3. 1 − 4 = −3."),
                Frase("Salen ~opuestos~: 3 y −3.", [.texto("opuestos", 171, 340, 58, .rosa)], ve: "Opuestos."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Baja del 2 al −3 quitando globos", tipo: .elevador(Elevador(inicio: 2, meta: -3, rango: -6...2, pieza: .globo, accion: .quitar, marca: true)),
                      guia: "Toca un globo para quitarlo. Con menos globos, baja.", casi: "Te pasaste. Toca los tachados para regresar uno.", bien: "2 − 5 = −3. Quitaste 5 globos y bajaste 5."),
            Ejercicio(instruccion: "Calcula 1 − 4 quitando globos", tipo: .elevador(Elevador(inicio: 1, meta: -3, rango: -6...2, pieza: .globo, accion: .quitar, marca: false)),
                      guia: "¿Cuántos globos dice la resta?", casi: "Casi. Restar 4 es quitar 4 globos.", bien: "1 − 4 = −3. Cruzaste el cero."),
            Ejercicio(instruccion: "¿Cuál da un número negativo?", tipo: .elegir(["7 − 2", "2 − 7", "2 + 7"], correcta: 1),
                      guia: "¿En cuál no te alcanza?", casi: "Casi. Busca donde quitas más de lo que hay.", bien: "2 − 7 = −5: te faltaron 5."),
            Ejercicio(instruccion: "Calcula −2 − 3 quitando globos", tipo: .elevador(Elevador(inicio: -2, meta: -5, rango: -6...2, pieza: .globo, accion: .quitar, marca: false)),
                      guia: "Ya estás bajo cero. ¿Hacia dónde vas?", casi: "Casi. Restar 3 es bajar 3 pisos más.", bien: "−2 − 3 = −5. Más abajo todavía."),
            Ejercicio(instruccion: "Resuelve sin dibujo", tipo: .escribir([Cuenta("3 − 8 =", -5), Cuenta("−1 − 6 =", -7), Cuenta("0 − 4 =", -4)]),
                      guia: "Restar un positivo siempre baja.", casi: "Casi. Baja desde el primer número.", bien: "¡Listo! Ya restas aunque no alcance."),
        ],
        apunte: Apunte(
            trazos: juntar(rectaCorta(-4...2), [.linea("M\(212 + 38) 60Q\(212 - 38) 6 \(212 - 3 * 38) 58M\(212 - 3 * 38 + 4) 42l-4 16 16-2", .rosa, grosor: 5), .texto("- 4", 174, 28, 28, .rosa)]),
            descripcion: "En la recta, una flecha va del 1 al −3: restar 4.",
            ideas: [.init(titulo: "Restar un positivo es bajar.", detalle: "1 − 4 = −3"), .init(titulo: "En la resta, el orden importa.", detalle: "4 − 1 = 3, pero 1 − 4 = −3")],
            errorComun: "Voltear la resta para que alcance."),
        sigue: "Sigue: ¿qué pasa si te perdonan una deuda?")

    static let variasDeudas = Leccion(
        titulo: "Varias deudas iguales",
        saludo: "Le debes 2 pesos a cada uno de 3 amigos. ¿Cuánto es?",
        promesa: "Vas a multiplicar un número positivo por uno negativo.",
        idea: "Positivo por negativo da negativo.",
        pasos: [
            Paso(frases: [
                Frase("Debo ~2 pesos~ a cada uno de *3 amigos*.", deudores, ve: "Tres caritas. Junto a cada una, dos papeles de −1."),
            ]),
            Paso(frases: [
                Frase("Son *3 veces* ~menos 2~. Se escribe así.", [Trazo.texto("3", 78, 150, 90, .amarillo).comoFijo, Trazo.texto("×", 146, 146, 60, en: 0.4).comoFijo, Trazo.texto("(-2)", 246, 150, 84, .rosa, en: 0.7).comoFijo], ve: "3 × (−2)."),
                Frase("«Veces» es *repetir la suma*: tres deudas de 2.", [.texto("(-2) + (-2) + (-2)", 171, 250, 38, .amarillo)], ve: "(−2) + (−2) + (−2)."),
                Frase("En total debo ~6 pesos~.", [.texto("= -6", 171, 350, 84, .rosa)], ve: "= −6."),
            ]),
            Paso(frases: [
                Frase("En la recta son *3 saltos de 2*, hacia abajo.", juntar(
                    Trazo.recta(x: 110, cero: 50, paso: 50, -6...0).fijos,
                    Trazo.saltos(3, x: 124, desde: 50, paso: 100, en: 1.2, cada: 0.6)), ve: "En la recta, tres saltos de 2 hacia abajo: del 0 al −6."),
            ]),
            Paso(frases: [
                Frase("El orden no importa: *−2 × 3* también es −6.", [Trazo.texto("3 × (-2) = -6", 171, 130, 54).comoFijo, .texto("-2 × 3 = -6", 171, 214, 54, .amarillo, en: 0.6)], ve: "3 × (−2) = −6 y −2 × 3 = −6."),
                Frase("Al multiplicar *positivo* por ~negativo~, sale ~negativo~.", reglaDeSignos(true, false, y: 308), ve: "Positivo por negativo da negativo."),
            ]),
            Paso(frases: [
                Frase("¿Cuánto es *4 × (−5)*? Tócalo.", opciones(.texto("4 × (-5)", 171, 78, 54, .amarillo), ["20", "-20", "-9"]), ve: "4 × (−5). Abajo, 20, −20 y −9."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 162), (236, 246), (236, 330)], correcto: 1, marca: "sí",
                              bien: "¡Eso! 4 deudas de 5 pesos: debes 20.", casi: "Casi. Son 4 veces una deuda de 5.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y para 8 × (−7) tengo que hacer ocho saltos?", [.texto("8 × (-7)", 171, 170, 76), .texto("¿?", 171, 300, 84, .rosa, en: 0.6)], ve: "8 × (−7) y un signo de interrogación."),
            ], cara: .sorpresa, pose: .baja, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Primero multiplica *sin ver los signos*: 8 por 7, 56.", [.texto("8 × 7 = 56", 171, 140, 66, .amarillo)], ve: "8 × 7 = 56."),
                Frase("Y al final pon el signo. Uno es negativo: ~−56~.", [.texto("8 × (-7) = -56", 171, 290, 52, .rosa)], ve: "8 × (−7) = −56."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Pon las pesas de 3 × (−2)", tipo: .elevador(Elevador(inicio: 0, meta: -6, rango: -6...2, pieza: .pesa, marca: false)),
                      guia: "Son 3 veces 2 pesas. ¿Cuántas en total?", casi: "Casi. Pon 2 pesas, otras 2 y otras 2.", bien: "6 pesas: 3 × (−2) = −6."),
            Ejercicio(instruccion: "¿Qué suma es 3 × (−4)?", tipo: .elegir(["(−4) + (−4) + (−4)", "3 + (−4)", "(−3) + (−3)"], correcta: 0),
                      guia: "«Veces» es repetir la suma.", casi: "Casi. El 3 dice cuántas veces se repite el −4.", bien: "Tres veces −4: −12."),
            Ejercicio(instruccion: "Escribe el resultado", tipo: .escribir([Cuenta("3 × (−5) =", -15), Cuenta("6 × (−2) =", -12), Cuenta("−4 × 2 =", -8)]),
                      guia: "Multiplica y después pon el signo.", casi: "Casi. ¿Pusiste el signo menos?", bien: "−15, −12 y −8."),
            Ejercicio(instruccion: "4 veces pierdes 5 puntos. ¿Qué cuenta es?", tipo: .elegir(["4 + (−5)", "4 × (−5)", "5 × 4"], correcta: 1),
                      guia: "Perder 5 es −5. ¿Cuántas veces pasa?", casi: "Casi. Perder es negativo, y se repite 4 veces.", bien: "4 × (−5) = −20 puntos."),
            Ejercicio(instruccion: "Multiplica estos números más grandes", tipo: .escribir([Cuenta("7 × (−3) =", -21), Cuenta("−8 × 5 =", -40), Cuenta("10 × (−6) =", -60)]),
                      guia: "Primero sin signos.", casi: "Casi. Uno es negativo: el resultado también.", bien: "¡Listo! Ya multiplicas deudas."),
        ],
        apunte: Apunte(
            trazos: [.texto("3 × (-2)", 88, 56, 38, .amarillo), .flecha(164, 44, 192, 44, .gis), .texto("-6", 238, 58, 44, .rosa), .texto("(-2) + (-2) + (-2)", 167, 114, 32)],
            descripcion: "3 × (−2) = −6, porque es (−2) + (−2) + (−2).",
            ideas: [.init(titulo: "Positivo por negativo, negativo.", detalle: "3 × (−2) = −6"), .init(titulo: "Primero el número, luego el signo.", detalle: "8 × 7 = 56, entonces 8 × (−7) = −56")],
            errorComun: "Olvidar el signo al final."),
        sigue: "Sigue: ¿y si los dos son negativos?")

    static let negativoPorNegativo = Leccion(
        titulo: "Negativo por negativo",
        saludo: "Seguro has oído «menos por menos da más». ¿Por qué?",
        promesa: "Vas a entender por qué, no solo a memorizarlo.",
        idea: "Negativo por negativo da positivo.",
        pasos: [
            Paso(frases: [
                Frase("Mira esta lista. Cada vez hay *una deuda menos*.", [Trazo.texto("3 × (-2) = -6", 171, 80, 48), .texto("2 × (-2) = -4", 171, 144, 48, en: 0.5), .texto("1 × (-2) = -2", 171, 208, 48, en: 1)].fijos, ve: "3 × (−2) = −6. 2 × (−2) = −4. 1 × (−2) = −2."),
                Frase("Y el resultado ~sube de 2 en 2~.", [.linea("M300 72Q334 100 300 130", .rosa), .linea("M300 138Q334 166 300 196", .rosa, en: 0.4)], ve: "Los resultados suben de 2 en 2."),
                Frase("Con cero deudas, *no debes nada*.", [.texto("0 × (-2) = 0", 171, 272, 48, .amarillo)], ve: "0 × (−2) = 0."),
            ]),
            Paso(frases: [
                Frase("¿Qué sigue? Para no romper la lista, *otra vez sube 2*.", [.texto("1 × (-2) = -2", 171, 90, 48), .texto("0 × (-2) = 0", 171, 158, 48), Trazo.texto("-1 × (-2) = 2", 171, 232, 50, .amarillo, en: 0.7).comoFijo], ve: "1 × (−2) = −2. 0 × (−2) = 0. −1 × (−2) = 2."),
                Frase("¡Al multiplicar dos ~negativos~ salió *un positivo*!", reglaDeSignos(false, false, y: 314), ve: "Negativo por negativo da positivo."),
            ], cara: .sorpresa, pose: .baja),
            Paso(frases: [
                Frase("Con dinero: *te quitan 3 deudas* de ~2 pesos~.", deudasTachadas.fijos, ve: "Tres deudas de 2 pesos, tachadas."),
                Frase("Ya no debes esos 6. Es como *ganar 6*.", [.texto("-3 × (-2) = 6", 171, 290, 58, .amarillo)], ve: "−3 × (−2) = 6."),
            ]),
            Paso(frases: [
                Frase("Al multiplicar, dos signos iguales dan *positivo*.", juntar(parDeSignos(true, true, y: 66), parDeSignos(false, false, y: 144, en: 0.8)).fijos, ve: "Positivo por positivo da positivo. Negativo por negativo da positivo."),
                Frase("Y dos signos distintos dan ~negativo~.", juntar([.linea("M40 205H302", .tenue, dura: 0.3)], parDeSignos(true, false, y: 266, en: 0.3), parDeSignos(false, true, y: 344, en: 1.1)), ve: "Positivo por negativo da negativo. Negativo por positivo da negativo."),
            ]),
            Paso(frases: [
                Frase("¿Cuánto es *−4 × (−3)*? Tócalo.", opciones(.texto("-4 × (-3)", 171, 78, 54, .amarillo), ["12", "-12", "-7"]), ve: "−4 × (−3). Abajo, 12, −12 y −7."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 162), (236, 246), (236, 330)], correcto: 0, marca: "sí",
                              bien: "¡Eso! 4 por 3 son 12, y los signos son iguales.", casi: "Casi. Multiplica, y luego mira si los signos son iguales.")),
            Paso(voz: .estela, frases: [
                Frase("Entonces −4 + (−3) también da positivo: menos y menos, más.", [.texto("-4 + (-3) = 7", 171, 220, 60, .rosa)], ve: "−4 + (−3) = 7."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Esa regla es *solo para multiplicar y dividir*.", [Trazo.texto("multiplicar y dividir", 146, 72, 28, .amarillo), .linea("M278 62l10 11l20-24", .amarillo, grosor: 6, en: 0.4, dura: 0.3), .texto("-4 × (-3) = 12", 171, 146, 50, en: 0.7)].fijos, ve: "Multiplicar y dividir, con una palomita. −4 × (−3) = 12."),
                Frase("Al ~sumar o restar~ no se usa: dos deudas son más deuda.", [.linea("M40 205H302", .tenue, dura: 0.3), .texto("sumar y restar", 146, 272, 28, .rosa, en: 0.2), .linea("M280 251l24 24M304 251l-24 24", .rosa, grosor: 6, en: 0.6, dura: 0.3), .texto("-4 + (-3) = -7", 171, 346, 50, en: 0.9)], ve: "Sumar y restar, con un tache. −4 + (−3) = −7."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Completa la lista", tipo: .escribir([Cuenta("1 × (−3) =", -3), Cuenta("0 × (−3) =", 0), Cuenta("−1 × (−3) =", 3)]),
                      guia: "Cada resultado sube 3.", casi: "Casi. Mira cuánto subió del anterior.", bien: "−3, 0 y 3: la lista no se rompe."),
            Ejercicio(instruccion: "¿Qué signo tiene el resultado de −5 × (−2)?", tipo: .elegir(["Positivo", "Negativo", "Ninguno"], correcta: 0),
                      guia: "¿Los signos son iguales o distintos?", casi: "Casi. Quitar 5 deudas te deja ganando.", bien: "Signos iguales: da 10, positivo."),
            Ejercicio(instruccion: "Escribe el resultado", tipo: .escribir([Cuenta("−2 × (−3) =", 6), Cuenta("−5 × (−4) =", 20), Cuenta("−1 × (−9) =", 9)]),
                      guia: "Multiplica sin signos y luego decide el signo.", casi: "Casi. Signos iguales: positivo.", bien: "6, 20 y 9."),
            Ejercicio(instruccion: "¿Cuál da un número negativo?", tipo: .elegir(["−6 × (−2)", "−6 × 2", "6 × 2"], correcta: 1),
                      guia: "Busca la que tiene signos distintos.", casi: "Casi. Con signos iguales sale positivo.", bien: "−6 × 2 = −12."),
            Ejercicio(instruccion: "Escribe cada resultado. ¡Hay × y también +!", tipo: .escribir([Cuenta("−7 × 2 =", -14), Cuenta("−3 × (−8) =", 24), Cuenta("−3 + (−8) =", -11)]),
                      guia: "Mira el signo de en medio: ¿multiplicas o sumas?", casi: "Casi. La regla de los signos no sirve para sumar.", bien: "¡Listo! Ya sabes cuándo sí y cuándo no."),
        ],
        apunte: Apunte(
            trazos: juntar([.texto("iguales", 58, 46, 26)], signo(true, 132, 37, 16), [.texto("-3 × (-2) = 6", 242, 46, 25), .linea("M20 72H314", .tenue), .texto("distintos", 58, 112, 26)], signo(false, 132, 103, 16), [.texto("3 × (-2) = -6", 242, 112, 25)]),
            descripcion: "Al multiplicar: signos iguales, positivo: −3 × (−2) = 6. Signos distintos, negativo: 3 × (−2) = −6.",
            ideas: [.init(titulo: "Al multiplicar, signos iguales: positivo.", detalle: "−3 × (−2) = 6"), .init(titulo: "Al multiplicar, signos distintos: negativo.", detalle: "−3 × 2 = −6")],
            errorComun: "Usar esta regla al sumar o restar: −4 + (−3) es −7, no 7."),
        sigue: "Sigue: repartir una deuda.")

    static let repartirDeudas = Leccion(
        titulo: "Repartir una deuda",
        saludo: "Entre 3 amigos deben 12 pesos. ¿Cuánto debe cada uno?",
        promesa: "Vas a dividir números con signo y a saber por qué.",
        idea: "Al dividir, los signos funcionan igual.",
        pasos: [
            Paso(frases: [
                Frase("La deuda es de ~12 pesos~ y son *3 amigos*.", [Trazo.texto("-12", 84, 160, 84, .rosa).comoFijo, Trazo.texto("÷", 178, 156, 66, en: 0.5).comoFijo, Trazo.texto("3", 256, 160, 84, .amarillo, en: 0.8).comoFijo], ve: "−12 ÷ 3."),
                Frase("A cada uno le tocan 4 de deuda: *menos 4*.", [.texto("= -4", 171, 290, 96, .amarillo)], ve: "= −4."),
            ]),
            Paso(frases: [
                Frase("¿Es cierto? Junta otra vez las *3 deudas de 4*.", [.texto("-4", 71, 120, 64, .amarillo), .texto("-4", 171, 120, 64, .amarillo, en: 0.4), .texto("-4", 271, 120, 64, .amarillo, en: 0.8)], ve: "−4, −4 y −4."),
                Frase("3 veces −4 es −12: ~volvió la deuda completa~.", [.texto("3 × (-4) = -12", 171, 260, 54, .rosa)], ve: "3 × (−4) = −12."),
            ]),
            Paso(frases: [
                Frase("Repartir y juntar son *contrarias*: una deshace a la otra.", juntar([.texto("-12", 52, 150, 50, .rosa), .texto("-4", 296, 150, 50, .amarillo)], [.texto("repartir ÷ 3", 172, 90, 30, .amarillo, en: 0.3), .linea("M98 116H248M232 104L250 116L232 128", .amarillo, en: 0.5), .texto("juntar × 3", 172, 200, 30, .rosa, en: 1.1), .linea("M248 150H98M114 138L96 150L114 162", .rosa, en: 1.3)]).fijos, ve: "Del −12 al −4, repartir entre 3. Del −4 al −12, juntar por 3."),
                Frase("Por eso dividir es preguntar: *¿3 por cuánto da −12?*", [.texto("3 × ¿? = -12", 171, 310, 56)], ve: "3 × ¿? = −12."),
            ]),
            Paso(frases: [
                Frase("Ahora *−12 ÷ (−3)*. Pregunto: ¿−3 por cuánto da −12?", [Trazo.texto("-12 ÷ (-3)", 171, 90, 60).comoFijo], ve: "−12 ÷ (−3)."),
                Frase("¿Por −4? No: signos iguales dan ~12, positivo~.", [.texto("-3 × (-4) = 12", 171, 190, 50, .rosa), .tacha(64, 278, y: 174, .gis, en: 0.8)], ve: "−3 × (−4) = 12, tachado."),
                Frase("¿Por 4? *Sí da −12*. Entonces la respuesta es 4.", [.texto("-3 × 4 = -12", 171, 280, 50, .amarillo), .texto("= 4", 171, 370, 70, .amarillo, en: 0.7)], ve: "−3 × 4 = −12. La respuesta es 4."),
            ]),
            Paso(frases: [
                Frase("Mira los signos: es la misma regla. *Iguales: positivo*…", [.texto("-12 ÷ (-3) = 4", 171, 120, 52, .amarillo), .texto("12 ÷ 3 = 4", 171, 190, 52, .amarillo, en: 0.5)], ve: "−12 ÷ (−3) = 4 y 12 ÷ 3 = 4."),
                Frase("…y ~distintos: negativo~.", [.texto("-12 ÷ 3 = -4", 171, 290, 52, .rosa), .texto("12 ÷ (-3) = -4", 171, 360, 52, .rosa, en: 0.5)], ve: "−12 ÷ 3 = −4 y 12 ÷ (−3) = −4."),
            ]),
            Paso(frases: [
                Frase("¿Cuánto es *15 ÷ (−5)*? Tócalo.", opciones(.texto("15 ÷ (-5)", 171, 78, 54, .amarillo), ["3", "-10", "-3"]), ve: "15 ÷ (−5). Abajo, 3, −10 y −3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(236, 162), (236, 246), (236, 330)], correcto: 2, marca: "sí",
                              bien: "¡Eso! −5 por −3 sí da 15.", casi: "Casi. ¿−5 por cuánto da 15?")),
            Paso(voz: .estela, frases: [
                Frase("¿Y cómo reparto −12 entre *−3 amigos*? ¡No hay menos 3!", [.texto("-12 ÷ (-3)", 171, 160, 64), .texto("¿-3 amigos?", 171, 290, 54, .rosa, en: 0.6)], ve: "−12 ÷ (−3). ¿−3 amigos?"),
            ], cara: .sorpresa, pose: .baja, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Ahí no repartes. Preguntas *cuántas deudas de 3* hay en una de 12.", [.texto("-3", 51, 130, 56, .amarillo), .texto("-3", 131, 130, 56, .amarillo, en: 0.4), .texto("-3", 211, 130, 56, .amarillo, en: 0.8), .texto("-3", 291, 130, 56, .amarillo, en: 1.2), .texto("juntas: -12", 171, 210, 42, en: 1.6)], ve: "−3, −3, −3 y −3. Juntas son −12."),
                Frase("Hay 4. Por eso −12 ÷ (−3) es ~4, positivo~.", [.texto("= 4", 171, 330, 90, .rosa)], ve: "= 4."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Reparte la deuda", tipo: .escribir([Cuenta("−10 ÷ 2 =", -5), Cuenta("−18 ÷ 3 =", -6), Cuenta("−20 ÷ 4 =", -5)]),
                      guia: "Repartir una deuda da deudas más chicas.", casi: "Casi. Siguen siendo deudas: van con menos.", bien: "−5, −6 y −5."),
            Ejercicio(instruccion: "¿Cuántas deudas de 5 hay en una de 30?", tipo: .elegir(["6", "−6", "−25"], correcta: 0),
                      guia: "Es −30 ÷ (−5). ¿−5 por cuánto da −30?", casi: "Casi. Cuenta cuántas veces cabe una deuda en la otra.", bien: "−5 × 6 = −30. Hay 6 deudas."),
            Ejercicio(instruccion: "Escribe el resultado", tipo: .escribir([Cuenta("−12 ÷ (−4) =", 3), Cuenta("20 ÷ (−5) =", -4), Cuenta("−9 ÷ (−1) =", 9)]),
                      guia: "Divide sin signos y luego decide el signo.", casi: "Casi. Iguales, positivo; distintos, negativo.", bien: "3, −4 y 9."),
            Ejercicio(instruccion: "Bajó 12 grados en 4 horas. ¿Y cada hora?", tipo: .elegir(["3", "−8", "−3"], correcta: 2),
                      guia: "Bajar 12 es −12. Repártelo en 4 horas.", casi: "Casi. −12 entre 4.", bien: "Bajó 3 grados cada hora: −3."),
            Ejercicio(instruccion: "Multiplica o divide: escribe cada resultado", tipo: .escribir([Cuenta("−6 × 3 =", -18), Cuenta("−24 ÷ (−6) =", 4), Cuenta("30 ÷ (−10) =", -3)]),
                      guia: "La regla de los signos es la misma.", casi: "Casi. Mira si los signos son iguales o distintos.", bien: "¡Muy bien! La regla es una sola."),
        ],
        apunte: Apunte(
            trazos: [.texto("iguales", 60, 52, 26, .amarillo), .texto("-12 ÷ (-3) = 4", 216, 54, 32, .amarillo), .texto("distintos", 60, 108, 26, .rosa), .texto("-12 ÷ 3 = -4", 216, 110, 32, .rosa)],
            descripcion: "Signos iguales: −12 ÷ (−3) = 4. Signos distintos: −12 ÷ 3 = −4.",
            ideas: [.init(titulo: "Los signos funcionan igual que al multiplicar.", detalle: "Iguales, positivo; distintos, negativo"), .init(titulo: "Dividir es preguntar «por cuánto».", detalle: "¿3 por cuánto da −12? Por −4")],
            errorComun: "Olvidar el signo: −12 ÷ 3 no es 4."),
        sigue: "Sigue: cómo saber si tu división está bien.")

    static let compruebaLaDivision = Leccion(
        titulo: "Comprueba tu división",
        saludo: "¿Te salió bien? Hoy aprendes a saberlo sin preguntar.",
        promesa: "Vas a revisar por tu cuenta cualquier división.",
        idea: "Multiplica de regreso: debe dar el primero.",
        pasos: [
            Paso(frases: [
                Frase("Hice −20 ÷ (−4) y me salió *5*. ¿Estará bien?", [Trazo.texto("-20 ÷ (-4) = 5", 171, 140, 54).comoFijo, .texto("¿5 o -5?", 171, 280, 62, .rosa, en: 0.7)], ve: "−20 ÷ (−4) = 5. ¿5 o −5?"),
                Frase("No hace falta adivinar: *se puede comprobar*."  , [.texto("compruébalo", 171, 372, 44, .amarillo)], ve: "Compruébalo."),
            ]),
            Paso(frases: [
                Frase("Al dividir, saliste del −20 y *llegaste al 5*.", viaje("÷ (-4)", ida: true, .amarillo).fijos, ve: "Una flecha va del −20 al 5: entre −4."),
                Frase("¿Cómo regresas? Con la contraria: *multiplica por −4*.", viaje("× (-4)", ida: false, .rosa).fijos, ve: "Otra flecha regresa del 5: por −4."),
                Frase("Si vuelves justo al −20, ~está bien~.", [.texto("¿llego al -20?", 171, 340, 48)], ve: "¿Llego al −20?"),
            ]),
            Paso(frases: [
                Frase("Paso a paso. Uno: toma *lo que te salió*, el 5.", [Trazo.texto("5", 60, 130, 72, .amarillo).comoFijo], ve: "5."),
                Frase("Dos: multiplícalo ~por el número entre el que dividiste~.", [Trazo.texto("× (-4)", 176, 130, 62, .rosa).comoFijo], ve: "5 × (−4)."),
                Frase("Tres: ¿da el primero? 5 por −4 es −20. *¡Sí!*", [.texto("= -20", 171, 230, 72), .palomita(171, 310, .amarillo, en: 0.7)], ve: "= −20, con una palomita."),
            ]),
            Paso(frases: [
                Frase("¿Y si me hubiera salido *−5*? Hago lo mismo.", [Trazo.texto("-5 × (-4)", 171, 120, 62).comoFijo], ve: "−5 × (−4)."),
                Frase("Da 20, y yo empecé con −20. ~No regresé~: ese no es.", [.texto("= 20", 171, 220, 72, .rosa), .tacha(108, 234, y: 198, .gis, en: 0.8)], ve: "= 20, tachado."),
                Frase("Así cachas hasta *un signo mal puesto*.", [.texto("20 no es -20", 171, 340, 50, .amarillo)], ve: "20 no es −20."),
            ]),
            Paso(frases: [
                Frase("Sirve con todas. ¿56 ÷ 8 es 7? *7 × 8 son 56*: sí.", [.texto("56 ÷ 8 = 7", 171, 110, 52), .texto("7 × 8 = 56", 171, 180, 52, .amarillo, en: 0.6)], ve: "56 ÷ 8 = 7. 7 × 8 = 56."),
                Frase("¿Y 54 ÷ 9 es 7? 7 × 9 son 63: ~no regresa~. Era 6.", [.texto("54 ÷ 9 = 7", 171, 290, 52), .texto("7 × 9 = 63", 171, 360, 52, .rosa, en: 0.6)], ve: "54 ÷ 9 = 7, pero 7 × 9 = 63."),
            ]),
            Paso(frases: [
                Frase("¿Con cuál compruebas *−18 ÷ 3 = −6*? Tócala.", juntar([.texto("-18 ÷ 3 = -6", 171, 78, 50, .amarillo)], zip(["-18 × 3", "-6 × 3", "-6 + 3"], 0...).map { .texto($0, 116, 178 + Double($1) * 84, 46, en: 0.5 + Double($1) * 0.2) }), ve: "−18 ÷ 3 = −6. Abajo, −18 × 3, −6 × 3 y −6 + 3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(262, 162), (262, 246), (262, 330)], correcto: 1, marca: "sí",
                              bien: "¡Eso! −6 por 3 regresa al −18.", casi: "Casi. Toma lo que salió, el −6, y multiplícalo por 3.")),
            Paso(voz: .estela, frases: [
                Frase("Entonces, ¿una multiplicación se comprueba dividiendo?", [.texto("4 × (-6) = -24", 171, 160, 54), .texto("¿÷?", 171, 290, 80, .rosa, en: 0.6)], ve: "4 × (−6) = −24. ¿Dividiendo?"),
            ], cara: .sorpresa, pose: .baja, boton: "¡Buena idea!", estelaSonrie: true),
            Paso(frases: [
                Frase("¡Sí! Son contrarias: *sirve de ida y de vuelta*.", [.texto("4 × (-6) = -24", 171, 120, 52)], ve: "4 × (−6) = −24."),
                Frase("−24 entre −6 regresa al 4: ~estaba bien~.", [.texto("-24 ÷ (-6) = 4", 171, 230, 52, .amarillo), .palomita(171, 310, .amarillo, en: 0.6)], ve: "−24 ÷ (−6) = 4, con una palomita."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Con cuál compruebas −8 ÷ 2 = −4?", tipo: .elegir(["−4 × 2 = −8", "4 × 2 = 8", "−8 × 2 = −16"], correcta: 0),
                      guia: "Multiplica lo que salió por el número que divide.", casi: "Casi. Debe volver a dar −8.", bien: "−4 por 2 regresa al −8."),
            Ejercicio(instruccion: "¿−28 ÷ 7 = −4? Multiplica de regreso", tipo: .escribir([Cuenta("−4 × 7 =", -28)]),
                      guia: "Si llegas al −28, la división está bien.", casi: "Casi. Signos distintos: negativo.", bien: "Regresaste al −28: está bien."),
            Ejercicio(instruccion: "¿Cuál división está mal?", tipo: .elegir(["−30 ÷ 6 = −5", "21 ÷ (−3) = −7", "−16 ÷ (−2) = −8"], correcta: 2),
                      guia: "Compruébalas: multiplica de regreso.", casi: "Casi. Esa sí regresa a su primer número.", bien: "−8 × (−2) da 16, no −16. Era 8."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "−36 ÷ 9 = 4, porque 4 × 9 = 36.", error: "36 no es −36: no regresó", otras: ["4 × 9 no da 36", "Debía sumar 4 y 9"],
                arregla: "Ahora arréglalo", .escribir([Cuenta("−36 ÷ 9 =", -4)]), guia: "¡Eso fue! ¿Qué número por 9 da −36?")),
                      guia: "Solo hay un error. ¿Regresó al primer número?", casi: "Casi. Signos distintos: negativo.", bien: "−4 × 9 = −36. Ahora sí regresa."),
            Ejercicio(instruccion: "Divide, y compruébalo en tu mente", tipo: .escribir([Cuenta("−42 ÷ 7 =", -6), Cuenta("−27 ÷ (−9) =", 3), Cuenta("40 ÷ (−8) =", -5)]),
                      guia: "Multiplica de regreso antes de comprobar.", casi: "Casi. Al multiplicar de regreso, no da el primero.", bien: "−6 × 7 = −42, 3 × (−9) = −27 y −5 × (−8) = 40."),
        ],
        apunte: Apunte(
            trazos: [.texto("-20", 52, 82, 40), .texto("5", 288, 82, 44, .amarillo), .linea("M92 56H252M236 44L254 56L236 68", .amarillo), .texto("÷ (-4)", 172, 42, 26, .amarillo), .linea("M252 88H92M108 76L90 88L108 100", .rosa), .texto("× (-4)", 172, 122, 26, .rosa)],
            descripcion: "Del −20 al 5 vas dividiendo entre −4. Del 5 al −20 regresas multiplicando por −4.",
            ideas: [.init(titulo: "Lo que salió, por el número que divide.", detalle: "−20 ÷ (−4) = 5: 5 × (−4) = −20"), .init(titulo: "Si no da el primero, hay un error.", detalle: "−5 × (−4) = 20: no era −5")],
            errorComun: "Comprobar sin ver el signo: 20 no es lo mismo que −20."),
        sigue: "Sigue: todo esto en problemas de verdad.")

    /// El camino entre el −20 y el 5: de ida se divide y de vuelta se multiplica.
    private static func viaje(_ cuenta: String, ida: Bool, _ tinta: Trazo.Tinta) -> [Trazo] {
        ida ? [.texto("-20", 56, 180, 56), .linea("M104 146H252M234 132L254 146L234 160", tinta, en: 0.4), .texto(cuenta, 178, 122, 36, tinta, en: 0.8), .texto("5", 292, 180, 60, .amarillo, en: 1.1)]
            : [.linea("M252 180H104M122 166L102 180L122 194", tinta), .texto(cuenta, 178, 232, 36, tinta, en: 0.4)]
    }

    // MARK: Dibujos

    /// El signo de un número, en su círculo: amarillo si es positivo y rosa si es negativo.
    /// Así no se confunde con los signos de la operación, que van sueltos y en blanco.
    private static func signo(_ positivo: Bool, _ x: Double, _ y: Double, _ r: Double, en inicio: Double = 0) -> [Trazo] {
        let l = r * 0.5, tinta: Trazo.Tinta = positivo ? .amarillo : .rosa
        let raya = "M\(x - l) \(y)H\(x + l)" + (positivo ? "M\(x) \(y - l)V\(y + l)" : "")
        return [.linea(Trazo.circulo(x, y, r), tinta, grosor: max(3, r * 0.13), en: inicio, dura: 0.4), .linea(raya, tinta, grosor: max(4, r * 0.24), en: inicio + 0.3, dura: 0.2)]
    }

    /// «positivo × negativo = negativo», cada signo con su nombre debajo.
    private static func reglaDeSignos(_ a: Bool, _ b: Bool, y: Double) -> [Trazo] {
        var r: [Trazo] = [.texto("×", 116, y + 13, 38, en: 0.5), .texto("=", 226, y + 13, 38, en: 1.1)]
        for (i, positivo) in [a, b, a == b].enumerated() {
            let x = 61 + Double(i) * 110, cuando = Double(i) * 0.6
            r += signo(positivo, x, y, 32, en: cuando)
            r.append(.texto(positivo ? "positivo" : "negativo", x, y + 64, 24, positivo ? .amarillo : .rosa, en: cuando + 0.2))
        }
        return r
    }

    /// Una multiplicación de signos en un renglón. Siempre con su ×: esta regla no sirve para sumar.
    private static func parDeSignos(_ a: Bool, _ b: Bool, y: Double, en inicio: Double = 0) -> [Trazo] {
        juntar(signo(a, 64, y, 28, en: inicio), [.texto("×", 118, y + 13, 38, en: inicio + 0.2)], signo(b, 172, y, 28, en: inicio + 0.3), [.texto("=", 226, y + 13, 38, en: inicio + 0.6)], signo(a == b, 280, y, 28, en: inicio + 0.8))
    }

    /// La cuenta arriba y tres respuestas para tocar.
    private static func opciones(_ cuenta: Trazo, _ respuestas: [String]) -> [Trazo] {
        var r = [cuenta]
        for (i, t) in respuestas.enumerated() { r.append(.texto(t, 116, 180 + Double(i) * 84, 58, en: 0.5 + Double(i) * 0.2)) }
        return r
    }

    private static let signos: [Trazo] = [.texto(">", 110, 184, 64, en: 0.6), .texto("<", 110, 268, 64, en: 0.8), .texto("=", 110, 352, 64, en: 1)]

    /// Tres amigos, cada uno con 2 papeles de deuda.
    private static let deudores: [Trazo] = {
        var r: [Trazo] = []
        for i in 0..<3 {
            let y = 84 + Double(i) * 96, t = Double(i) * 0.5
            r.append(.linea(Trazo.circulo(74, y, 26), .amarillo, en: t, dura: 0.4))
            r.append(.linea("M65 \(y - 6)v1M83 \(y - 6)v1M63 \(y + 7)Q74 \(y + 17) 85 \(y + 7)", .amarillo, en: t + 0.3, dura: 0.2))
            r += deudas(2, x: 150, y: y - 26, en: t + 0.2)
        }
        return r
    }()

    private static let deudasTachadas: [Trazo] = {
        var r: [Trazo] = []
        for i in 0..<3 {
            r += deudas(2, x: 22 + Double(i) * 104, y: 90, en: Double(i) * 0.3)
            r.append(.linea("M\(18 + i * 104) 146L\(116 + i * 104) 88", .amarillo, grosor: 6, en: 1.2 + Double(i) * 0.3, dura: 0.3))
        }
        return r
    }()

    /// Recta acostada; el cero va en amarillo.
    private static func acostada(y: Double, de menor: Int = -4, a mayor: Int = 4) -> [Trazo] {
        let paso = 300 / Double(mayor - menor)
        var r: [Trazo] = [.linea("M12 \(y)H330")]
        for k in menor...mayor {
            let x = 171 + Double(k) * paso, cuando = 0.2 + Double(k - menor) * 0.06
            r.append(.linea("M\(x) \(y - 9)v18", grosor: k == 0 ? 6 : 4, en: cuando, dura: 0.15))
            r.append(.texto("\(k)", x, y + 42, 28, k == 0 ? .amarillo : .gis, en: cuando))
        }
        return r
    }
}
