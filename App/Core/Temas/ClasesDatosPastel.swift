import Foundation

// Datos y azar: la gráfica de pastel y cuándo conviene cada una.
extension Leccion {
    static let graficasDePastel = Leccion(
        titulo: "Gráficas de pastel",
        saludo: "Un pastel se reparte en rebanadas. ¡Los datos también!",
        promesa: "Vas a leer una gráfica circular y a saber cuánto abre cada rebanada.",
        idea: "El círculo completo es el 100 %: abre 360°.",
        pasos: [
            Paso(frases: [
                Frase("El círculo completo son *todos*: el 100 %.", (Trazo.rebanadas(pC, 118, [(360, .amarillo)]) + [.texto("100 %", 171, 318, 46, .amarillo, en: 0.5)]), ve: "Un círculo amarillo completo: 100 por ciento."),
                Frase("Si la *mitad* va a pie, le toca ~la mitad del pastel~.", [Trazo.sector(x: pC.x, y: pC.y, r: 116, grados: 180, giro: -90, .rosa), .texto("50 %", 171, 372, 46, .rosa, en: 0.4)], ve: "La mitad derecha del círculo, en rosa: 50 por ciento."),
            ]),
            Paso(frases: [
                Frase("¿Recuerdas? Una vuelta completa mide *360°*.", ([Trazo.rueda(pC, 110), .bola(pC, r: 7, en: 0.3)] + Trazo.giro(x: pC.x, y: pC.y, r: 66, de: 90, a: -250, en: 0.6) + [.texto("360°", 171, 318, 46, .amarillo, en: 1.2)]).fijos, ve: "Una flecha da la vuelta completa al círculo: 360 grados."),
                Frase("La mitad es ~180°~. Por eso el 50 % abre 180°.", [.texto("360 ÷ 2 = 180", 171, 376, 44, .rosa)], ve: "360 entre 2 es 180."),
            ]),
            Paso(frases: [
                Frase("¿Y el *25 %*? Es la cuarta parte de todos.", Trazo.rebanadas(pC, 110, [(90, .amarillo), (90, nil), (90, nil), (90, nil)]).fijos, ve: "Un círculo partido en cuatro. Un cuarto está pintado de amarillo."),
                Frase("También abre la cuarta parte: 360 ÷ 4 = ~90°~.", [.texto("25 % abre 90°", 171, 336, 46, .rosa)], ve: "El 25 por ciento abre 90 grados."),
            ]),
            Paso(frases: [
                Frase("El *10 %* es la décima parte: 360 ÷ 10 = 36°.", (Trazo.rebanadas(pC, 110, [(36, .amarillo)] + Array(repeating: (36, nil), count: 9), cada: 0.1) + [.texto("10 % abre 36°", 171, 312, 42, .amarillo, en: 1)]).fijos, ve: "Un círculo partido en diez. Una parte está pintada: abre 36 grados."),
                Frase("Con ese sacas los demás. El ~30 %~ son tres de 10 %.", [Trazo.sector(x: pC.x, y: pC.y, r: 108, grados: 72, giro: -18, .rosa)].fijos, ve: "Ya hay tres partes pintadas."),
                Frase("3 × 36 = ~108°~. Eso abre el 30 %.", [.texto("3 × 36 = 108", 171, 374, 46, .rosa)], ve: "3 por 36 es 108."),
            ]),
            Paso(frases: [
                Frase("Hazla completa. Así llegan *20 alumnos* a la escuela.", Trazo.tabla([["", "alumnos", "%", "grados"], ["a pie", "10", "", ""], ["camión", "6", "", ""], ["bici", "4", "", ""]], xs: [66, 160, 228, 292], y: 60, paso: 58, tam: 28, de: 14, a: 330).fijos, ve: "A pie, 10; en camión, 6, y en bici, 4."),
                Frase("Primero, *el porcentaje* de cada uno.", [Trazo.texto("50", 228, 118, 30, .amarillo), .texto("30", 228, 176, 30, .amarillo, en: 0.3), .texto("20", 228, 234, 30, .amarillo, en: 0.6)].fijos, ve: "50, 30 y 20 por ciento."),
                Frase("Luego, ~los grados~. Juntos deben dar 360.", [.texto("180", 292, 118, 30, .rosa), .texto("108", 292, 176, 30, .rosa, en: 0.3), .texto("72", 292, 234, 30, .rosa, en: 0.6), .texto("180 + 108 + 72 = 360", 171, 330, 32, .rosa, en: 1)], ve: "180, 108 y 72 grados. Juntos, 360."),
            ]),
            Paso(frases: [
                Frase("Para trazarla, pon el transportador *en el centro*.", [Trazo.rueda(pD, 130), .bola(pD, .amarillo, r: 9, en: 0.5), .seg(pD, pD.a(130, 90), en: 0.8)].fijos, ve: "Un círculo con su centro marcado y una raya hacia arriba."),
                Frase("Cada rebanada empieza ~donde terminó la otra~.", Trazo.rebanadas(pD, 130, [(180, .amarillo), (108, .rosa), (72, nil)], cada: 0.5).fijos, ve: "La rebanada de 180 grados, luego la de 108 y queda la de 72."),
                Frase("Escribe *qué es y su porcentaje* en cada una.", [.texto("a pie 50 %", 260, 366, 28, .amarillo), .texto("camión 30 %", 86, 366, 28, .rosa, en: 0.3), .texto("bici 20 %", 74, 42, 28, en: 0.6)], ve: "A pie, 50 por ciento; camión, 30, y bici, 20."),
            ]),
            Paso(frases: [
                Frase("¿Cuál rebanada es la del *25 %*? Tócala.", Trazo.rebanadas(Lugar(171, 200), 140, [(90, nil), (216, nil), (54, nil)], cada: 0.3), ve: "Un pastel con tres rebanadas: una de un cuarto, otra de más de la mitad y una chica."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(228, 143), (146, 282), (134, 118)], correcto: 0, marca: "sí", bien: "¡Eso! Abre 90°: la cuarta parte.", casi: "Casi. El 25 % es la cuarta parte: abre como una esquina.")),
            Paso(voz: .estela, frases: [
                Frase("Si 50 personas dijeron que sí, ¿abro 50°?", [.rueda(pC, 110), .seg(pC, pC.a(110, 90), en: 0.4), .seg(pC, pC.a(110, 40), .rosa, en: 0.7), .texto("¿50°?", 171, 330, 54, .rosa, en: 1)], ve: "Un círculo con una rebanada de 50 grados."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No: depende de *cuántos son todos*.", [Trazo.texto("50 de 100: la mitad", 171, 90, 34, .amarillo), .texto("180°", 171, 150, 50, .amarillo, en: 0.5)].fijos, ve: "50 de 100 es la mitad: 180 grados."),
                Frase("50 de 200 es la cuarta parte: abre ~90°~.", [Trazo.texto("50 de 200: un cuarto", 171, 226, 34, .rosa), .texto("90°", 171, 286, 50, .rosa, en: 0.5)].fijos, ve: "50 de 200 es un cuarto: 90 grados."),
                Frase("Primero *qué parte es*; después, los grados.", [.texto("parte, luego grados", 171, 372, 36, .amarillo)], ve: "Primero la parte y luego los grados."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Qué porcentaje es la parte amarilla?", tipo: .mira(Lamina(Trazo.rebanadas(Lugar(167, 75), 66, [(90, .amarillo), (270, nil)]), ve: "Un pastel con una cuarta parte pintada de amarillo."), .elegir(["25 %", "50 %", "90 %"], correcta: 0)),
                      guia: "¿Cuántas como esa llenan el círculo?", casi: "Casi. Es la cuarta parte del 100 %.", bien: "Caben 4: cada una es el 25 %, aunque abra 90°."),
            Ejercicio(instruccion: "¿Cuántos grados abre cada rebanada?", tipo: .escribir([Cuenta("El 50 %:", 180, "°"), Cuenta("El 25 %:", 90, "°"), Cuenta("El 10 %:", 36, "°")]),
                      guia: "Son partes de 360°: la mitad, la cuarta y la décima.", casi: "Casi. Divide 360 entre las partes que caben.", bien: "Con esas tres puedes armar casi todas."),
            Ejercicio(instruccion: "El 10 % abre 36°. ¿Cuánto abren estas?", tipo: .escribir([Cuenta("El 20 %:", 72, "°"), Cuenta("El 30 %:", 108, "°"), Cuenta("El 40 %:", 144, "°")]),
                      guia: "¿Cuántas veces cabe el 10 % en cada una?", casi: "Casi. Multiplica 36 por 2, por 3 y por 4.", bien: "2, 3 y 4 veces 36."),
            Ejercicio(instruccion: "Tres rebanadas: 180°, 126° y… ¿cuánto?", tipo: .escribir([Cuenta("La tercera:", 54, "°")]),
                      guia: "Las tres juntas dan la vuelta completa.", casi: "Casi. Suma las dos y réstalas a 360.", bien: "180 + 126 = 306, y 360 − 306 = 54."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "De 120 alumnos, 30 van en bici. Abro 30°.", dibujo: nil, error: "Usó cuántos son, no qué parte", otras: ["Debía abrir 120°", "Debía restar 120 − 30"],
                arregla: "30 de 120 es la cuarta parte. ¿Cuánto abre?", .escribir([Cuenta("360 ÷ 4 =", 90, "°")]), guia: "La cuarta parte de la vuelta completa.")),
                      guia: "¿30 alumnos siempre son la misma parte?", casi: "Casi. Falta comparar el 30 con los 120.", bien: "¡Listo! Un cuarto de los alumnos, un cuarto de vuelta: 90°."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.rebanadas(Lugar(76, 69), 58, [(180, .amarillo), (108, .rosa), (72, nil)]), [.texto("50 %: 180°", 236, 38, 30, .amarillo), .texto("30 %: 108°", 236, 82, 30, .rosa), .texto("20 %: 72°", 236, 126, 30)]),
            descripcion: "Un pastel: 50 por ciento abre 180 grados; 30, 108, y 20, 72.",
            ideas: [.init(titulo: "Todo el círculo: 100 % y 360°.", detalle: "50 %: 180° · 25 %: 90° · 10 %: 36°"), .init(titulo: "Primero qué parte es y luego los grados.", detalle: "Juntas, las rebanadas dan 360°")],
            errorComun: "Abrir tantos grados como personas hay."),
        sigue: "Sigue: ¿barras o pastel? Cuándo usar cada una.")

    static let cualGrafica = Leccion(
        titulo: "¿Cuál gráfica conviene?",
        saludo: "Con los mismos datos puedes hacer barras o pastel. ¿Cuál va?",
        promesa: "Vas a escoger la gráfica que mejor dice lo que quieres contar.",
        idea: "Barras para comparar; pastel, partes de un todo.",
        pasos: [
            Paso(frases: [
                Frase("Leo gastó $100. En el pastel ves *qué parte* se fue en qué.", juntar(Trazo.rebanadas(Lugar(122, 140), 104, [(180, .amarillo), (108, .rosa), (72, nil)]), [.texto("comida", 284, 104, 26, .amarillo), .texto("camión", 284, 150, 26, .rosa), .texto("ahorro", 284, 196, 26)]).fijos, ve: "Un pastel: la mitad es comida, un poco menos de un tercio es camión y el resto, ahorro."),
                Frase("De un vistazo: ~la mitad~ fue en comida.", [.texto("comida: la mitad", 171, 322, 40, .rosa)], ve: "Comida: la mitad."),
            ]),
            Paso(frases: [
                Frase("En barras ves *cuánto más* es una que otra.", Trazo.grafica([("comida", 50, .amarillo), ("camión", 30, .rosa), ("ahorro", 20, .gis)], x: 62, y: 290, ancho: 264, alto: 220, tope: 50, cada: 10).fijos, ve: "Los mismos datos en barras: comida 50, camión 30 y ahorro 20."),
                Frase("Camión y ahorro: ~$10 de diferencia~. Se lee luego luego.", [.linea("M216 158H282V200", .rosa, grosor: 5), .texto("$10", 284, 146, 32, .rosa, en: 0.3), .texto("30 − 20 = 10", 171, 378, 40, .rosa, en: 0.6)], ve: "30 menos 20 son 10."),
            ]),
            Paso(frases: [
                Frase("El pastel solo va si las partes *forman un todo*.", juntar(Trazo.rebanadas(Lugar(94, 110), 76, [(180, .amarillo), (108, .rosa), (72, nil)]), [.texto("mis $100", 254, 100, 36, .amarillo), .texto("sí", 254, 146, 42, .amarillo, en: 0.3)]).fijos, ve: "Mis 100 pesos: sí se puede hacer pastel."),
                Frase("¿La temperatura de 4 días? ~No se juntan~: van en barras.", juntar(Trazo.grafica([("l", 24, .rosa), ("m", 28, .rosa), ("m", 22, .rosa), ("j", 26, .rosa)], x: 54, y: 350, ancho: 126, alto: 110, tope: 30, cada: 10, tam: 20), [.texto("temperatura", 258, 280, 24, .rosa), .texto("barras", 258, 324, 38, .rosa, en: 0.3)]), ve: "La temperatura de cuatro días, en barras."),
            ]),
            Paso(frases: [
                Frase("Con *muchas partes*, el pastel se vuelve un enredo.", Trazo.rebanadas(Lugar(171, 124), 100, [(52, .amarillo), (47, .rosa), (43, nil), (40, .amarillo), (38, .rosa), (36, nil), (36, .amarillo), (34, .rosa), (34, nil)], cada: 0.1), ve: "Un pastel con nueve rebanadas casi iguales."),
                Frase("¿Cuál es mayor? En barras, ~se nota~.", Trazo.grafica(nueve, x: 54, y: 376, ancho: 264, alto: 110, tope: 60, cada: 30, tam: 20), ve: "Los mismos datos en nueve barras, de mayor a menor."),
            ]),
            Paso(frases: [
                Frase("Pregúntate: *¿qué parte es?* Entonces, pastel.", [Trazo.texto("¿qué parte es?", 171, 96, 42, .amarillo), .texto("pastel", 171, 158, 52, .amarillo, en: 0.5)].fijos, ve: "¿Qué parte es? Pastel."),
                Frase("¿O buscas ~cuál es mayor y por cuánto~? Entonces, barras.", [.texto("¿cuál es mayor?", 171, 264, 42, .rosa), .texto("barras", 171, 326, 52, .rosa, en: 0.5)], ve: "¿Cuál es mayor? Barras."),
            ]),
            Paso(frases: [
                Frase("Quieres ver *qué parte del día* duermes. ¿Qué haces?", juntar([.texto("mis 24 horas", 171, 84, 46, .amarillo)], Trazo.opciones(["barras", "pastel", "nada"])), ve: "Mis 24 horas. Las opciones son barras, pastel y nada."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesDatos, correcto: 1, marca: "sí", bien: "¡Eso! El día es un todo de 24 horas.", casi: "Casi. Buscas una parte de un todo: tu día.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si no sé cuál usar? ¿Hago las dos?", juntar(Trazo.rebanadas(Lugar(92, 150), 66, [(120, .rosa), (240, nil)]), Trazo.grafica([("", 3, .rosa), ("", 6, .gis)], x: 210, y: 214, ancho: 104, alto: 120, tope: 6, cada: 6, tam: 1, rayas: false), [.texto("¿cuál?", 171, 322, 52, .rosa, en: 1)]), ve: "Un pastel y una gráfica de barras. ¿Cuál?"),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Si dudas, *barras*: sirven casi siempre.", [Trazo.texto("¿dudas?", 171, 110, 44), .texto("¡barras!", 171, 180, 60, .amarillo, en: 0.4)].fijos, ve: "¿Dudas? Barras."),
                Frase("El pastel, solo para ~las partes de un todo~.", [.texto("un todo: pastel", 171, 300, 44, .rosa)], ve: "Un todo: pastel."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Minutos que corres cada día. ¿Cuál conviene?", tipo: .elegir(["Barras, para comparar días", "Pastel, porque es un todo", "No se puede graficar"], correcta: 0),
                      guia: "¿Quieres ver partes de algo o comparar?", casi: "Casi. Quieres ver qué día corriste más.", bien: "Así ves qué día corriste más, y por cuánto."),
            Ejercicio(instruccion: "¿Con cuál se ve qué parte ahorras?", tipo: .elegir(["Pastel", "Una tabla sin números", "Ninguna"], correcta: 0),
                      guia: "Todo tu dinero es el círculo completo.", casi: "Casi. Es una parte de un todo.", bien: "Tu dinero es el todo, y el ahorro, una rebanada."),
            Ejercicio(instruccion: "No se ve quién ganó. ¿Qué gráfica lo aclara?", tipo: .mira(Lamina(Trazo.rebanadas(Lugar(167, 75), 66, [(124, .amarillo), (120, .rosa), (116, nil)]), ve: "Un pastel con tres rebanadas casi iguales."), .elegir(["Una de barras", "Un pastel más grande", "Un pastel de otro color"], correcta: 0)),
                      guia: "¿Cuál deja ver bien quién es mayor?", casi: "Casi. Las rebanadas seguirían casi iguales.", bien: "Lado a lado, se nota hasta una diferencia chica."),
            Ejercicio(instruccion: "¿Qué no puedes poner en un pastel?", tipo: .elegir(["La altura de 4 montañas", "Los votos de un salón", "En qué gastas $100"], correcta: 0),
                      guia: "¿Cuáles partes no forman un todo?", casi: "Casi. Eso sí se puede juntar en un total.", bien: "Las montañas no son partes de un todo: van en barras."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Mi pastel: fútbol 60 %, básquet 30 % y tenis 20 %.", dibujo: nil, error: "Sus partes pasan de 100 %", otras: ["Solo caben 2 rebanadas", "Le faltan partes para 100 %"],
                arregla: "El tenis está mal. ¿Cuánto le toca?", .escribir([Cuenta("100 − 60 − 30 =", 10, " %")]), guia: "Las tres deben juntar 100 %.")),
                      guia: "Suma sus tres porcentajes.", casi: "Casi. 60 + 30 + 20 = 110. ¿Cabe en un círculo?", bien: "¡Listo! 60 + 30 + 10 = 100: el círculo completo."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.rebanadas(Lugar(74, 56), 44, [(180, .amarillo), (108, .rosa), (72, nil)]), [.texto("partes de un todo", 92, 130, 20, .amarillo)], Trazo.grafica([("", 5, .amarillo), ("", 3, .rosa), ("", 2, .gis)], x: 196, y: 100, ancho: 116, alto: 76, tope: 5, cada: 5, tam: 1, rayas: false), [.texto("comparar", 254, 130, 22, .rosa)]),
            descripcion: "Un pastel, para ver las partes de un todo, y unas barras, para comparar.",
            ideas: [.init(titulo: "¿Qué parte es? Pastel.", detalle: "Las partes juntas son el 100 %"), .init(titulo: "¿Cuál es mayor y por cuánto? Barras.", detalle: "Si dudas, también barras")],
            errorComun: "Hacer un pastel con cosas que no forman un todo."),
        sigue: "Sigue: el dato que más se repite.")

    private static let nueve: [(nombre: String, valor: Double, tinta: Trazo.Tinta)] = [52.0, 47, 43, 40, 38, 36, 36, 34, 34].map { ("", $0, .rosa) }
    private static let pC = Lugar(171, 140), pD = Lugar(171, 190)
}
