import Foundation

// Gráficas y rectas, clases 1 a 4.
extension Leccion {
    static let dondeEsta = Leccion(
        titulo: "¿Dónde está?",
        saludo: "Vamos a buscar un tesoro en un mapa con números.",
        promesa: "Vas a encontrar cualquier lugar con solo dos números.",
        idea: "Primero a la derecha, luego hacia arriba.",
        pasos: [
            Paso(frases: [
                Frase("El tesoro está *3 a la derecha*…", juntar(mapa.trazos(cadaY: 1), [mapa.flecha((0, 0), (3, 0), en: 1.2)]).fijos, ve: "Dos ejes con números. Una flecha va del cero al 3, hacia la derecha."),
                Frase("…y ~4 hacia arriba~.", [mapa.flecha((3, 0), (3, 3.8), .rosa), mapa.punto(3, 4, .rosa, r: 13, en: 0.6)], ve: "Otra flecha sube 4 y llega a un punto."),
            ]),
            Paso(frases: [
                Frase("Se escribe así: primero *derecha*, luego ~arriba~.", [.texto("(", 88, 180, 96), .texto("3", 126, 180, 96, .amarillo, en: 0.3), .texto(",", 164, 180, 96, en: 0.5), .texto("4", 206, 180, 96, .rosa, en: 0.7), .texto(")", 246, 180, 96, en: 0.9)], ve: "Entre paréntesis, 3 coma 4."),
                Frase("Se llaman *coordenadas*.", [.texto("coordenadas", 171, 320, 56, .amarillo)], ve: "Coordenadas."),
            ]),
            Paso(frases: [
                Frase("El primer número es *la 𝒙*: va acostada.", juntar(mapa.trazos(numeros: false), [.linea("M50 350H306", .amarillo, grosor: 8, en: 0.7), .texto("𝒙", 306, 332, 50, .amarillo, en: 1)]).fijos, ve: "El eje acostado, con una x."),
                Frase("El segundo es ~la y~: va parada.", [.linea("M50 350V74", .rosa, grosor: 8), .texto("y", 82, 92, 50, .rosa, en: 0.5)], ve: "El eje parado, con una y."),
            ]),
            Paso(frases: [
                Frase("Los negativos van *a la izquierda*…", juntar(completo.trazos(cadaY: 1, numeros: false), [completo.flecha((0, 0), (-2, 0), en: 0.8), .texto("-2", 74, 174, 40, .amarillo, en: 1.1)]).fijos, ve: "Los ejes se cruzan en el centro. Una flecha va 2 a la izquierda."),
                Frase("…y ~hacia abajo~. Este es el (−2, −3).", [completo.flecha((-2, 0), (-2, -2.8), .rosa), completo.punto(-2, -3, .rosa, r: 12, en: 0.6), .texto("-3", 44, 290, 40, .rosa, en: 0.8)], ve: "Otra flecha baja 3 y llega a un punto."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es el *(4, 2)*? Tócalo.", mapa.trazos(cadaY: 1), ve: "Los ejes con tres lugares para tocar: 2 y 4, 4 y 2, y 2 y 2."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [mapa.en(2, 4), mapa.en(4, 2), mapa.en(2, 2)], correcto: 1, marca: "sí",
                              bien: "¡Eso! 4 a la derecha y 2 hacia arriba.", casi: "Casi. El primer número es hacia la derecha.")),
            Paso(voz: .vale, frases: [
                Frase("¿Y si digo (4, 3) en vez de (3, 4)? Son los mismos números.", [.texto("(4, 3)", 171, 160, 76), .texto("(3, 4)", 171, 280, 76, .rosa, en: 0.5)], ve: "4 coma 3 y 3 coma 4."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("El *(3, 4)* está aquí…", juntar(mapa.trazos(cadaY: 1), [mapa.punto(3, 4, r: 13, en: 1)]).fijos, ve: "Un punto 3 a la derecha y 4 arriba."),
                Frase("…y el ~(4, 3)~, acá. ¡El orden importa!", [mapa.punto(4, 3, .rosa, r: 13)], ve: "Otro punto, 4 a la derecha y 3 arriba."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Toca el punto (3, 5)", tipo: .plano(Plano(puntos: [Punto(3, 5)])),
                      guia: "Primero 3 a la derecha, luego 5 hacia arriba.", casi: "Casi. Empieza en el cero: derecha y luego arriba.", bien: "3 a la derecha y 5 arriba."),
            Ejercicio(instruccion: "Toca el (6, 2) y el (2, 6)", tipo: .plano(Plano(puntos: [Punto(6, 2), Punto(2, 6)])),
                      guia: "Tienen los mismos números, pero en otro orden.", casi: "Casi. El primero siempre es hacia la derecha.", bien: "Mismos números, lugares distintos."),
            Ejercicio(instruccion: "Toca el punto (−3, 2)", tipo: .plano(Plano(rango: Plano.completo, puntos: [Punto(-3, 2)])),
                      guia: "El −3 va hacia la izquierda.", casi: "Casi. Desde el cero: 3 a la izquierda y 2 arriba.", bien: "3 a la izquierda y 2 arriba."),
            Ejercicio(instruccion: "Estoy 5 a la derecha y 1 arriba", tipo: .elegir(["(1, 5)", "(5, 1)", "(6, 0)"], correcta: 1),
                      guia: "¿Qué número va primero?", casi: "Casi. Primero se escribe lo de la derecha.", bien: "Derecha 5, arriba 1: (5, 1)."),
            Ejercicio(instruccion: "Toca (0, −4), (−2, −1) y (4, 0)", tipo: .plano(Plano(rango: Plano.completo, puntos: [Punto(0, -4), Punto(-2, -1), Punto(4, 0)])),
                      guia: "El 0 quiere decir que hacia ese lado no te mueves.", casi: "Casi. Fíjate en los signos y en el orden.", bien: "¡Listo! Ya encuentras cualquier punto."),
        ],
        apunte: Apunte(
            trazos: juntar(chico.trazos(numeros: false), [chico.flecha((0, 0), (3, 0)), chico.flecha((3, 0), (3, 1.7), .rosa), chico.punto(3, 2, .rosa, r: 8), .texto("(3, 2)", 246, 62, 44), .texto("derecha", 214, 112, 24, .amarillo), .texto("arriba", 290, 112, 24, .rosa)]),
            descripcion: "El punto 3 coma 2: 3 a la derecha y 2 hacia arriba.",
            ideas: [.init(titulo: "Primero 𝒙, luego y.", detalle: "(3, 2): 3 a la derecha y 2 arriba"), .init(titulo: "Los negativos, izquierda y abajo.", detalle: "(−2, −3): 2 a la izquierda y 3 abajo")],
            errorComun: "Cambiar el orden: (3, 4) no es (4, 3)."),
        sigue: "Sigue: convertir una tabla en un dibujo.")

    static let deLaTablaALaRecta = Leccion(
        titulo: "De la tabla a la recta",
        saludo: "Abrí la llave. ¿Cuánta agua habrá en la cubeta?",
        promesa: "Vas a convertir una tabla en un dibujo que se entiende al verlo.",
        idea: "Cada pareja de la tabla es un punto.",
        pasos: [
            Paso(frases: [
                Frase("Arriba van *los minutos*: 1, 2, 3 y 4.", juntar([.texto("min", 54, 142, 32, .amarillo)], fila([1, 2, 3, 4], y: 150, .amarillo), [.linea("M20 178H322M96 90V280", en: 0.9)]).fijos, ve: "Una tabla. Arriba, minutos: 1, 2, 3 y 4."),
                Frase("Abajo, ~los litros~: caen 2 cada minuto.", juntar([.texto("litros", 54, 232, 30, .rosa)], fila([2, 4, 6, 8], y: 240, .rosa)), ve: "Abajo, litros: 2, 4, 6 y 8."),
            ]),
            Paso(frases: [
                Frase("Cada pareja es un punto: *1 minuto, 2 litros*.", juntar(ejes.trazos(), [ejes.punto(1, 2, en: 1.1), .texto("(1, 2)", 166, 300, 36, .amarillo, en: 1.3)]).fijos, ve: "Los ejes con un punto en 1 coma 2."),
                Frase("Luego, ~los demás~.", [ejes.punto(2, 4, .rosa), ejes.punto(3, 6, .rosa, en: 0.3), ejes.punto(4, 8, .rosa, en: 0.6)], ve: "Tres puntos más: 2 y 4, 3 y 6, 4 y 8."),
            ]),
            Paso(frases: [
                Frase("¡Quedaron en fila! Forman *una recta*.", juntar(ejes.trazos().fijos, (1...4).map { ejes.punto(Double($0), Double($0) * 2, .gis, en: 0.6).comoFijo }, [ejes.recta((0, 0), (4.6, 9.2), en: 1.2)]), ve: "Una recta pasa por los cuatro puntos."),
                Frase("Sale ~del cero~: sin tiempo no hay agua.", [ejes.punto(0, 0, .rosa, r: 12)], ve: "Un punto en el cero."),
            ]),
            Paso(frases: [
                Frase("Los litros son 2 veces los minutos. Se escribe *así*.", [.texto("y = 2𝒙", 171, 170, 96, .amarillo)], ve: "y = 2x."),
                Frase("La 𝒙 son los minutos, y ~la y~, los litros.", [.texto("litros", 82, 270, 38, .rosa), .texto("minutos", 246, 270, 38, en: 0.4)], ve: "Litros y minutos."),
            ]),
            Paso(frases: [
                Frase("¿Dónde va *el minuto 3*? Tócalo.", juntar(ejes.trazos(), [ejes.punto(1, 2, en: 0.6), ejes.punto(2, 4, en: 0.8)]), ve: "Los ejes con dos puntos: 1 y 2, 2 y 4. Arriba del 3 hay tres lugares para tocar."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [ejes.en(3, 8), ejes.en(3, 6), ejes.en(3, 4)], correcto: 1, marca: "6",
                              bien: "¡Eso! 3 minutos por 2 litros son 6.", casi: "Casi. Cada minuto caen 2 litros.")),
            Paso(voz: .vale, frases: [
                Frase("¿Y se puede saber cuánta agua hay al minuto y medio?", [.texto("1.5 min", 171, 170, 72), .texto("¿?", 171, 290, 84, .rosa, en: 0.5)], ve: "1.5 minutos, y un signo de interrogación."),
            ], cara: .sorpresa, pose: .baja, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("¡Sí! Busca *1.5* y sube hasta la recta.", juntar(ejes.trazos().fijos, [ejes.recta((0, 0), (4.6, 9.2), .gis, en: 0.7).comoFijo, ejes.flecha((1.5, 0), (1.5, 2.8), en: 1.4), .texto("1.5", 162, 336, 36, .amarillo, en: 1.6)]), ve: "Una flecha sube desde 1.5 hasta la recta."),
                Frase("De ahí, a la izquierda: ~3 litros~.", [ejes.flecha((1.5, 3), (0.1, 3), .rosa), .texto("3 litros", 226, 268, 38, .rosa, en: 0.5)], ve: "Otra flecha va hacia la izquierda y llega al 3."),
            ], cara: .risa, pose: .arriba, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Toca los puntos de la tabla", tipo: .plano(Plano(puntos: [Punto(1, 2), Punto(2, 4), Punto(3, 6), Punto(4, 8)], tabla: true)),
                      guia: "Cada columna es un punto: primero 𝒙, luego y.", casi: "Casi. 𝒙 va a la derecha; y, hacia arriba.", bien: "Quedaron en fila: y = 2𝒙."),
            Ejercicio(instruccion: "En y = 3𝒙, ¿cuánto vale y?", tipo: .escribir([Cuenta("Si 𝒙 = 2, y =", 6), Cuenta("Si 𝒙 = 4, y =", 12), Cuenta("Si 𝒙 = 0, y =", 0)]),
                      guia: "Cambia la 𝒙 por su número.", casi: "Casi. 3𝒙 es 3 por lo que vale 𝒙.", bien: "6, 12 y 0."),
            Ejercicio(instruccion: "Toca los puntos de y = 𝒙", tipo: .plano(Plano(puntos: [Punto(0, 0), Punto(2, 2), Punto(5, 5), Punto(7, 7)], tabla: true)),
                      guia: "Aquí los dos números son iguales.", casi: "Casi. Mira la tabla: 𝒙 y y valen lo mismo.", bien: "También es una recta, y pasa por el cero."),
            Ejercicio(instruccion: "¿Qué punto está en y = 2𝒙?", tipo: .elegir(["(3, 5)", "(4, 8)", "(6, 3)"], correcta: 1),
                      guia: "El segundo número debe ser el doble del primero.", casi: "Casi. ¿El segundo es el doble del primero?", bien: "8 es el doble de 4."),
            Ejercicio(instruccion: "Un coche va a 60 km por hora", tipo: .escribir([Cuenta("En 2 horas, km:", 120), Cuenta("En 5 horas, km:", 300), Cuenta("En media hora, km:", 30)]),
                      guia: "La regla es y = 60𝒙.", casi: "Casi. Multiplica las horas por 60.", bien: "¡Listo! De la tabla a la recta."),
        ],
        apunte: Apunte(
            trazos: juntar(chico.trazos(numeros: false), [chico.recta((0, 0), (3.4, 3.4)), chico.punto(1, 1, .rosa, r: 7), chico.punto(2, 2, .rosa, r: 7), chico.punto(3, 3, .rosa, r: 7), .texto("y = 2𝒙", 250, 64, 44, .amarillo), .texto("pasa por el cero", 246, 112, 24)]),
            descripcion: "Una recta con tres puntos en fila que sale del cero: y = 2x.",
            ideas: [.init(titulo: "Cada pareja de la tabla es un punto.", detalle: "1 minuto, 2 litros: (1, 2)"), .init(titulo: "Si es proporcional, sale una recta.", detalle: "Y siempre pasa por el cero")],
            errorComun: "Poner los litros en 𝒙 y los minutos en y."),
        sigue: "Sigue: rectas que suben más rápido.")

    static let queTanRapidoSube = Leccion(
        titulo: "¿Qué tan rápido sube?",
        saludo: "Dos llaves, dos cubetas. ¿Cuál se llena primero?",
        promesa: "Vas a saber qué tan rápido crece algo con solo ver su recta.",
        idea: "El número junto a la 𝒙 dice cuánto sube.",
        pasos: [
            Paso(frases: [
                Frase("Esta llave echa *1 litro* por minuto…", juntar(ejes.trazos(), [ejes.recta((0, 0), (5, 5), en: 1)]).fijos, ve: "Los ejes con una recta que sube despacio."),
                Frase("…y esta otra, ~3 litros~.", [ejes.recta((0, 0), (3, 9), .rosa)], ve: "Otra recta, mucho más parada."),
            ]),
            Paso(frases: [
                Frase("Da un paso a la derecha: *1 minuto*.", juntar(ejes.trazos().fijos, [ejes.recta((0, 0), (3, 9), .gis, en: 0.7).comoFijo, ejes.flecha((1, 3), (2, 3), en: 1.4)]), ve: "En la recta, una flecha avanza 1 a la derecha."),
                Frase("¿Cuánto subió? ~3 litros~.", [ejes.flecha((2, 3), (2, 5.8), .rosa), .texto("3", 178, 214, 48, .rosa, en: 0.4)], ve: "Otra flecha sube 3 hasta la recta."),
            ]),
            Paso(frases: [
                Frase("Lo que sube en cada paso se llama *pendiente*.", [.texto("pendiente", 171, 140, 68, .amarillo)], ve: "Pendiente."),
                Frase("Se ve en la regla: es ~el 3~ de y = 3𝒙.", [.texto("y =", 104, 300, 84), .texto("3", 194, 300, 84, .rosa, en: 0.3), .texto("𝒙", 244, 300, 84, en: 0.5)], ve: "y = 3x."),
            ]),
            Paso(frases: [
                Frase("Si cierras la llave, *la recta va acostada*.", juntar(ejes.trazos().fijos, [ejes.recta((0, 4), (5, 4), en: 1)]), ve: "Una recta acostada en el 4."),
                Frase("No sube nada: su pendiente es ~cero~.", [.texto("0", 178, 150, 84, .rosa)], ve: "Un cero."),
            ]),
            Paso(frases: [
                Frase("¿Cuál recta es *y = 2𝒙*? Tócala.", juntar(ejes.trazos(), [ejes.recta((0, 0), (3, 9), .gis, en: 0.6), ejes.recta((0, 0), (4, 8), .gis, en: 0.9), ejes.recta((0, 0), (5, 5), .gis, en: 1.2)]), ve: "Tres rectas que salen del cero, con un lugar para tocar en cada punta."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [ejes.en(3, 9), ejes.en(4, 8), ejes.en(5, 5)], correcto: 1, marca: "2𝒙",
                              bien: "¡Eso! En cada paso a la derecha sube 2.", casi: "Casi. Da un paso a la derecha y cuenta cuánto sube.")),
            Paso(voz: .vale, frases: [
                Frase("La recta más larga es la que sube más, ¿no?", juntar(ejes.trazos(numeros: false), [ejes.recta((0, 0), (5, 5), .gis, en: 0.7), ejes.recta((0, 0), (1, 3), .rosa, en: 1.2)]), ve: "Una recta larga que sube despacio y una corta muy parada."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("Las rectas siguen y siguen. *Lo largo* no importa.", juntar(ejes.trazos(numeros: false).fijos, [ejes.recta((0, 0), (5, 5), .gis, en: 0.6).comoFijo, ejes.recta((0, 0), (3, 9), en: 1)]), ve: "La recta corta se alarga: es mucho más parada."),
                Frase("Mira cuánto suben ~en un paso~: 1 y 3.", [.texto("1", 122, 344, 36, .rosa), ejes.flecha((1, 0), (1, 0.9), .rosa), ejes.flecha((1, 1), (1, 2.8), .rosa, en: 0.5), .texto("3", 122, 292, 36, .rosa, en: 0.8)], ve: "En el primer paso, una sube 1 y la otra 3."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Haz que la recta pase por los puntos", tipo: .recta(Recta(sube: 2, empieza: 0)),
                      guia: "¿Cuánto sube de un punto al siguiente?", casi: "Casi. Da un paso a la derecha y cuenta cuánto sube.", bien: "y = 2𝒙: sube 2 en cada paso."),
            Ejercicio(instruccion: "Ahora una más rápida", tipo: .recta(Recta(sube: 3, empieza: 0)),
                      guia: "Esta también sale del cero.", casi: "Casi. Fíjate en la altura del primer punto.", bien: "y = 3𝒙: su pendiente es 3."),
            Ejercicio(instruccion: "¿Cuál sube más rápido?", tipo: .elegir(["y = 2𝒙", "y = 5𝒙", "y = 𝒙"], correcta: 1),
                      guia: "Mira el número que va junto a la 𝒙.", casi: "Casi. Busca la pendiente más grande.", bien: "Sube 5 en cada paso."),
            Ejercicio(instruccion: "¿Cuál es la pendiente?", tipo: .escribir([Cuenta("y = 7𝒙:", 7), Cuenta("y = 4𝒙:", 4), Cuenta("y = 𝒙:", 1)]),
                      guia: "Es lo que sube en cada paso.", casi: "Casi. Una 𝒙 sola es una vez 𝒙.", bien: "7, 4 y 1."),
            Ejercicio(instruccion: "¿Cuánto sube de un punto al otro?", tipo: .escribir([Cuenta("(0, 0) y (1, 4):", 4), Cuenta("(1, 3) y (2, 6):", 3), Cuenta("(2, 10) y (3, 15):", 5)]),
                      guia: "Los dos dan un paso a la derecha. Compara la y.", casi: "Casi. Resta los segundos números.", bien: "¡Listo! Ya sabes leer una pendiente."),
        ],
        apunte: Apunte(
            trazos: juntar(chico.trazos(numeros: false), [chico.recta((0, 0), (1.25, 3.75), .gis), chico.flecha((0, 0), (1, 0)), chico.flecha((1, 0), (1, 2.8), .rosa), .texto("y = 3𝒙", 250, 56, 44), .texto("un paso: sube 3", 242, 108, 26, .rosa)]),
            descripcion: "Una recta con un paso a la derecha y lo que sube: 3. y = 3x.",
            ideas: [.init(titulo: "La pendiente es lo que sube en un paso.", detalle: "y = 3𝒙 sube 3 en cada paso"), .init(titulo: "Más pendiente, más parada.", detalle: "y = 5𝒙 sube más rápido que y = 2𝒙")],
            errorComun: "Fijarse en qué tan larga es la recta."),
        sigue: "Sigue: rectas que no salen del cero.")

    static let dondeEmpieza = Leccion(
        titulo: "¿Dónde empieza?",
        saludo: "¿Y si la cubeta ya tenía agua cuando abriste la llave?",
        promesa: "Vas a leer y a dibujar rectas como y = 2𝒙 + 3.",
        idea: "El número solo dice dónde empieza la recta.",
        pasos: [
            Paso(frases: [
                Frase("La cubeta ya tenía *3 litros*.", juntar(ejes.trazos(), [ejes.punto(0, 3, r: 12, en: 1), .texto("3", 86, 262, 44, .amarillo, en: 1.2)]).fijos, ve: "Los ejes con un punto en el 3, sin avanzar a la derecha."),
                Frase("Y cada minuto caen ~2 más~.", [ejes.punto(1, 5, .rosa), ejes.punto(2, 7, .rosa, en: 0.3), ejes.punto(3, 9, .rosa, en: 0.6), ejes.recta((0, 3), (3, 9), .gis, en: 1)], ve: "Puntos en 1 y 5, 2 y 7, 3 y 9, unidos por una recta."),
            ]),
            Paso(frases: [
                Frase("En la regla, *el 3* es donde empieza…", [Trazo.texto("y =", 60, 180, 68).comoFijo, Trazo.texto("2𝒙", 156, 180, 68, en: 0.3).comoFijo, .texto("+ 3", 262, 180, 68, .amarillo, en: 0.6), .flecha(284, 270, 284, 200, en: 1), .texto("empieza", 262, 312, 36, .amarillo, en: 1.2)], ve: "y = 2x + 3. Una flecha señala el 3: empieza."),
                Frase("…y ~el 2~, lo que sube en cada paso.", [.flecha(138, 270, 138, 200, .rosa), .texto("sube", 130, 312, 36, .rosa, en: 0.4)], ve: "Otra flecha señala el 2: sube."),
            ]),
            Paso(frases: [
                Frase("¿Te acuerdas de las mesas? *Es la misma regla*.", [.texto("lugar × 2 + 2", 171, 150, 52), .texto("y = 2𝒙 + 2", 171, 270, 68, .amarillo, en: 0.7)], ve: "Lugar × 2 + 2. Abajo, y = 2x + 2."),
            ]),
            Paso(frases: [
                Frase("Esta recta *no pasa por el cero*.", juntar(ejes.trazos().fijos, [ejes.recta((0, 3), (3, 9), en: 0.9), ejes.punto(0, 0, .gis, r: 10, en: 1.6)]), ve: "La recta empieza en el 3. En el cero hay un punto solo."),
                Frase("Por eso ~no es proporcional~: el doble no da el doble.", [.texto("1 min: 5", 246, 276, 32, .rosa), .texto("2 min: 7", 246, 318, 32, .rosa, en: 0.4)], ve: "1 minuto, 5 litros. 2 minutos, 7 litros."),
            ]),
            Paso(frases: [
                Frase("¿Cuál recta es *y = 𝒙 + 4*? Tócala.", juntar(ejes.trazos(), [ejes.recta((0, 0), (2, 8), .gis, en: 0.6), ejes.recta((0, 4), (4, 8), .gis, en: 0.9), ejes.recta((0, 0), (5, 5), .gis, en: 1.2)]), ve: "Tres rectas: dos salen del cero y una del 4. Hay un lugar para tocar en cada punta."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [ejes.en(2, 8), ejes.en(4, 8), ejes.en(5, 5)], correcto: 1, marca: "sí",
                              bien: "¡Eso! Empieza en 4 y sube 1 en cada paso.", casi: "Casi. Primero busca cuál empieza en el 4.")),
            Paso(voz: .vale, frases: [
                Frase("Esta empieza más arriba. ¡Siempre va a ir ganando!", juntar(ejes.trazos(), [ejes.recta((0, 4), (1.2, 5.2), .rosa, en: 0.8), ejes.recta((0, 0), (1.2, 3.6), .gis, en: 1.2)]), ve: "Dos rectas que apenas empiezan: una sale del 4 y otra del cero, más parada."),
            ], cara: .piensa, pose: .barbilla, boton: "¿Tiene razón?"),
            Paso(frases: [
                Frase("Empieza arriba, pero ~sube lento~.", juntar(ejes.trazos().fijos, [ejes.recta((0, 4), (5, 9), .rosa, en: 0.7).comoFijo, ejes.recta((0, 0), (3, 9), .gis, en: 1.2).comoFijo]), ve: "Las dos rectas completas: se cruzan."),
                Frase("En el minuto 2 *la alcanzan*, y luego la pasan.", [ejes.punto(2, 6, r: 13)], ve: "Un punto donde se cruzan: 2 y 6."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Haz que la recta pase por los puntos", tipo: .recta(Recta(sube: 2, empieza: 3)),
                      guia: "¿Dónde empieza? Luego, ¿cuánto sube?", casi: "Casi. Primero busca el punto que está sobre el 0.", bien: "y = 2𝒙 + 3: empieza en 3 y sube 2."),
            Ejercicio(instruccion: "¿En qué se equivocó Vale?", tipo: .corregir(Correccion(
                dice: "Dibujé y = 2𝒙 + 1 y me quedó así.", dibujo: ("graficas", TemaGraficas.recta(1, 2)), error: "Cambió los dos números", otras: ["Se le olvidó el 1", "La dibujó acostada"],
                arregla: "Ahora arréglala: y = 2𝒙 + 1", .recta(Recta(sube: 2, empieza: 1)), guia: "¡Eso fue! El 2 es lo que sube; el 1, donde empieza.")),
                      guia: "Solo hay un error. ¿Dónde empieza su recta?", casi: "Casi. Su recta empieza en 2 y sube 1.", bien: "Empieza en 1 y sube 2 en cada paso."),
            Ejercicio(instruccion: "Lee la regla: y = 3𝒙 + 2", tipo: .escribir([Cuenta("Empieza en:", 2), Cuenta("En cada paso sube:", 3), Cuenta("Si 𝒙 = 5, y =", 17)]),
                      guia: "Un número va con la 𝒙 y el otro va solo.", casi: "Casi. El número solo dice dónde empieza.", bien: "2, 3 y 17."),
            Ejercicio(instruccion: "Un taxi cobra $10 más $5 por km", tipo: .elegir(["y = 10𝒙 + 5", "y = 5𝒙 + 10", "y = 15𝒙"], correcta: 1),
                      guia: "¿Cuánto cobra antes de avanzar?", casi: "Casi. Lo que se cobra por km va junto a la 𝒙.", bien: "Empieza en 10 y sube 5 por cada km."),
            Ejercicio(instruccion: "Toca los puntos de y = 𝒙 + 3", tipo: .plano(Plano(puntos: [Punto(0, 3), Punto(1, 4), Punto(2, 5), Punto(5, 8)], tabla: true)),
                      guia: "Usa la tabla: primero 𝒙, luego y.", casi: "Casi. 𝒙 va a la derecha; y, hacia arriba.", bien: "¡Listo! Ya puedes con el examen."),
        ],
        apunte: Apunte(
            trazos: juntar(chico.trazos(numeros: false), [chico.recta((0, 1), (3, 3.6), .gis), chico.punto(0, 1, r: 9), .texto("y = 2𝒙 + 3", 236, 58, 40), .texto("sube", 206, 106, 26, .rosa), .texto("empieza", 282, 106, 26, .amarillo), .linea("M208 68H250", .rosa), .linea("M290 68H314", .amarillo)]),
            descripcion: "y = 2x + 3: el 2 es lo que sube y el 3 donde empieza.",
            ideas: [.init(titulo: "El número solo: dónde empieza.", detalle: "y = 2𝒙 + 3 empieza en 3"), .init(titulo: "El que va con 𝒙: cuánto sube.", detalle: "y = 2𝒙 + 3 sube 2 en cada paso")],
            errorComun: "Cambiar los dos números de lugar."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    // MARK: Dibujos

    /// Minutos y litros.
    private static let ejes = Trazo.Ejes()
    /// El mapa del tesoro.
    private static let mapa = Trazo.Ejes(x: 50, y: 350, pasoX: 56, pasoY: 56, derecha: 4, arriba: 5)
    /// Los cuatro cuadrantes.
    private static let completo = Trazo.Ejes(x: 171, y: 200, pasoX: 48, pasoY: 48, derecha: 3, arriba: 3, izquierda: 3, abajo: 3)
    /// Para los apuntes.
    private static let chico = Trazo.Ejes(x: 24, y: 120, pasoX: 38, pasoY: 27, derecha: 3, arriba: 3)

    private static func fila(_ numeros: [Int], y: Double, _ tinta: Trazo.Tinta) -> [Trazo] {
        zip(numeros, 0...).map { .texto("\($0)", 130 + Double($1) * 54, y, 42, tinta, en: 0.2 + Double($1) * 0.2) }
    }
}
