import Foundation

// Círculo, perímetro y área: cubrir un círculo y decidir qué medida va.
extension Leccion {
    static let elCirculoEnRebanadas = Leccion(
        titulo: "El círculo en rebanadas",
        saludo: "¡Llegó la pizza! Hoy se come y se mide.",
        promesa: "Vas a descubrir de dónde sale el área del círculo.",
        idea: "Área del círculo: π × radio × radio.",
        pasos: [
            Paso(frases: [
                Frase("¿Cuánto *cubre* una pizza? No tiene lados rectos…", [Trazo.rueda(cA, 104), .texto("¿?", 171, 170, 70, .amarillo, en: 0.8)].fijos, ve: "Un círculo. No se sabe cuánto cubre."),
                Frase("…pero tiene ~rebanadas~. Y tú ya sabes cortar y mover.", [.texto("corta y mueve", 171, 330, 44, .rosa)], ve: "Corta y mueve."),
            ]),
            Paso(frases: [
                Frase("Córtala en *8 rebanadas*. Pinto distinto cada mitad.", Trazo.pastel(Lugar(171, 118), 90, 8, en: 0.2).fijos, ve: "Un círculo en 8 rebanadas: 4 amarillas arriba y 4 rosas abajo."),
                Frase("Acomódalas: *una de cabeza* y ~otra derecha~.", Trazo.enFila(x: 57, y: 256, 90, 8, en: 0.2).fijos, ve: "Las rebanadas en fila, una para arriba y otra para abajo. La fila tiene ondas."),
            ]),
            Paso(frases: [
                Frase("Ahora en *24 rebanadas*, más delgaditas.", Trazo.pastel(Lugar(171, 118), 90, 24).fijos, ve: "El mismo círculo en 24 rebanadas."),
                Frase("¡Ya casi es ~un rectángulo~! Entre más cortes, más derecho.", Trazo.enFila(x: 35, y: 256, 90, 24, en: 0.1).fijos, ve: "La fila de 24 rebanadas casi parece un rectángulo."),
            ], cara: .sorpresa),
            Paso(frases: [
                Frase("¿Cuánto mide de alto? *Un radio*: lo que mide la rebanada.", juntar(Trazo.enFila(x: 43, y: 80, 90, 24), [.linea("M22 80V170", .gis, grosor: 6, en: 2.1), .texto("radio", 60, 216, 34, .amarillo, en: 2.3)]).fijos, ve: "El alto de la fila es el radio."),
                Frase("¿Y de largo? ~Media orilla~: la otra media quedó del otro lado.", [.texto("media orilla", 216, 216, 34, .rosa)].fijos, ve: "El largo de la fila es la mitad de la orilla del círculo."),
                Frase("La orilla es 2 × π × radio. Su mitad: ~π × radio~.", [.texto("2 × π × radio", 171, 300, 38), .texto("la mitad: π × radio", 171, 364, 34, .rosa, en: 0.6)], ve: "La mitad de 2 por pi por radio es pi por radio."),
            ]),
            Paso(frases: [
                Frase("Área: *el alto* por ~el largo~, como en un rectángulo.", [Trazo.texto("radio", 74, 110, 40, .amarillo), .texto("×", 138, 110, 38), .texto("π × radio", 240, 110, 38, .rosa)].fijos, ve: "Radio por pi por radio."),
                Frase("Se acomoda así: *π × radio × radio*.", [Trazo.texto("π × radio × radio", 171, 210, 38)].fijos, ve: "Pi por radio por radio."),
                Frase("Y como el radio va dos veces, se escribe ~π × radio²~.", [.texto("π × radio²", 171, 316, 58, .amarillo)], ve: "Pi por radio al cuadrado."),
            ]),
            Paso(frases: [
                Frase("Una pizza con *10 cm* de radio. Primero, radio por radio.", [Trazo.rueda(Lugar(171, 90), 66), .bola(Lugar(171, 90), r: 7, en: 0.5), .seg(Lugar(171, 90), Lugar(237, 90), .amarillo, grosor: 6, en: 0.6), .texto("10 cm", 202, 79, 19, .amarillo, en: 0.7), .texto("10 × 10 = 100", 171, 226, 48, en: 1)].fijos, ve: "Un círculo con radio de 10 centímetros. 10 por 10 es igual a 100."),
                Frase("Después, *por 3.14*: cubre ~314 cm²~.", [.texto("3.14 × 100", 171, 298, 46), .texto("= 314 cm²", 171, 366, 54, .rosa, en: 0.6)], ve: "3.14 por 100 es igual a 314 centímetros cuadrados."),
            ]),
            Paso(frases: [
                Frase("Una mesa tiene radio de *3 dm*. ¿Cuánto cubre? Tócalo.", juntar([.texto("radio: 3 dm", 171, 84, 40, .amarillo)], Trazo.opciones(["3.14 × 6", "3.14 × 3", "3.14 × 9"])), ve: "Radio de 3 decímetros. Las opciones son 3.14 por 6, 3.14 por 3 y 3.14 por 9."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesCirculo, correcto: 2, marca: "sí", bien: "¡Eso! 3 × 3 = 9. Cubre 28.26 dm².", casi: "Casi. Primero multiplica radio × radio.")),
            Paso(voz: .estela, frases: [
                Frase("Si pido una del doble de ancho, ¿trae el doble de pizza?", [.rueda(Lugar(82, 220), 45), .texto("10", 82, 234, 34, en: 0.7), .rueda(Lugar(228, 190), 90, .rosa, en: 0.9), .texto("20", 228, 206, 46, .rosa, en: 1.6)], ve: "Una pizza con radio de 10 y otra con radio de 20."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("La de radio 10 cubre *314*. Con 20: 20 × 20 = 400.", [Trazo.texto("radio 10: 314", 171, 90, 42, .amarillo), .texto("20 × 20 = 400", 171, 170, 44, en: 0.6)].fijos, ve: "Radio 10: 314. 20 por 20 es igual a 400."),
                Frase("3.14 × 400 = ~1256~. ¡Es *4 veces* más!", [Trazo.texto("radio 20: 1256", 171, 250, 42, .rosa)].fijos, ve: "Radio 20: 1256."),
                Frase("Crece a lo ancho *y también a lo alto*: 2 × 2 = 4.", [.texto("2 × 2 = 4 veces", 171, 350, 46)], ve: "2 por 2 es igual a 4 veces."),
            ], cara: .sorpresa, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Saca radio × radio", tipo: .escribir([Cuenta("Radio 5:", 25), Cuenta("Radio 8:", 64), Cuenta("Radio 10:", 100)]),
                      guia: "Es el mismo número, dos veces.", casi: "Casi. No es el doble: es radio por radio.", bien: "Es el primer paso para cubrir un círculo."),
            Ejercicio(instruccion: "¿Cuánto cubre? Usa π = 3.14", tipo: .mira(Lamina([.rueda(cL, 60), .bola(cL, r: 6), .seg(cL, Lugar(227, 75), .amarillo, grosor: 6), .texto("5 m", 195, 66, 23, .amarillo)], ve: "Un círculo con radio de 5 metros."), .escribir([Cuenta("Radio × radio:", 25), Cuenta("Área:", decimal: 78.5, " m²")])),
                      guia: "Primero 5 × 5. Después, por 3.14.", casi: "Casi. 3.14 × 25: es la cuarta parte de 314.", bien: "3.14 × 25 = 78.5 metros cuadrados."),
            Ejercicio(instruccion: "Con sus rebanadas en fila, el alto es…", tipo: .elegir(["El diámetro", "El radio", "La orilla"], correcta: 1),
                      guia: "¿Cuánto mide una rebanada de la punta a la orilla?", casi: "Casi. La punta era el centro del círculo.", bien: "Del centro a la orilla: un radio."),
            Ejercicio(instruccion: "Ojo con la medida. ¿Cuánto cubre?", tipo: .mira(Lamina([.rueda(cL, 60), .seg(Lugar(107, 75), Lugar(227, 75), .amarillo, grosor: 6), .texto("20 m", 167, 64, 25, .amarillo)], ve: "Un círculo. De lado a lado mide 20 metros."), .escribir([Cuenta("Radio:", 10, " m"), Cuenta("Radio × radio:", 100), Cuenta("Área:", 314, " m²")])),
                      guia: "La raya cruza todo el círculo. ¿Es el radio?", casi: "Casi. Primero saca la mitad: ese es el radio.", bien: "Radio 10: 3.14 × 100 = 314 metros cuadrados."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Con radio 4: 4² es 8, y 3.14 × 8 = 25.12.", dibujo: nil, error: "4² es 4 × 4, no 4 × 2", otras: ["Usó el diámetro", "Debía sumar 3.14"],
                arregla: "¿Cuánto cubre?", .escribir([Cuenta("4 × 4 =", 16), Cuenta("3.14 × 16 =", decimal: 50.24)]), guia: "El 2 chiquito dice: el radio por sí mismo.")),
                      guia: "¿Qué quiere decir el 2 chiquito?", casi: "Casi. La multiplicación por 3.14 está bien.", bien: "¡Listo! 4 × 4 = 16, y cubre 50.24."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.pastel(Lugar(48, 60), 34, 16), Trazo.enFila(x: 100, y: 44, 32, 16), [.texto("π × radio", 150, 112, 23, .rosa), .texto("10 × 10 = 100", 272, 46, 17), .texto("3.14 × 100", 272, 80, 20), .texto("= 314", 272, 118, 28, .amarillo)]),
            descripcion: "Un círculo en rebanadas y las rebanadas en fila. Con radio 10: 10 por 10 es 100, y 3.14 por 100 es 314.",
            ideas: [.init(titulo: "Área del círculo: π × radio × radio.", detalle: "Radio 10: 3.14 × 100 = 314"), .init(titulo: "Doble de radio, 4 veces el área.", detalle: "Crece de ancho y de alto")],
            errorComun: "Creer que radio² es radio × 2."),
        sigue: "Sigue: ¿y cómo sabes si rodear o cubrir?")

    static let listonOLosetas = Leccion(
        titulo: "¿Listón o losetas?",
        saludo: "Ya sabes rodear y cubrir. Falta saber cuándo va cada una.",
        promesa: "Vas a decidir qué medida necesitas antes de hacer cuentas.",
        idea: "Primero pregúntate: ¿rodeo o cubro?",
        pasos: [
            Paso(frases: [
                Frase("Rodear es ~la orilla~: va en ~metros~.", juntar([.linea("M36 90h116v90h-116z", .rosa, grosor: 9)], [.texto("rodeo", 94, 226, 36, .rosa, en: 0.7), .texto("m", 94, 280, 44, .rosa, en: 0.9)]).fijos, ve: "Un rectángulo con solo la orilla: rodear va en metros."),
                Frase("Cubrir es *lo de adentro*: va en *metros cuadrados*.", juntar([.pinta(Trazo.caja(190, 90, 116, 90), .amarillo)], [.texto("cubro", 248, 226, 36, .amarillo, en: 0.4), .texto("m²", 248, 280, 44, .amarillo, en: 0.6)]).fijos, ve: "Un rectángulo lleno: cubrir va en metros cuadrados."),
                Frase("Antes de calcular, *pregúntate cuál es*.", [.texto("¿rodeo o cubro?", 171, 360, 40)], ve: "¿Rodeo o cubro?"),
            ]),
            Paso(frases: [
                Frase("Una cancha de *20 m por 10 m*. ¿Ponerle pasto? Cubres.", juntar(Trazo.figura(Trazo.caja(71, 60, 200, 100)), [.texto("20 m", 171, 194, 32, en: 1), .texto("10 m", 34, 120, 28, en: 1.1), .texto("pasto: 20 × 10 = 200 m²", 171, 262, 27, .amarillo, en: 1.3)]).fijos, ve: "Una cancha de 20 metros por 10 metros. El pasto cubre 200 metros cuadrados."),
                Frase("¿Ponerle ~una cerca~? Rodeas.", [Trazo.linea("M71 60h200v100h-200z", .rosa, grosor: 9), .texto("20 + 10 + 20 + 10", 171, 324, 34, .rosa, en: 0.5), .texto("cerca: 60 m", 171, 376, 38, .rosa, en: 0.8)].fijos, ve: "La cerca mide 20 más 10 más 20 más 10: 60 metros."),
            ]),
            Paso(frases: [
                Frase("Una fuente redonda con *radio de 10 m*.", [Trazo.rueda(Lugar(171, 100), 72), .bola(Lugar(171, 100), r: 7, en: 0.5), .seg(Lugar(171, 100), Lugar(243, 100), en: 0.6), .texto("10 m", 205, 88, 24, en: 0.8)].fijos, ve: "Un círculo con radio de 10 metros."),
                Frase("¿Barandal? Rodeas: ~π × diámetro~.", [Trazo.rueda(Lugar(171, 100), 72, .rosa, grosor: 8), .texto("3.14 × 20 = 62.8 m", 171, 238, 36, .rosa, en: 0.6)].fijos, ve: "El barandal mide 3.14 por 20: 62.8 metros."),
                Frase("¿Mosaico en el fondo? Cubres: *π × radio × radio*.", [.texto("3.14 × 100 = 314 m²", 171, 320, 34, .amarillo)], ve: "El mosaico cubre 3.14 por 100: 314 metros cuadrados."),
            ]),
            Paso(frases: [
                Frase("¿Se te olvida cuál es cuál? *Cuenta las medidas*.", [Trazo.texto("π × diámetro", 171, 80, 42, .rosa), .texto("1 medida: metros", 171, 130, 30, .rosa, en: 0.5)].fijos, ve: "Pi por diámetro usa una medida: da metros."),
                Frase("Si multiplicas *dos medidas*, sale en cuadrado.", [Trazo.texto("π × radio × radio", 171, 220, 38, .amarillo), .texto("2 medidas: metros²", 171, 270, 30, .amarillo, en: 0.5)].fijos, ve: "Pi por radio por radio usa dos medidas: da metros cuadrados."),
                Frase("El π no cuenta: *es un número*, no una medida.", [.texto("π = 3.14", 171, 350, 46)], ve: "Pi es solo un número: 3.14."),
            ]),
            Paso(frases: [
                Frase("Un jardín de *10 m × 10 m* con una alberca de radio 5.", juntar([.pinta(jardin, .amarillo, en: 0.7), .rueda(Lugar(171, 120), 88, .gis, en: 1)], Trazo.figura(jardin, .gis), [.texto("10 × 10 = 100", 171, 254, 36, .amarillo, en: 1.2)]).fijos, ve: "Un cuadrado de 10 metros por lado, que cubre 100, con un círculo adentro que toca sus cuatro lados."),
                Frase("La alberca: 5 × 5 = 25, y 3.14 × 25 = ~78.5~.", [Trazo.punto(171, 120, .rosa, r: 85), .texto("3.14 × 25 = 78.5", 171, 312, 38, .rosa, en: 0.4)].fijos, ve: "La alberca, en rosa. 3.14 por 25 es igual a 78.5."),
                Frase("El pasto es todo *menos la alberca*: 21.5 m².", [.texto("100 - 78.5 = 21.5", 171, 374, 40)], ve: "100 menos 78.5 es igual a 21.5 metros cuadrados."),
            ]),
            Paso(frases: [
                Frase("Vas a poner *encaje en la orilla* de un mantel redondo. ¿Cuál va?", juntar([.rueda(Lugar(171, 66), 44, .rosa, grosor: 8)], [Trazo.texto("π × radio × radio", 212, 164, 26, en: 0.6), .texto("π × diámetro", 212, 254, 32, en: 0.8), .texto("radio × radio", 212, 344, 32, en: 1)]), ve: "Un mantel redondo con encaje. Las opciones son pi por radio por radio, pi por diámetro, y radio por radio."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(64, 155), (64, 245), (64, 335)], correcto: 1, marca: "sí", bien: "¡Eso! Encaje en la orilla: rodeas.", casi: "Casi. El encaje va en la orilla: ¿rodeas o cubres?")),
            Paso(voz: .estela, frases: [
                Frase("Con 20 m de listón, ¿qué figura cubre más?", juntar([.linea("M20 150h112v28h-112z", .rosa, grosor: 7)], [.linea("M162 130h70v70h-70z", .rosa, grosor: 7, en: 0.6), .rueda(Lugar(294, 165), 40, .rosa, grosor: 7, en: 1.2), .texto("20 m en cada una", 171, 280, 34, en: 1.7)]), ve: "Un rectángulo, un cuadrado y un círculo. Cada uno está rodeado con 20 metros de listón."),
            ], cara: .piensa, pose: .barbilla, boton: "¡Qué buena!"),
            Paso(frases: [
                Frase("El rectángulo de 8 por 2 cubre *16*. El cuadrado de 5, *25*.", [Trazo.texto("8 × 2 = 16", 171, 90, 44), .texto("5 × 5 = 25", 171, 160, 44, en: 0.6)].fijos, ve: "8 por 2 es 16. 5 por 5 es 25."),
                Frase("¿Y el círculo? Su diámetro es 20 ÷ 3.14; su radio, ~casi 3.2~.", [Trazo.texto("radio: casi 3.2", 171, 246, 38, .rosa)].fijos, ve: "El radio del círculo mide casi 3.2."),
                Frase("3.14 × 3.2 × 3.2: ~¡casi 32!~ El círculo gana.", [.texto("círculo: casi 32", 171, 330, 44, .rosa)], ve: "El círculo cubre casi 32. Es el que más cubre."),
            ], cara: .sorpresa, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Haz un patio de 24 losetas y 20 m de listón", tipo: .patio(Patio(losetas: 24, liston: 20)),
                      guia: "Cubre 24 y revisa que la orilla mida 20.", casi: "Casi. Busca otro patio de 24.", bien: "6 × 4 = 24, y 6 + 4 + 6 + 4 = 20 m."),
            Ejercicio(instruccion: "¿Para cuál necesitas el área?", tipo: .elegir(["Pintar una pared", "Cercar un corral", "Enmarcar una foto"], correcta: 0),
                      guia: "El área es para cubrir.", casi: "Casi. ¿En cuál cubres y no rodeas?", bien: "La pintura cubre la pared: área."),
            Ejercicio(instruccion: "¿Cuánto mide cada cosa? Usa π = 3.14", tipo: .mira(Lamina([.rueda(cL, 60, .rosa), .bola(cL, r: 6), .seg(cL, Lugar(227, 75), .amarillo, grosor: 6), .texto("20 m", 195, 65, 21, .amarillo)], ve: "Una glorieta con radio de 20 metros."), .escribir([Cuenta("Rodearla:", decimal: 125.6, " m"), Cuenta("Cubrirla:", 1256, " m²")])),
                      guia: "Rodear: π × diámetro. Cubrir: π × radio × radio.", casi: "Casi. ¿Usaste el diámetro o el radio?", bien: "3.14 × 40 = 125.6 y 3.14 × 400 = 1256."),
            Ejercicio(instruccion: "¿Cuánta pared se pinta, sin la ventana?", tipo: .mira(paredConVentana, .escribir([Cuenta("Pared:", 15, " m²"), Cuenta("Ventana:", 2, " m²"), Cuenta("Se pinta:", 13, " m²")])),
                      guia: "Toda la pared, menos la ventana.", casi: "Casi. Saca las dos áreas y resta.", bien: "15 − 2 = 13 metros cuadrados."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Para cercar mi patio de 6 m por 4 m pedí 24 m de cerca.", dibujo: nil, error: "Calculó lo de adentro", otras: ["Solo sumó dos lados", "Sumó un lado de más"],
                arregla: "¿Cuánta cerca necesita?", .escribir([Cuenta("6 + 4 + 6 + 4 =", 20, " m")]), guia: "La cerca va en la orilla: rodeas.")),
                      guia: "¿De qué cuenta sale el 24?", casi: "Casi. 6 × 4 = 24. ¿Eso rodea o cubre?", bien: "¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: juntar([.linea("M24 24h96v66h-96z", .rosa, grosor: 7)], [.texto("rodeo: m", 72, 124, 24, .rosa), .pinta(Trazo.caja(202, 21, 102, 72), .amarillo), .texto("cubro: m²", 254, 124, 24, .amarillo), .texto("¿o?", 161, 68, 30)]),
            descripcion: "Un rectángulo con solo la orilla: rodeo, en metros. Otro lleno: cubro, en metros cuadrados.",
            ideas: [.init(titulo: "Rodear: perímetro, en metros.", detalle: "Cercas, marcos y encajes"), .init(titulo: "Cubrir: área, en metros cuadrados.", detalle: "Piso, pintura y pasto")],
            errorComun: "Hacer cuentas sin preguntarte cuál te piden."),
        sigue: "Sigue: el examen. ¡Ya estás listo!")

    private static let cA = Lugar(171, 150), cL = Lugar(167, 75), jardin = Trazo.caja(81, 30, 180, 180)

    private static let paredConVentana: Lamina = {
        let letras: [Trazo] = [.texto("5 m", 167, 142, 25, .amarillo), .texto("3 m", 82, 76, 25, .amarillo), .texto("2 m", 192, 80, 20, .rosa), .texto("1 m", 140, 52, 20, .rosa)]
        return Lamina(Trazo.figura(Trazo.caja(107, 16, 130, 100)) + Trazo.figura(Trazo.caja(164, 30, 56, 30), .rosa) + letras, ve: "Una pared de 5 metros por 3 metros con una ventana de 2 metros por 1 metro.")
    }()
}
