import Foundation

// Números con signo, clases 2, 3 y 4. La primera está en LeccionBajoCero.swift.
extension Leccion {
    static let sumarNegativos = Leccion(
        titulo: "¿Y si sumas un negativo?",
        saludo: "¡Hola de nuevo! Hoy vamos a juntar dinero con deudas.",
        promesa: "Vas a aprender a sumar cuando hay números negativos.",
        idea: "Sumar un negativo es bajar.",
        pasos: [
            Paso(subtitulo: "Tienes 2 pesos y debes 5. Si juntas las dos cosas, ¿cómo quedas?",
                 trazos: juntar(
                    monedas(2, x: 100, y: 96),
                    [.texto("tengo 2", 236, 108, 38, .amarillo, en: 0.8)],
                    deudas(5, x: 46, y: 200, en: 1.4),
                    [.texto("debo 5", 171, 290, 38, .rosa, en: 2.4), .texto("¿cómo quedo?", 171, 366, 38, en: 3)]),
                 descripcion: "Dos monedas: tengo 2. Cinco papeles de deuda: debo 5. ¿Cómo quedo?"),
            Paso(subtitulo: "Una deuda es un número negativo, y juntar es sumar. Por eso se escribe así.",
                 trazos: [.texto("2 + (-5)", 171, 150, 84), .flecha(150, 240, 150, 172, en: 0.8), .texto("juntar", 118, 278, 32, .amarillo, en: 1),
                          .flecha(238, 240, 238, 172, .rosa, en: 1.6), .texto("la deuda", 250, 278, 32, .rosa, en: 1.8),
                          .texto("( ) separa los signos", 171, 356, 28, en: 2.8)],
                 descripcion: "2 + (−5). El signo más es juntar y −5 es la deuda. El paréntesis separa los signos."),
            Paso(subtitulo: "Salgo del 2 y bajo 5 lugares: 1, 0, menos 1, menos 2 y menos 3.",
                 trazos: juntar(
                    Trazo.recta(x: 100, cero: 154, paso: 56, -3...2),
                    (0..<5).flatMap { Trazo.salto(x: 114, de: 42 + Double($0) * 56, a: 98 + Double($0) * 56, $0 + 1, en: 1.2 + Double($0) * 0.6) },
                    [.encerrar(x: 70, y: 322, .amarillo, en: 4.4), .texto("quedas en", 246, 230, 32, en: 4.9), .texto("-3", 246, 292, 64, .amarillo, en: 5.1), .texto("debes 3", 246, 334, 30, en: 5.4)]),
                 descripcion: "En la recta, cinco saltos hacia abajo desde 2 hasta −3. Quedas en −3: debes 3."),
            Paso(subtitulo: "¿Dónde termina 1 + (−4)? Toca el lugar.", cara: .anima, pose: .baja,
                 trazos: juntar(
                    Trazo.recta(x: 130, cero: 104, paso: 62, -4...1, sin: [-2, -3, -4]),
                    [.encerrar(x: 100, y: 42, .amarillo, en: 0.9), .texto("sales de", 246, 40, 28, en: 1), .texto("aquí", 246, 70, 28, en: 1),
                                                                                          .texto("1 + (-4)", 246, 206, 44, .amarillo, en: 1.4)]),
                 descripcion: "Una recta con 1, 0, −1 y tres lugares vacíos más abajo.",
                 toque: .init(lugares: [(130, 228), (130, 290), (130, 352)], correcto: 1, marca: "-3",
                              bien: "¡Eso! Bajaste 4 lugares desde el 1 y llegaste a menos 3.", casi: "Casi. Empieza en el 1 y baja 4 lugares, uno por uno.")),
            Paso(voz: .vale, subtitulo: "Si veo un signo más, el resultado siempre sube, ¿no?", cara: .piensa, pose: .barbilla,
                 trazos: [.texto("+", 100, 200, 150, .amarillo), .flecha(230, 250, 230, 90, .rosa, en: 0.6), .texto("¿siempre sube?", 171, 340, 40, en: 1)],
                 descripcion: "Un signo más y una flecha hacia arriba. ¿Siempre sube?", boton: "¿Tiene razón?"),
            Paso(subtitulo: "No siempre. Sumar un positivo sube; sumar un negativo baja, igual que restar.",
                 trazos: [.texto("2 + (-5) = -3", 171, 110, 52), .texto("2 - 5 = -3", 171, 200, 52, en: 0.8), .linea("M40 232H302", .amarillo, en: 1.6),
                          .texto("¡dan lo mismo!", 171, 290, 42, .amarillo, en: 1.8), .texto("sumar deuda = perder", 171, 352, 30, .rosa, en: 2.6)],
                 descripcion: "2 + (−5) = −3 y 2 − 5 = −3 dan lo mismo.", boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Sal del 2 y llega al −3 con pesas", tipo: .elevador(Elevador(inicio: 2, meta: -3, rango: -6...2, pieza: .pesa, marca: true)),
                      guia: "Cada pesa suma −1. Mira cómo se va escribiendo.", casi: "Te pasaste. Toca las pesas de arriba para quitar una.", bien: "2 + (−5) = −3. Cinco pesas bajan cinco pisos."),
            Ejercicio(instruccion: "Calcula −1 + (−3) con el elevador", tipo: .elevador(Elevador(inicio: -1, meta: -4, rango: -6...2, pieza: .pesa, marca: false)),
                      guia: "Pon las pesas que pide la suma y comprueba.", casi: "Casi. Sumar −3 es poner 3 pesas.", bien: "−1 + (−3) = −4. Ya estabas bajo cero y bajaste más."),
            Ejercicio(instruccion: "Calcula −4 + 6 con el elevador", tipo: .elevador(Elevador(inicio: -4, meta: 2, rango: -5...3, pieza: .globo, marca: false)),
                      guia: "Ahora sumas un positivo: pon globos y comprueba.", casi: "Casi. Sumar 6 es poner 6 globos.", bien: "−4 + 6 = 2. Cuatro pisos hasta el cero y dos más."),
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
        sigue: "Sigue: ¿qué pasa si te perdonan una deuda?")

    static let restarNegativos = Leccion(
        titulo: "¿Y si restas un negativo?",
        saludo: "Hoy toca lo más raro: restar y terminar más arriba.",
        promesa: "Vas a entender por qué restar un negativo es lo mismo que sumar.",
        idea: "Restar un negativo es subir.",
        pasos: [
            Paso(subtitulo: "Debes 5 pesos y te perdonan 3. ¿Quedas mejor o peor que antes?",
                 trazos: juntar(
                    [.texto("debo 5", 171, 80, 44, .rosa)],
                    deudas(5, x: 46, y: 130, en: 0.5),
                    (0..<3).map { .linea("M\(46 + $0 * 52) 126L\(88 + $0 * 52) 186M\(88 + $0 * 52) 126L\(46 + $0 * 52) 186", .amarillo, grosor: 5, en: 2 + Double($0) * 0.4, dura: 0.3) },
                    [.texto("me perdonan 3", 171, 260, 40, .amarillo, en: 3.3), .texto("¿mejor o peor?", 171, 340, 38, en: 4)]),
                 descripcion: "Cinco papeles de deuda, tres de ellos tachados: me perdonan 3."),
            Paso(subtitulo: "Quitar es restar. Y lo que te quitaron fue una deuda, un número negativo.",
                 trazos: [.texto("-5 - (-3)", 171, 150, 80), .flecha(150, 240, 150, 172, en: 0.8), .texto("quitar", 118, 278, 32, .amarillo, en: 1),
                          .flecha(238, 240, 238, 172, .rosa, en: 1.6), .texto("la deuda", 250, 278, 32, .rosa, en: 1.8)],
                 descripcion: "−5 − (−3). El segundo signo menos es quitar y −3 es la deuda."),
            Paso(subtitulo: "Debías 5 y ahora debes 2. Quitar 3 de deuda te subió 3 lugares.",
                 trazos: juntar(
                    Trazo.recta(x: 100, cero: 54, paso: 60, -5...0),
                    (0..<3).flatMap { Trazo.salto(x: 114, de: 354 - Double($0) * 60, a: 294 - Double($0) * 60, $0 + 1, en: 1.2 + Double($0) * 0.7) },
                    [.encerrar(x: 70, y: 174, .amarillo, en: 3.4), .texto("quedas en", 246, 150, 32, en: 3.9), .texto("-2", 246, 212, 64, .amarillo, en: 4.1), .flecha(246, 350, 246, 240, .rosa, en: 4.6)]),
                 descripcion: "En la recta, tres saltos hacia arriba desde −5 hasta −2."),
            Paso(subtitulo: "¿Dónde termina −4 − (−2)? Toca el lugar.", cara: .anima, pose: .baja,
                 trazos: juntar(
                    Trazo.recta(x: 130, cero: 48, paso: 62, -5...0, sin: [-1, -2, -3]),
                    [.encerrar(x: 100, y: 296, .amarillo, en: 0.9), .texto("sales de", 246, 290, 28, en: 1), .texto("aquí", 246, 320, 28, en: 1),
                                                                                          .texto("-4 - (-2)", 246, 180, 42, .amarillo, en: 1.4)]),
                 descripcion: "Una recta con 0, tres lugares vacíos, −4 y −5.",
                 toque: .init(lugares: [(130, 110), (130, 172), (130, 234)], correcto: 1, marca: "-2",
                              bien: "¡Eso! Quitaste 2 pesas y subiste a menos 2.", casi: "Casi. Quitar pesas sube: desde menos 4, sube 2 lugares.")),
            Paso(voz: .vale, subtitulo: "¿Cómo va a crecer un número si le estoy restando?", cara: .piensa, pose: .barbilla,
                 trazos: [.texto("restar", 171, 120, 60), .flecha(171, 270, 171, 160, .amarillo, en: 0.6), .texto("¿sube?", 171, 340, 60, .rosa, en: 1)],
                 descripcion: "La palabra restar y una flecha hacia arriba. ¿Sube?", boton: "Explícame"),
            Paso(subtitulo: "Porque le quitas algo que lo jalaba hacia abajo. Es igual que sumar.",
                 trazos: [.texto("-5 - (-3) = -2", 171, 110, 50), .texto("-5 + 3 = -2", 171, 200, 50, en: 0.8), .linea("M40 232H302", .amarillo, en: 1.6),
                          .texto("¡dan lo mismo!", 171, 290, 42, .amarillo, en: 1.8), .texto("quitar deuda = ganar", 171, 352, 30, .rosa, en: 2.6)],
                 descripcion: "−5 − (−3) = −2 y −5 + 3 = −2 dan lo mismo.", boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Sube del −2 al 1 quitando pesas", tipo: .elevador(Elevador(inicio: -2, meta: 1, rango: -5...3, pieza: .pesa, accion: .quitar, marca: true)),
                      guia: "Toca una pesa para quitarla. Con menos peso, sube.", casi: "Te pasaste. Toca las tachadas para regresar una.", bien: "−2 − (−3) = 1. Quitaste 3 pesas y subiste 3."),
            Ejercicio(instruccion: "Calcula −5 − (−2) quitando pesas", tipo: .elevador(Elevador(inicio: -5, meta: -3, rango: -6...2, pieza: .pesa, accion: .quitar, marca: false)),
                      guia: "Quita las pesas que dice la resta y comprueba.", casi: "Casi. Restar −2 es quitar 2 pesas.", bien: "−5 − (−2) = −3. Subiste, aunque sigues bajo cero."),
            Ejercicio(instruccion: "Calcula 1 − 4 quitando globos", tipo: .elevador(Elevador(inicio: 1, meta: -3, rango: -6...2, pieza: .globo, accion: .quitar, marca: false)),
                      guia: "Aquí restas un positivo. ¿Hacia dónde irá?", casi: "Casi. Restar 4 es quitar 4 globos.", bien: "1 − 4 = −3. Quitar globos sí te hace bajar."),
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
        sigue: "Sigue: usar todo esto en problemas de verdad.")

    static let negativosEnLaVida = Leccion(
        titulo: "Negativos en la vida real",
        saludo: "Ya tienes las herramientas. Hoy las usamos fuera del pizarrón.",
        promesa: "Vas a convertir una historia en una cuenta y a resolverla por pasos.",
        idea: "Primero la historia, luego la cuenta.",
        pasos: [
            Paso(subtitulo: "Un buzo está 4 metros bajo el mar. Sube 3 y luego baja 5. ¿Dónde quedó?",
                 trazos: juntar(
                    [.linea("M20 90Q50 70 80 90Q110 110 140 90Q170 70 200 90Q230 110 260 90Q290 70 322 90", grosor: 5, dura: 0.8), .texto("0", 300, 72, 32, .amarillo, en: 0.6)],
                    buzo(x: 96, y: 226),
                    [.texto("4 metros", 236, 200, 34, en: 1.6), .texto("bajo el mar", 236, 236, 34, en: 1.6), .texto("sube 3, baja 5", 171, 350, 40, .amarillo, en: 2.4)]),
                 descripcion: "Un buzo 4 metros bajo el nivel del mar. Sube 3 y baja 5."),
            Paso(subtitulo: "Primero traduzco. El nivel del mar es el cero: arriba se suma y abajo se resta.",
                 trazos: [.texto("bajo el mar 4", 24, 100, 34, ancla: .inicio), .texto("-4", 296, 104, 46, .rosa, en: 0.5), .texto("sube 3", 24, 190, 34, ancla: .inicio, en: 1.2), .texto("+ 3", 296, 194, 46, .amarillo, en: 1.7),
                          .texto("baja 5", 24, 280, 34, ancla: .inicio, en: 2.4), .texto("- 5", 296, 284, 46, .rosa, en: 2.9), .linea("M24 306H320", en: 3.6), .texto("-4 + 3 - 5", 171, 364, 52, en: 3.9)],
                 descripcion: "Bajo el mar 4 es −4, sube 3 es + 3 y baja 5 es − 5. La cuenta es −4 + 3 − 5."),
            Paso(subtitulo: "Después resuelvo por partes, de izquierda a derecha. Menos 4 más 3 es menos 1.",
                 trazos: [.texto("-4 + 3 - 5", 171, 110, 60), .linea("M62 130Q62 156 128 156Q196 156 196 130", .amarillo, en: 0.8), .texto("-1", 128, 220, 60, .amarillo, en: 1.6), .texto("- 5", 236, 220, 60, en: 2.2), .texto("= ?", 171, 320, 70, .rosa, en: 3)],
                 descripcion: "−4 + 3 es −1. Falta restar 5."),
            Paso(subtitulo: "Te toca terminar: ¿dónde quedó el buzo?", cara: .anima, pose: .baja,
                 trazos: juntar(
                    Trazo.recta(x: 130, cero: 28, paso: 50, -7...0, sin: [-5, -6, -7]),
                    [.encerrar(x: 100, y: 78, .amarillo, en: 1.1), .texto("-1 - 5", 250, 190, 52, .amarillo, en: 1.4)]),
                 descripcion: "Una recta con 0, −1, −2, −3, −4 y tres lugares vacíos más abajo.",
                 toque: .init(lugares: [(130, 278), (130, 328), (130, 378)], correcto: 1, marca: "-6",
                              bien: "¡Eso! El buzo quedó a 6 metros bajo el mar.", casi: "Casi. Sal de menos 1 y baja 5 lugares.")),
            Paso(voz: .vale, subtitulo: "¿Y si junto primero los cambios? Subir 3 y bajar 5 es bajar 2.", cara: .sorpresa, pose: .baja,
                 trazos: [.texto("+3 - 5 = -2", 171, 140, 56, .amarillo), .texto("-4 - 2 = ?", 171, 260, 56, en: 1.4)],
                 descripcion: "Vale junta los cambios: 3 − 5 = −2. Después −4 − 2.", boton: "¿Se vale?", valeSonrie: true),
            Paso(subtitulo: "¡Muy buena idea, Vale! También da menos 6. Hay más de un camino correcto.", cara: .risa, pose: .arriba,
                 trazos: [.texto("paso a paso:", 171, 70, 30, .amarillo), .texto("-4 + 3 - 5 = -6", 171, 124, 46, en: 0.4), .texto("juntando cambios:", 171, 216, 30, .amarillo, en: 1.4), .texto("-4 - 2 = -6", 171, 270, 46, en: 1.8), .texto("¡los dos sirven!", 171, 356, 40, .rosa, en: 2.8)],
                 descripcion: "Los dos caminos dan −6.", boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Estaba a −2 °C y subió 7. ¿Qué cuenta es?", tipo: .elegir(["−2 − 7", "2 + 7", "−2 + 7"], correcta: 2),
                      guia: "Busca dos cosas: dónde empieza y qué cambió.", casi: "Casi. Empieza bajo cero y luego sube.", bien: "−2 + 7 = 5. La temperatura llegó a 5 grados."),
            Ejercicio(instruccion: "¿En qué se equivocó Vale?", tipo: .corregir(Correccion(
                dice: "Hice 2 + (−4) y me salió 6.", dibujo: ("signos", TemaSignos.v(2, TemaSignos.sumar, 4)), error: "Puso globos en vez de pesas", otras: ["Contó mal los pisos", "Salió de otro piso"],
                arregla: "Ahora arréglalo: 2 + (−4)", .elevador(Elevador(inicio: 2, meta: -2, rango: -6...3, pieza: .pesa, marca: false)), guia: "¡Eso fue! Pon las pesas que van y comprueba.")),
                      guia: "Solo hay un error. Mira qué puso en el elevador.", casi: "Casi. Compara la cuenta con lo que hizo.", bien: "2 + (−4) = −2. Vale ya no se equivoca."),
            Ejercicio(instruccion: "Ordénalos del más frío al más caliente", tipo: .ordenar([4, -1, -7, 0]),
                      guia: "El más frío es el menor.", casi: "Casi. De los que quedan, ¿cuál está más abajo del cero?", bien: "−7, −1, 0 y 4 grados."),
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

    private static func monedas(_ cuantas: Int, x: Double, y: Double) -> [Trazo] {
        (0..<cuantas).flatMap { i -> [Trazo] in
            let cx = x - 30 + Double(i) * 64
            return [.linea("M\(cx - 26) \(y)Q\(cx - 26) \(y - 26) \(cx) \(y - 26)Q\(cx + 26) \(y - 26) \(cx + 26) \(y)Q\(cx + 26) \(y + 26) \(cx) \(y + 26)Q\(cx - 26) \(y + 26) \(cx - 26) \(y)", .amarillo, en: Double(i) * 0.3),
                    .texto("$1", cx, y + 10, 28, .amarillo, en: 0.3 + Double(i) * 0.3)]
        }
    }

    private static func deudas(_ cuantas: Int, x: Double, y: Double, en inicio: Double) -> [Trazo] {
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
    private static func rectaCorta(_ numeros: ClosedRange<Int>, cero: Int = 212) -> [Trazo] {
        numeros.reduce(into: [.linea("M14 80H320M306 68l14 12-14 12")]) { r, k in
            r.append(.linea("M\(cero + k * 38) 71v18", grosor: k == 0 ? 6 : 4, dura: 0.2))
            r.append(.texto("\(k)", Double(cero + k * 38 - (k < 0 ? 4 : 0)), 120, 27, k == 0 ? .amarillo : .gis))
        }
    }
}
