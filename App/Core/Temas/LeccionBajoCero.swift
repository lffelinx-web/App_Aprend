import Foundation

extension Leccion {
    /// Números con signo, lección 1: leer y escribir negativos.
    static let bajoCero = Leccion(
        titulo: "¿Qué hay abajo del cero?",
        saludo: "¿Qué hay después del 0? Hoy vamos a contar más abajo.",
        promesa: "Vas a aprender a leer y escribir números negativos.",
        idea: "Bajo cero se cuenta con signo menos.",
        pasos: [
            Paso(frases: [
                Frase("En la sierra amaneció a *3 grados*.", termometro.fijos, ve: "Un termómetro junto a una sierra marca 3 grados."),
                Frase("Después bajó ~5~. ¿En cuánto quedó?",
                      [.linea("M240 270V346M220 326l20 20 20-20", .rosa, grosor: 7), .texto("5", 284, 324, 54, .rosa, en: 0.6)], ve: "Una flecha hacia abajo con un 5."),
            ]),
            Paso(frases: [
                Frase("Bajo de uno en uno: *2, 1, 0*…", juntar(
                    Trazo.recta(x: 120, cero: 216, paso: 56, 0...3).fijos,
                    Trazo.salto(x: 134, de: 48, a: 104, 1, en: 1),
                    Trazo.salto(x: 134, de: 104, a: 160, 2, en: 1.7),
                    Trazo.salto(x: 134, de: 160, a: 216, 3, en: 2.4)), ve: "En una recta, tres saltos hacia abajo, desde el 3 hasta el 0."),
                Frase("¡Se acabaron los números y todavía ~faltan 2~!",
                      [Trazo(forma: .puntos("M120 236V320"), tinta: .rosa), .texto("¿?", 120, 380, 74, .rosa, en: 0.5)], ve: "Debajo del cero, la recta sigue con puntos y un signo de interrogación."),
            ], cara: .sorpresa, pose: .baja),
            Paso(frases: [
                Frase("Bajo cero seguimos contando, pero con un *signo menos*.", juntar(
                    Trazo.recta(x: 96, cero: 212, paso: 50, -2...3).fijos,
                    Trazo.salto(x: 110, de: 212, a: 262, 4, en: 1.3),
                    Trazo.salto(x: 110, de: 262, a: 312, 5, en: 2)), ve: "La recta sigue bajo el cero con −1 y −2. Los saltos 4 y 5 llegan al −2."),
                Frase("Quedó en 2 grados ~bajo cero~, y así se escribe.",
                      [.encerrar(x: 66, y: 312, .rosa, en: 0), .texto("-2", 242, 262, 66, .rosa, en: 0.7), .texto("«menos dos»", 242, 306, 32, en: 1.2)], ve: "El −2 encerrado. Se lee «menos dos»."),
                Frase("Así se llaman todos los que están *abajo del cero*.",
                      [.texto("números", 242, 90, 40, .amarillo), .texto("negativos", 242, 130, 40, .amarillo, en: 0.4), .linea("M180 144Q240 154 304 142", .amarillo, en: 0.9, dura: 0.4)], ve: "Números negativos."),
            ]),
            Paso(frases: [
                Frase("Toca el lugar donde va el *menos 4*.", juntar(
                    Trazo.recta(x: 130, cero: 34, paso: 56, -6...0, sin: [-4, -5, -6]),
                    [.texto("-4", 250, 206, 76, .amarillo, en: 1)]), ve: "Una recta con 0, −1, −2, −3 y tres lugares vacíos más abajo."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(130, 258), (130, 314), (130, 370)], correcto: 0, marca: "-4",
                              bien: "¡Eso! Cuatro pasos abajo del cero: ahí vive el menos 4.",
                              casi: "Casi. Cuenta los pasos desde el cero hacia abajo: uno, dos, tres…")),
            Paso(voz: .estela, frases: [
                Frase("¿Y el cero? ¿Es positivo o negativo?",
                      [.texto("0", 171, 190, 150, .amarillo), .texto("¿?", 171, 330, 80, .rosa, en: 0.6)], ve: "Un cero grande y un signo de interrogación."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Ninguno de los dos: el cero es *de donde se cuenta*.", juntar(
                    Trazo.recta(x: 84, cero: 210, paso: 50, -3...3).fijos,
                    [.encerrar(x: 54, y: 210, .amarillo, en: 1.2)]), ve: "Una recta del 3 al −3, con el cero encerrado."),
                Frase("Arriba están los *positivos*. El 3 y el +3 son lo mismo.", [.linea("M130 184V60M116 78l14-20 14 20", .amarillo, grosor: 5), .texto("positivos", 238, 90, 38, .amarillo, en: 0.5), .texto("3 = +3", 238, 146, 42, en: 0.9)], ve: "Una flecha hacia arriba: positivos. 3 es igual a +3."),
                Frase("Abajo, los ~negativos~. Esos siempre llevan su signo.", [.linea("M130 236V360M116 342l14 20 14-20", .rosa, grosor: 5), .texto("negativos", 238, 330, 38, .rosa, en: 0.5)], ve: "Una flecha hacia abajo: negativos."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Sube el elevador del −5 al −2", tipo: .elevador(Elevador(inicio: -5, meta: -2, rango: -6...2, pieza: .globo, marca: true, escribe: true)),
                      guia: "El hueco amarillo marca a dónde hay que llegar.", casi: "Te pasaste. Toca los globos de arriba para quitar uno.",
                      bien: "¡Llegaste! Subiste 3 pisos y sigues abajo del cero."),
            Ejercicio(instruccion: "Baja el elevador del 1 al −3", tipo: .elevador(Elevador(inicio: 1, meta: -3, rango: -6...2, pieza: .pesa, marca: true, escribe: false)),
                      guia: "Cada pesa baja un piso. Vas a cruzar el cero.", casi: "Te pasaste. Toca las pesas de arriba para quitar una.",
                      bien: "¡Eso! Bajaste 4 pisos y cruzaste el cero."),
            Ejercicio(instruccion: "Estaba a 2 °C y bajó 6. ¿A cuánto quedó?", tipo: .elevador(Elevador(inicio: 2, meta: -4, rango: -6...2, pieza: .pesa, marca: false, escribe: false)),
                      guia: "Cada piso es un grado. Bájalo y después comprueba.", casi: "Casi. Empieza en el 2 y pon una pesa por cada grado que bajó.",
                      bien: "Quedó en −4: «menos cuatro grados». ¡Qué frío!"),
            Ejercicio(instruccion: "¿Cómo se escribe «menos siete»?", tipo: .elegir(["7", "−7", "7−"], correcta: 1),
                      guia: "Está abajo del cero.", casi: "Casi. El signo menos va antes del número.", bien: "−7: siete lugares abajo del cero."),
            Ejercicio(instruccion: "Escríbelos como números", tipo: .escribir([Cuenta("5 bajo cero:", -5), Cuenta("8 sobre cero:", 8), Cuenta("3 bajo el mar:", -3)]),
                      guia: "¿Está arriba o abajo del cero?", casi: "Casi. Abajo del cero lleva signo menos.", bien: "¡Listo! Ya lees y escribes negativos."),
        ],
        apunte: Apunte(
            trazos: rectaApunte, descripcion: "Recta con los números del −6 al 3: negativos a la izquierda del cero y positivos a la derecha.",
            ideas: [.init(titulo: "Los negativos están abajo del cero.", detalle: "−2 se lee «menos dos»"),
                    .init(titulo: "El cero no es positivo ni negativo.", detalle: "De ahí se empieza a contar")],
            errorComun: "Olvidar el signo: 4 y −4 están en lados contrarios."),
        sigue: "Sigue: ¿cuál hace más frío, −2 o −5?")

    // MARK: Pizarrones

    private static let termometro: [Trazo] = {
        var r: [Trazo] = [
            .linea("M62 62Q62 38 84 38Q106 38 106 62V318Q126 334 126 356Q126 388 84 388Q42 388 42 356Q42 334 62 318z", grosor: 5, dura: 1),
            Trazo(forma: .relleno("M60 356Q60 332 84 332Q108 332 108 356Q108 380 84 380Q60 380 60 356z"), tinta: .rosa, inicio: 0.9),
            .linea("M84 350V154", .rosa, grosor: 16, en: 1, dura: 0.8),
        ]
        for k in 0...4 {
            r.append(.linea("M108 \(294 - k * 46)h16", en: 0.6, dura: 0.2))
            r.append(.texto("\(k)", 136, Double(305 - k * 46), 32, ancla: .inicio, en: 0.6))
        }
        return r + [
            .linea("M182 128Q206 84 226 104L248 72Q270 100 296 128", en: 1.2), .linea("M233 94l9 9 8-10 9 9", en: 1.7, dura: 0.3), .texto("3 °C", 240, 200, 60, .amarillo, en: 2),
        ]
    }()

    private static let rectaApunte: [Trazo] = {
        var r: [Trazo] = [.linea("M18 80H316M302 68l14 12-14 12")]
        for k in -6...3 {
            r.append(.linea("M\(208 + k * 30) 71v18", grosor: k == 0 ? 6 : 4, dura: 0.2))
            r.append(.texto("\(k)", Double(208 + k * 30 - (k < 0 ? 4 : 0)), 120, 27, k == 0 ? .amarillo : .gis))
        }
        return r + [.texto("negativos", 92, 36, 30, .rosa), .texto("positivos", 258, 36, 30, .amarillo)]
    }()
}
