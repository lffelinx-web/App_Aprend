import Foundation

// Números con signo: sumar negativos, restar negativos y la vida real. Las demás están en LeccionBajoCero.swift y ClasesSignosNuevas.swift.
extension Leccion {
    static let sumarNegativos = Leccion(
        titulo: "¿Y si sumas un negativo?",
        saludo: "¡Hola de nuevo! Hoy vamos a juntar dinero con deudas.",
        promesa: "Vas a aprender a sumar cuando hay números negativos.",
        idea: "Sumar un negativo es bajar.",
        pasos: [
            Paso(frases: [
                Frase("Tienes *2 pesos* en la bolsa.", juntar(monedas(2, x: 100, y: 96), [.texto("tengo", 236, 108, 40, .amarillo, en: 0.9)]).fijos, ve: "Dos monedas de 1 peso: lo que tengo."),
                Frase("Pero debes ~5~. Si juntas todo, ¿cómo quedas?", juntar(deudas(5, x: 46, y: 210, en: 0), [.texto("debo", 171, 316, 40, .rosa, en: 1.2)]), ve: "Cinco papeles de −1: lo que debo."),
            ]),
            Paso(frases: [
                Frase("*Juntar* es sumar. Por eso lleva el signo más.",
                      [Trazo.texto("2 + (-5)", 171, 150, 84).comoFijo, .flecha(150, 240, 150, 172, en: 0.8), .texto("juntar", 118, 278, 34, .amarillo, en: 1.2)], ve: "2 + (−5). Una flecha señala el signo más: juntar."),
                Frase("Una ~deuda~ es un número negativo: debes 5, o sea menos 5.", [.flecha(238, 240, 238, 172, .rosa), .texto("deuda", 254, 278, 34, .rosa, en: 0.4)], ve: "Otra flecha señala el −5: la deuda."),
                Frase("El *paréntesis* solo separa los dos signos.", [.texto("+ (-", 171, 366, 60, .amarillo)], ve: "El signo más, un paréntesis y el signo menos."),
            ]),
            Paso(frases: [
                Frase("Salgo del 2 y *bajo 5 lugares*.", juntar(
                    Trazo.recta(x: 100, cero: 154, paso: 56, -3...2).fijos,
                    (0..<5).flatMap { Trazo.salto(x: 114, de: 42 + Double($0) * 56, a: 98 + Double($0) * 56, $0 + 1, en: 1.1 + Double($0) * 0.45) }), ve: "En la recta, cinco saltos hacia abajo, desde el 2 hasta el −3."),
                Frase("Llego a ~menos 3~: todavía debes 3 pesos.",
                      [.encerrar(x: 70, y: 322, .rosa, en: 0), .texto("2 + (-5)", 246, 236, 42, en: 0.6), .texto("= -3", 246, 296, 60, .rosa, en: 1.1)], ve: "El −3 encerrado. 2 + (−5) = −3."),
            ]),
            Paso(frases: [
                Frase("¿Y si ~ya debía 1~ y sumo otra deuda de 3?", juntar(
                    Trazo.recta(x: 100, cero: 72, paso: 68, -4...0).fijos,
                    [Trazo.encerrar(x: 70, y: 140, .amarillo, en: 1), .texto("-1 + (-3)", 246, 190, 42, en: 1.5)]), ve: "En la recta, el −1 encerrado. −1 + (−3)."),
                Frase("Bajo 3 más: ahora debo *4*.", juntar(
                    (0..<3).flatMap { Trazo.salto(x: 114, de: 140 + Double($0) * 68, a: 208 + Double($0) * 68, $0 + 1, en: Double($0) * 0.5) },
                    [.texto("= -4", 246, 254, 60, .amarillo, en: 1.6)]), ve: "Tres saltos hacia abajo, del −1 al −4. −1 + (−3) = −4."),
            ]),
            Paso(frases: [
                Frase("Sales del *1*. ¿Dónde termina 1 + (−4)? Toca el lugar.", juntar(
                    Trazo.recta(x: 130, cero: 104, paso: 62, -4...1, sin: [-2, -3, -4]),
                    [.encerrar(x: 100, y: 42, .amarillo, en: 1.1), .texto("1 + (-4)", 246, 206, 46, .amarillo, en: 1.7)]), ve: "Una recta con 1, 0, −1 y tres lugares vacíos más abajo. El 1 está encerrado."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(130, 228), (130, 290), (130, 352)], correcto: 1, marca: "-3",
                              bien: "¡Eso! Bajaste 4 lugares desde el 1 y llegaste a menos 3.", casi: "Casi. Empieza en el 1 y baja 4 lugares, uno por uno.")),
            Paso(voz: .vale, frases: [
                Frase("Si veo un signo más, el resultado siempre sube, ¿no?", [.texto("+", 110, 262, 170, .amarillo), .flecha(236, 290, 236, 120, .rosa, en: 0.6)], ve: "Un signo más y una flecha hacia arriba."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("No siempre. *Sumar* menos 5 y ~restar~ 5 llegan al mismo lugar.",
                      [.texto("2 + (-5) = -3", 171, 90, 52, .amarillo), .texto("2 - 5 = -3", 171, 170, 52, .rosa, en: 0.9)], ve: "2 + (−5) = −3 y 2 − 5 = −3."),
                Frase("Sumar un *positivo* sube. Sumar un ~negativo~ baja.",
                      [.linea("M40 206H302"), .texto("+ 5", 62, 316, 50, .amarillo, en: 0.6), .flecha(116, 340, 116, 256, en: 0.9), .texto("+ (-5)", 222, 316, 50, .rosa, en: 1.6), .flecha(302, 256, 302, 340, .rosa, en: 1.9)], ve: "+ 5 con una flecha hacia arriba. + (−5) con una flecha hacia abajo."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Sal del 2 y llega al −3 con pesas", tipo: .elevador(Elevador(inicio: 2, meta: -3, rango: -6...2, pieza: .pesa, marca: true)),
                      guia: "Cada pesa suma −1. Mira cómo se va escribiendo.", casi: "Te pasaste. Toca las pesas de arriba para quitar una.", bien: "2 + (−5) = −3. Cinco pesas bajan cinco pisos."),
            Ejercicio(instruccion: "Calcula −1 + (−3) con el elevador", tipo: .elevador(Elevador(inicio: -1, meta: -4, rango: -6...2, pieza: .pesa, marca: false)),
                      guia: "Pon las pesas que pide la suma y comprueba.", casi: "Casi. Sumar −3 es poner 3 pesas.", bien: "−1 + (−3) = −4. Ya estabas bajo cero y bajaste más."),
            Ejercicio(instruccion: "Debes $2 y pides otros $4. ¿Qué cuenta es?", tipo: .elegir(["−2 + (−4)", "−2 + 4", "2 + 4"], correcta: 0),
                      guia: "Las dos son deudas, y se juntan.", casi: "Casi. Pedir prestado también es una deuda.", bien: "−2 + (−4) = −6: debes 6 pesos."),
            Ejercicio(instruccion: "¿Cuál da lo mismo que 3\u{A0}+\u{A0}(−7)?", tipo: .elegir(["3 − 7", "3 + 7", "7 − 3"], correcta: 0),
                      guia: "Acuérdate: sumar un negativo es bajar.", casi: "Casi. Poner 7 pesas te baja 7 pisos desde el 3.", bien: "3 + (−7) = 3 − 7 = −4."),
            Ejercicio(instruccion: "Resuelve sin dibujo", tipo: .escribir([Cuenta("5 + (−8) =", -3), Cuenta("−2 + (−4) =", -6), Cuenta("−7 + 3 =", -4)]),
                      guia: "Piensa: ¿subes o bajas? ¿Cruzas el cero?", casi: "Casi. Cuenta los pisos desde el primer número.", bien: "¡Listo! Ya sumas con negativos sin dibujo."),
        ],
        apunte: Apunte(
            trazos: juntar(
                    rectaCorta(-4...2),
                    [.linea("M\(212 + 2 * 38) 62Q\(212 - 19) 6 \(212 - 3 * 38) 58M\(212 - 3 * 38 + 4) 42l-4 16 16-2", .rosa, grosor: 5), .texto("+ (-5)", 194, 28, 27, .rosa)]),
            descripcion: "En la recta, una flecha va del 2 al −3: sumar −5.",
            ideas: [.init(titulo: "Sumar un negativo es bajar.", detalle: "2 + (−5) = 2 − 5 = −3"), .init(titulo: "Sumar un positivo es subir.", detalle: "−4 + 6 = 2")],
            errorComun: "Creer que con el signo + siempre se sube."),
        sigue: "Sigue: ¿y si gastas más de lo que tienes?")

    static let restarNegativos = Leccion(
        titulo: "¿Y si restas un negativo?",
        saludo: "Hoy toca lo más raro: restar y terminar más arriba.",
        promesa: "Vas a entender por qué restar un negativo es lo mismo que sumar.",
        idea: "Restar un negativo es subir.",
        pasos: [
            Paso(frases: [
                Frase("Debes ~5 pesos~.", juntar([.texto("debo", 171, 90, 44, .rosa)], deudas(5, x: 46, y: 140, en: 0.5)).fijos, ve: "Cinco papeles de −1: lo que debo."),
                Frase("Te *perdonan 3*. ¿Quedas mejor o peor que antes?",
                      (0..<3).map { .linea("M\(46 + $0 * 52) 136L\(88 + $0 * 52) 196M\(88 + $0 * 52) 136L\(46 + $0 * 52) 196", .amarillo, grosor: 5, en: Double($0) * 0.5, dura: 0.4) }, ve: "Tres papeles de deuda tachados."),
            ]),
            Paso(frases: [
                Frase("*Quitar* es restar. Por eso lleva este signo menos.",
                      [Trazo.texto("-5 - (-3)", 171, 160, 80).comoFijo, .flecha(150, 250, 150, 182, en: 0.8), .texto("quitar", 112, 290, 34, .amarillo, en: 1.2)], ve: "−5 − (−3). Una flecha señala el signo de restar: quitar."),
                Frase("Y lo que te quitaron es una ~deuda~: un número negativo.", [.flecha(238, 250, 238, 182, .rosa), .texto("deuda", 254, 290, 34, .rosa, en: 0.4)], ve: "Otra flecha señala el −3: la deuda."),
            ]),
            Paso(frases: [
                Frase("Debías 5. Quitar 3 de deuda te *sube 3 lugares*.", juntar(
                    Trazo.recta(x: 100, cero: 54, paso: 60, -5...0).fijos,
                    (0..<3).flatMap { Trazo.salto(x: 114, de: 354 - Double($0) * 60, a: 294 - Double($0) * 60, $0 + 1, en: 1.2 + Double($0) * 0.7) }), ve: "En la recta, tres saltos hacia arriba, desde el −5 hasta el −2."),
                Frase("Llego a ~menos 2~: ahora solo debes 2.",
                      [.encerrar(x: 70, y: 174, .rosa, en: 0), .texto("-5 - (-3)", 246, 160, 42, en: 0.6), .texto("= -2", 246, 220, 60, .rosa, en: 1.1)], ve: "El −2 encerrado. −5 − (−3) = −2."),
            ]),
            Paso(frases: [
                Frase("Sales del *menos 4*. ¿Dónde termina −4 − (−2)? Toca el lugar.", juntar(
                    Trazo.recta(x: 130, cero: 48, paso: 62, -5...0, sin: [-1, -2, -3]),
                    [.encerrar(x: 100, y: 296, .amarillo, en: 1.1), .texto("-4 - (-2)", 246, 180, 42, .amarillo, en: 1.7)]), ve: "Una recta con 0, tres lugares vacíos, −4 y −5. El −4 está encerrado."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(130, 110), (130, 172), (130, 234)], correcto: 1, marca: "-2",
                              bien: "¡Eso! Quitaste 2 pesas y subiste a menos 2.", casi: "Casi. Quitar pesas sube: desde menos 4, sube 2 lugares.")),
            Paso(voz: .vale, frases: [
                Frase("¿Cómo va a crecer un número si le estoy restando?", [.texto("restar", 171, 130, 64), .flecha(171, 320, 171, 170, .rosa, en: 0.6)], ve: "La palabra restar y una flecha hacia arriba."),
            ], cara: .piensa, pose: .barbilla, boton: "Explícame"),
            Paso(frases: [
                Frase("Porque le quitas algo que lo jalaba *hacia abajo*.",
                      [.texto("deuda", 171, 90, 44, .rosa), .linea("M118 78H224", .amarillo, grosor: 6, en: 0.6, dura: 0.4), .flecha(171, 190, 171, 116, en: 1.1)], ve: "La palabra deuda, tachada, y una flecha hacia arriba."),
                Frase("*Restar* menos 3 y ~sumar~ 3 llegan al mismo lugar.",
                      [.texto("-5 - (-3) = -2", 171, 274, 50, .amarillo), .texto("-5 + 3 = -2", 171, 350, 50, .rosa, en: 0.9)], ve: "−5 − (−3) = −2 y −5 + 3 = −2."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Sube del −2 al 1 quitando pesas", tipo: .elevador(Elevador(inicio: -2, meta: 1, rango: -5...3, pieza: .pesa, accion: .quitar, marca: true)),
                      guia: "Toca una pesa para quitarla. Con menos peso, sube.", casi: "Te pasaste. Toca las tachadas para regresar una.", bien: "−2 − (−3) = 1. Quitaste 3 pesas y subiste 3."),
            Ejercicio(instruccion: "Calcula −5 − (−2) quitando pesas", tipo: .elevador(Elevador(inicio: -5, meta: -3, rango: -6...2, pieza: .pesa, accion: .quitar, marca: false)),
                      guia: "Quita las pesas que dice la resta y comprueba.", casi: "Casi. Restar −2 es quitar 2 pesas.", bien: "−5 − (−2) = −3. Subiste, aunque sigues bajo cero."),
            Ejercicio(instruccion: "Calcula −1 − (−4) quitando pesas", tipo: .elevador(Elevador(inicio: -1, meta: 3, rango: -3...5, pieza: .pesa, accion: .quitar, marca: false)),
                      guia: "¿Hacia dónde irá? ¿Cruzará el cero?", casi: "Casi. Restar −4 es quitar 4 pesas.", bien: "−1 − (−4) = 3. Subiste y cruzaste el cero."),
            Ejercicio(instruccion: "¿Cuál da lo mismo que −6\u{A0}−\u{A0}(−4)?", tipo: .elegir(["−6 − 4", "−6 + 4", "6 + 4"], correcta: 1),
                      guia: "Quitar una deuda es como ganar dinero.", casi: "Casi. Quitar 4 pesas te sube 4 pisos.", bien: "−6 − (−4) = −6 + 4 = −2."),
            Ejercicio(instruccion: "Resuelve sin dibujo", tipo: .escribir([Cuenta("−3 − (−5) =", 2), Cuenta("4 − (−2) =", 6), Cuenta("−1 − 6 =", -7)]),
                      guia: "Primero decide: ¿quitas pesas o quitas globos?", casi: "Casi. Quitar pesas sube; quitar globos baja.", bien: "¡Listo! Ya restas negativos sin dibujo."),
        ],
        apunte: Apunte(
            trazos: juntar(
                    rectaCorta(-6...0, cero: 278),
                    [.linea("M\(278 - 5 * 38) 62Q\(278 - 3.5 * 38) 6 \(278 - 2 * 38) 58M\(278 - 2 * 38 - 16) 56l16 2-4-16", .amarillo, grosor: 5), .texto("- (-3)", 278 - 3.5 * 38, 28, 27, .amarillo)]),
            descripcion: "En la recta, una flecha sube del −5 al −2: restar −3.",
            ideas: [.init(titulo: "Restar un negativo es subir.", detalle: "−5 − (−3) = −5 + 3 = −2"), .init(titulo: "Restar un positivo es bajar.", detalle: "1 − 4 = −3")],
            errorComun: "Creer que restar siempre hace más chico el resultado."),
        sigue: "Sigue: ¿y si debes lo mismo varias veces?")

    static let negativosEnLaVida = Leccion(
        titulo: "Negativos en la vida real",
        saludo: "Ya tienes las herramientas. Hoy las usamos fuera del pizarrón.",
        promesa: "Vas a convertir una historia en una cuenta y a resolverla por pasos.",
        idea: "Primero la historia, luego la cuenta.",
        pasos: [
            Paso(frases: [
                Frase("Un buzo está *4 metros* bajo el mar.", juntar(
                    [.linea("M20 70Q50 50 80 70Q110 90 140 70Q170 50 200 70Q230 90 260 70Q290 50 322 70", grosor: 5, dura: 0.8)],
                    buzo(x: 96, y: 196),
                    [.linea("M206 84V196M194 84h24M194 196h24", .amarillo, en: 1.8, dura: 0.5), .texto("4 m", 268, 152, 40, .amarillo, en: 2.2)]).fijos, ve: "Un buzo 4 metros bajo la superficie."),
                Frase("*Sube 3* y luego ~baja 5~. ¿Dónde quedó?",
                      [.flecha(96, 392, 96, 324), .texto("3", 134, 376, 48, .amarillo, en: 0.4), .flecha(212, 324, 212, 392, .rosa, en: 1.1), .texto("5", 250, 376, 48, .rosa, en: 1.5)], ve: "Una flecha hacia arriba con un 3 y otra hacia abajo con un 5."),
            ]),
            Paso(frases: [
                Frase("El nivel del mar es el cero. Estar ~abajo~ es negativo.", [.texto("bajo el mar 4", 24, 100, 34, ancla: .inicio), .texto("-4", 296, 104, 48, .rosa, en: 0.8)], ve: "Bajo el mar 4 es −4."),
                Frase("*Subir* se suma y ~bajar~ se resta.", [.texto("sube 3", 24, 180, 34, ancla: .inicio), .texto("+ 3", 296, 184, 48, .amarillo, en: 0.5), .texto("baja 5", 24, 260, 34, ancla: .inicio, en: 1.3), .texto("- 5", 296, 264, 48, .rosa, en: 1.8)], ve: "Sube 3 es + 3. Baja 5 es − 5."),
                Frase("Y así, la historia ya es *una cuenta*.", [.linea("M24 290H320"), .texto("-4 + 3 - 5", 171, 356, 58, .amarillo, en: 0.5)], ve: "−4 + 3 − 5."),
            ]),
            Paso(frases: [
                Frase("Voy de izquierda a derecha: *menos 4 más 3* es menos 1.",
                      [Trazo.texto("-4 + 3 - 5", 171, 110, 60), .linea("M62 130Q62 156 128 156Q196 156 196 130", .amarillo, en: 0.8), .texto("-1", 128, 224, 64, .amarillo, en: 1.6)].fijos, ve: "−4 + 3 − 5. Debajo de −4 + 3 dice −1."),
                Frase("Todavía falta ~restar 5~.", [.texto("- 5", 236, 224, 64, .rosa), .texto("= ?", 171, 330, 70, en: 0.8)], ve: "−1 − 5 es igual a un signo de interrogación."),
            ]),
            Paso(frases: [
                Frase("El buzo va en *menos 1* y baja 5. Toca el lugar donde quedó.", juntar(
                    Trazo.recta(x: 130, cero: 28, paso: 50, -7...0, sin: [-5, -6, -7]),
                    [.encerrar(x: 100, y: 78, .amarillo, en: 1.3), .texto("-1 - 5", 250, 190, 52, .amarillo, en: 1.9)]), ve: "Una recta con 0, −1, −2, −3, −4 y tres lugares vacíos más abajo. El −1 está encerrado."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(130, 278), (130, 328), (130, 378)], correcto: 1, marca: "-6",
                              bien: "¡Eso! El buzo quedó a 6 metros bajo el mar.", casi: "Casi. Sal de menos 1 y baja 5 lugares.")),
            Paso(voz: .vale, frases: [
                Frase("¿Y si junto primero los cambios? *Subir 3 y bajar 5* es bajar 2.", [.texto("+3 - 5 = -2", 171, 150, 56, .amarillo), .texto("-4 - 2 = ?", 171, 270, 56, en: 1)], ve: "3 − 5 = −2. Después, −4 − 2."),
            ], cara: .sorpresa, pose: .baja, boton: "¿Se vale?", valeSonrie: true),
            Paso(frases: [
                Frase("¡Muy buena idea, Vale! También da *menos 6*.",
                      [Trazo.texto("paso a paso", 171, 70, 30, .amarillo), .texto("-4 + 3 - 5 = -6", 171, 126, 46, en: 0.4), .texto("juntando cambios", 171, 226, 30, .amarillo, en: 1.4), .texto("-4 - 2 = -6", 171, 282, 46, en: 1.8)].fijos, ve: "Paso a paso: −4 + 3 − 5 = −6. Juntando cambios: −4 − 2 = −6."),
                Frase("Hay más de ~un camino~ correcto.", [.linea("M130 350l24 26 50-54", .rosa, grosor: 9)], ve: "Una palomita."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Estaba a −2 °C y subió 7. ¿Qué cuenta es?", tipo: .elegir(["−2 − 7", "2 + 7", "−2 + 7"], correcta: 2),
                      guia: "Busca dos cosas: dónde empieza y qué cambió.", casi: "Casi. Empieza bajo cero y luego sube.", bien: "−2 + 7 = 5. La temperatura llegó a 5 grados."),
            Ejercicio(instruccion: "¿En qué se equivocó Vale?", tipo: .corregir(Correccion(
                dice: "Hice 2 + (−4) y me salió 6.", dibujo: ("signos", TemaSignos.v(2, TemaSignos.sumar, 4)), error: "Puso globos en vez de pesas", otras: ["Contó mal los pisos", "Salió de otro piso"],
                arregla: "Ahora arréglalo: 2 + (−4)", .elevador(Elevador(inicio: 2, meta: -2, rango: -6...3, pieza: .pesa, marca: false)), guia: "¡Eso fue! Pon las pesas que van y comprueba.")),
                      guia: "Solo hay un error. Mira qué puso en el elevador.", casi: "Casi. Compara la cuenta con lo que hizo.", bien: "2 + (−4) = −2. Vale ya no se equivoca."),
            Ejercicio(instruccion: "Bajas 3 metros por minuto. ¿Y en 4 minutos?", tipo: .elegir(["−7", "−12", "12"], correcta: 1),
                      guia: "Bajar 3 es −3, y pasa 4 veces.", casi: "Casi. Es 4 × (−3).", bien: "4 × (−3) = −12: estás 12 metros más abajo."),
            Ejercicio(instruccion: "Debes $8 y pagas $5. ¿Cómo quedas?", tipo: .escribir([Cuenta("−8 + 5 =", -3)]),
                      guia: "Pagar una parte de la deuda te sube.", casi: "Casi. Desde −8 sube 5 lugares.", bien: "Quedas en −3: todavía debes 3 pesos."),
            Ejercicio(instruccion: "Resuelve paso a paso", tipo: .escribir([Cuenta("−3 + 8 − 6 =", -1), Cuenta("2 − 9 + 4 =", -3)]),
                      guia: "Ve de izquierda a derecha, un cambio a la vez.", casi: "Casi. Resuelve primero los dos primeros números.", bien: "¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: [.texto("historia", 84, 44, 32, .amarillo), .flecha(148, 34, 190, 34), .texto("cuenta", 252, 44, 32, .amarillo), .texto("está a -4", 84, 90, 28), .texto("-4", 252, 90, 32), .texto("sube 3, baja 5", 88, 126, 25), .texto("+ 3 - 5", 252, 126, 32)],
            descripcion: "De la historia a la cuenta: está a −4, sube 3 y baja 5 se escribe −4 + 3 − 5.",
            ideas: [.init(titulo: "Bajo cero, deber o hundirse: negativo.", detalle: "4 metros bajo el mar: −4"), .init(titulo: "Subir, ganar o pagar: se suma.", detalle: "−8 + 5 = −3")],
            errorComun: "Hacer la cuenta sin leer toda la historia."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    // MARK: Dibujos

    static func monedas(_ cuantas: Int, x: Double, y: Double) -> [Trazo] {
        (0..<cuantas).flatMap { i -> [Trazo] in
            let cx = x - 30 + Double(i) * 64
            return [.linea("M\(cx - 26) \(y)Q\(cx - 26) \(y - 26) \(cx) \(y - 26)Q\(cx + 26) \(y - 26) \(cx + 26) \(y)Q\(cx + 26) \(y + 26) \(cx) \(y + 26)Q\(cx - 26) \(y + 26) \(cx - 26) \(y)", .amarillo, en: Double(i) * 0.3),
                    .texto("$1", cx, y + 10, 28, .amarillo, en: 0.3 + Double(i) * 0.3)]
        }
    }

    static func deudas(_ cuantas: Int, x: Double, y: Double, en inicio: Double) -> [Trazo] {
        (0..<cuantas).flatMap { i -> [Trazo] in
            let px = x + Double(i) * 52
            return [.linea("M\(px) \(y)h42v52h-42z", .rosa, en: inicio + Double(i) * 0.15, dura: 0.3), .texto("-1", px + 20, y + 36, 28, .rosa, en: inicio + 0.2 + Double(i) * 0.15)]
        }
    }

    private static func buzo(x: Double, y: Double) -> [Trazo] {
        [.linea("M\(x - 20) \(y)Q\(x - 20) \(y - 22) \(x) \(y - 22)Q\(x + 20) \(y - 22) \(x + 20) \(y)Q\(x + 20) \(y + 20) \(x) \(y + 20)Q\(x - 20) \(y + 20) \(x - 20) \(y)", en: 0.8),
         .linea("M\(x - 12) \(y - 4)h24", .amarillo, grosor: 10, en: 1.1, dura: 0.2),
         .linea("M\(x) \(y + 20)V\(y + 62)M\(x - 26) \(y + 36)L\(x) \(y + 30)L\(x + 26) \(y + 38)M\(x) \(y + 62)L\(x - 18) \(y + 88)M\(x) \(y + 62)L\(x + 18) \(y + 86)", en: 1.2),
         .linea("M\(x + 34) \(y - 30)q6-6 10 0M\(x + 40) \(y - 54)q8-8 13 0", en: 1.5, dura: 0.4)]
    }

    /// Recta horizontal para los apuntes, de 334 × 138.
    static func rectaCorta(_ numeros: ClosedRange<Int>, cero: Int = 212) -> [Trazo] {
        numeros.reduce(into: [.linea("M14 80H320M306 68l14 12-14 12")]) { r, k in
            r.append(.linea("M\(cero + k * 38) 71v18", grosor: k == 0 ? 6 : 4, dura: 0.2))
            r.append(.texto("\(k)", Double(cero + k * 38 - (k < 0 ? 4 : 0)), 120, 27, k == 0 ? .amarillo : .gis))
        }
    }
}
