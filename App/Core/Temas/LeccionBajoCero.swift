import Foundation

extension Leccion {
    /// Números con signo, lección 1: leer, escribir y ordenar negativos.
    static let bajoCero = Leccion(
        titulo: "¿Qué hay abajo del cero?",
        saludo: "Hola, soy Gis. Hoy vamos a contar más abajo del cero.",
        promesa: "Vas a aprender a leer, escribir y ordenar números negativos.",
        idea: "El que está más arriba es el mayor.",
        pasos: [
            Paso(subtitulo: "En la sierra amaneció a 3 grados. Luego bajó 5. ¿En cuánto quedó?",
                 trazos: termometro, descripcion: "Un termómetro marca 3 grados y una flecha hacia abajo dice: y bajó 5."),
            Paso(subtitulo: "Bajo de uno en uno: 2, 1, 0… ¡Se acabaron los números y todavía faltan 2!",
                 cara: .sorpresa, pose: .baja, trazos: contar, descripcion: "Una recta con 3, 2, 1 y 0. Debajo del cero hay un signo de interrogación."),
            Paso(subtitulo: "Bajo cero seguimos contando, pero con un signo menos. Quedó en menos 2 grados.",
                 trazos: negativos, descripcion: "La recta sigue bajo el cero con −1 y −2. Se llaman números negativos. −2 se lee «menos dos»."),
            Paso(subtitulo: "Toca el lugar donde va el menos 4.", cara: .anima, pose: .baja,
                 trazos: juntar(
                    Trazo.recta(x: 130, cero: 54, paso: 62, -5...0, sin: [-3, -4, -5]),
                    [.texto("¿Dónde va", 250, 150, 32, en: 0.8), .texto("-4?", 250, 206, 56, .amarillo, en: 1)]),
                 descripcion: "Una recta con 0, −1, −2 y tres lugares vacíos más abajo.",
                 toque: .init(lugares: [(130, 240), (130, 302), (130, 364)], correcto: 1, marca: "-4",
                              bien: "¡Eso! Cuatro pasos abajo del cero: ahí vive el menos 4.",
                              casi: "Casi. Cuenta los pasos desde el cero hacia abajo: uno, dos, tres…")),
            Paso(voz: .vale, subtitulo: "Menos 5 es más que menos 2, ¿no? Porque 5 es más que 2.",
                 cara: .piensa, pose: .barbilla, trazos: duda, descripcion: "¿Cuál es mayor, −5 o −2? Vale piensa que −5 es mayor.", boton: "¿Tiene razón?"),
            Paso(subtitulo: "Mira dónde están. Menos 5 queda más abajo: hace más frío, así que es menor.",
                 trazos: aclara, descripcion: "En la recta, −2 está más arriba que −5. Más arriba es mayor: −2 es mayor que −5.", boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Sube el elevador del −5 al −2", tipo: .elevador(Elevador(inicio: -5, meta: -2, rango: -6...2, pieza: .globo, marca: true, escribe: true)),
                      guia: "El hueco amarillo marca a dónde hay que llegar.", casi: "Te pasaste. Toca los globos de arriba para quitar uno.",
                      bien: "¡Llegaste! Subiste 3 pisos: −2 es mayor que −5."),
            Ejercicio(instruccion: "Baja el elevador del 1 al −3", tipo: .elevador(Elevador(inicio: 1, meta: -3, rango: -6...2, pieza: .pesa, marca: true, escribe: false)),
                      guia: "Cada pesa baja un piso. Vas a cruzar el cero.", casi: "Te pasaste. Toca las pesas de arriba para quitar una.",
                      bien: "¡Eso! Bajaste 4 pisos y cruzaste el cero: −3 es menor que 1."),
            Ejercicio(instruccion: "Estaba a 2 °C y bajó 6. ¿A cuánto quedó?", tipo: .elevador(Elevador(inicio: 2, meta: -4, rango: -6...2, pieza: .pesa, marca: false, escribe: false)),
                      guia: "Cada piso es un grado. Bájalo y después comprueba.", casi: "Casi. Empieza en el 2 y pon una pesa por cada grado que bajó.",
                      bien: "Quedó en −4: «menos cuatro grados». ¡Qué frío!"),
            Ejercicio(instruccion: "Ordénalos de menor a mayor", tipo: .ordenar([2, -3, 0, -6]),
                      guia: "Toca primero el menor: el que está más abajo.", casi: "Casi. De los que quedan, ¿cuál está más a la izquierda en la recta?",
                      bien: "−6, −3, 0 y 2: así van de abajo hacia arriba."),
            Ejercicio(instruccion: "¿Qué signo va en medio?", tipo: .comparar([.init(-1, -6), .init(-4, 2), .init(0, -3)]),
                      guia: "La parte abierta del signo siempre mira al mayor.", casi: "Casi. Busca los dos en la recta: el de la derecha es el mayor.",
                      bien: "¡Listo! Ya comparas negativos solo con números."),
        ],
        apunte: Apunte(
            trazos: rectaApunte, descripcion: "Recta con los números del −6 al 3: negativos a la izquierda del cero y positivos a la derecha.",
            ideas: [.init(titulo: "Los negativos están abajo del cero.", detalle: "−2 se lee «menos dos»"),
                    .init(titulo: "El que está más arriba es el mayor.", detalle: "−2 > −5")],
            errorComun: "Pensar que −5 es mayor porque 5 es mayor que 2."),
        sigue: "Sigue: ¿qué pasa si sumas un negativo?")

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
            .linea("M182 128Q206 84 226 104L248 72Q270 100 296 128", en: 1.6), .linea("M233 94l9 9 8-10 9 9", en: 2.1, dura: 0.3),
            .texto("amaneció a", 240, 180, 28, en: 2.2), .texto("3 °C", 240, 230, 54, .amarillo, en: 2.5),
            .texto("y bajó 5", 240, 284, 32, en: 3.4), .linea("M240 300V356M224 340l16 18 16-18", .rosa, grosor: 6, en: 3.7),
        ]
    }()

    private static let contar: [Trazo] =
        juntar(Trazo.recta(x: 120, cero: 216, paso: 56, 0...3),
        Trazo.salto(x: 134, de: 48, a: 104, 1, en: 1.2),
        Trazo.salto(x: 134, de: 104, a: 160, 2, en: 2),
        Trazo.salto(x: 134, de: 160, a: 216, 3, en: 2.8),
        [Trazo(forma: .puntos("M120 236V330"), inicio: 3.6), .texto("?", 120, 384, 74, .amarillo, en: 3.9), .texto("faltan 2", 258, 300, 32, en: 4.2)])

    private static let negativos: [Trazo] =
        juntar(Trazo.recta(x: 96, cero: 212, paso: 50, -2...3),
        Trazo.salto(x: 110, de: 212, a: 262, 4, en: 1.2),
        Trazo.salto(x: 110, de: 262, a: 312, 5, en: 2),
        [.encerrar(x: 66, y: 312, .amarillo, en: 2.7), .texto("números", 242, 70, 36, .amarillo, en: 3.4), .texto("negativos", 242, 108, 36, .amarillo, en: 3.4),
           .linea("M184 120Q240 130 300 118", .amarillo, en: 3.8, dura: 0.4), .texto("-2", 242, 226, 62, en: 4.4), .texto("se lee", 242, 268, 26, en: 4.8),
           .texto("«menos dos»", 242, 304, 32, en: 5)])

    private static let duda: [Trazo] = [
        .texto("¿cuál es mayor?", 171, 84, 36, .amarillo), .texto("-5", 88, 194, 96, en: 0.4), .texto("o", 171, 184, 40, en: 0.6), .texto("-2", 254, 194, 96, en: 0.8),
        Trazo(forma: .puntos("M40 226H302"), inicio: 1.2), .texto("Vale piensa:", 171, 284, 28, en: 1.6), .texto("5 > 2, entonces -5 > -2", 171, 334, 30, .rosa, en: 2),
    ]

    private static let aclara: [Trazo] =
        juntar(Trazo.recta(x: 84, cero: 60, paso: 56, -5...0),
        [.encerrar(x: 54, y: 172, .amarillo, en: 1.2), .encerrar(x: 54, y: 340, .rosa, en: 1.9), .linea("M124 334V176M110 194l14-20 14 20", .amarillo, grosor: 5, en: 2.7),
           .texto("más arriba", 236, 112, 32, .amarillo, en: 3.3), .texto("es mayor", 236, 148, 32, .amarillo, en: 3.3), .texto("-2 > -5", 236, 238, 54, en: 4.2),
           .texto("-5 °C es", 236, 304, 28, en: 5), .texto("más frío", 236, 336, 28, en: 5)])

    private static let rectaApunte: [Trazo] = {
        var r: [Trazo] = [.linea("M18 80H316M302 68l14 12-14 12")]
        for k in -6...3 {
            r.append(.linea("M\(208 + k * 30) 71v18", grosor: k == 0 ? 6 : 4, dura: 0.2))
            r.append(.texto("\(k)", Double(208 + k * 30 - (k < 0 ? 4 : 0)), 120, 27, k == 0 ? .amarillo : .gis))
        }
        return r + [.texto("negativos", 92, 36, 30, .rosa), .texto("positivos", 258, 36, 30, .amarillo)]
    }()
}
