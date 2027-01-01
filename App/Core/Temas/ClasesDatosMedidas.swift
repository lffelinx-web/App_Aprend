import Foundation

// Datos y azar: moda, media, mediana y rango.
extension Leccion {
    static let laModa = Leccion(
        titulo: "La moda",
        saludo: "En una zapatería, ¿de qué número conviene tener más pares?",
        promesa: "Vas a encontrar el dato que más se repite, sin confundirlo.",
        idea: "La moda es el dato que más se repite.",
        pasos: [
            Paso(frases: [
                Frase("Estos son los números de zapato que *vendió hoy*.", juntar(Trazo.fila([24, 25, 23, 25, 26], y: 60, paso: 62, tam: 38), Trazo.fila([25, 24, 25, 23, 24], y: 112, paso: 62, tam: 38, en: 0.5)).fijos, ve: "24, 25, 23, 25, 26, 25, 24, 25, 23 y 24."),
                Frase("Cuéntalos en una tabla: la frecuencia *de cada número*.", Trazo.tabla([["número", "23", "24", "25", "26"], ["pares", "2", "3", "4", "1"]], xs: [62, 140, 192, 244, 296], y: 196, paso: 58, tam: 32).fijos, ve: "Del 23 vendió 2 pares; del 24, 3; del 25, 4, y del 26, 1."),
                Frase("El ~25~ salió 4 veces: más que ningún otro.", [.linea("M222 166V272H266V166Z", .rosa, grosor: 5), .texto("¡el 25!", 171, 350, 52, .rosa, en: 0.5)], ve: "El 25 está marcado."),
            ]),
            Paso(frases: [
                Frase("Ese dato se llama *la moda*: el que más se repite.", [Trazo.texto("la moda es 25", 171, 130, 52, .amarillo)].fijos, ve: "La moda es 25."),
                Frase("No es 4: el ~4~ solo dice *cuántas veces* salió.", [.texto("el 25 salió 4 veces", 171, 250, 36, .rosa), .texto("moda: 25, no 4", 171, 330, 42, en: 0.7)], ve: "El 25 salió 4 veces. La moda es 25, no 4."),
            ]),
            Paso(frases: [
                Frase("En una gráfica, la moda es *la barra más alta*.", Trazo.grafica([("23", 2, .gis), ("24", 3, .gis), ("25", 4, .amarillo), ("26", 1, .gis)], x: 62, y: 290, ancho: 260, alto: 220, tope: 4, cada: 1, tam: 28).fijos, ve: "Cuatro barras. La más alta es la del 25."),
                Frase("La altura dice cuántas; la moda ~está abajo~: el 25.", [.rodea(224, 310, 27, .rosa), .texto("moda: 25", 171, 388, 46, .rosa, en: 0.5)], ve: "El 25, debajo de la barra más alta, está rodeado."),
            ]),
            Paso(frases: [
                Frase("También sirve *con palabras*: sabores, deportes, colores.", Trazo.tabla([["sabor", "votos"], ["fresa", "8"], ["mango", "7"], ["limón", "5"]], xs: [102, 240], y: 70, paso: 60, tam: 38).fijos, ve: "Fresa, 8 votos; mango, 7, y limón, 5."),
                Frase("Aquí la moda es ~fresa~. No hubo que hacer cuentas.", [.texto("moda: fresa", 171, 340, 50, .rosa)], ve: "La moda es fresa."),
            ]),
            Paso(frases: [
                Frase("Puede haber *empate*: el 3 y el 7 salen dos veces.", Trazo.fila([3, 3, 5, 7, 7], y: 90, paso: 60, tam: 52, marcados: [0: .amarillo, 1: .amarillo, 3: .amarillo, 4: .amarillo]).fijos, ve: "3, 3, 5, 7 y 7."),
                Frase("Entonces hay *dos modas*: 3 y 7.", [Trazo.texto("modas: 3 y 7", 171, 166, 46, .amarillo)].fijos, ve: "Las modas son 3 y 7."),
                Frase("Y si ninguno se repite, ~no hay moda~.", juntar(Trazo.fila([2, 4, 5, 8, 9], y: 276, paso: 60, tam: 52), [.texto("no hay moda", 171, 352, 46, .rosa, en: 0.7)]), ve: "2, 4, 5, 8 y 9: no hay moda."),
            ]),
            Paso(frases: [
                Frase("Estas son sus edades. ¿Cuál es *la moda*?", juntar(Trazo.fila([12, 13, 13, 14, 13, 12], y: 84, paso: 52, tam: 38, .amarillo), Trazo.opciones(["3", "14", "13"], 54)), ve: "12, 13, 13, 14, 13 y 12. Las opciones son 3, 14 y 13."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesDatos, correcto: 2, marca: "sí", bien: "¡Eso! El 13 sale 3 veces.", casi: "Casi. Busca el dato que más sale, no cuántas veces.")),
            Paso(voz: .estela, frases: [
                Frase("¿La moda es siempre el número más grande?", juntar(Trazo.fila([2, 2, 2, 9], y: 150, paso: 66, tam: 62), [.texto("¿es el 9?", 171, 290, 50, .rosa, en: 0.8)]), ve: "2, 2, 2 y 9. ¿Es el 9?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No. El 9 es el más grande, pero *salió una sola vez*.", Trazo.fila([2, 2, 2, 9], y: 110, paso: 66, tam: 62, marcados: [3: .amarillo]).fijos, ve: "2, 2, 2 y 9."),
                Frase("El 2 salió tres veces: ~la moda es 2~.", [.texto("moda: 2", 171, 240, 60, .rosa)], ve: "La moda es 2."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuál es la moda?", tipo: .mira(Lamina(Trazo.fila([5, 7, 5, 8, 5, 7], x: 167, y: 90, paso: 48, tam: 46), ve: "5, 7, 5, 8, 5 y 7."), .escribir([Cuenta("Moda:", 5)])),
                      guia: "¿Qué número sale más veces?", casi: "Casi. Cuenta cuántas veces sale cada uno.", bien: "El 5 salió 3 veces."),
            Ejercicio(instruccion: "¿Cuál mascota es la moda?", tipo: .mira(Lamina(Trazo.grafica([("perro", 6, .amarillo), ("gato", 8, .amarillo), ("pez", 3, .amarillo)], x: 50, y: 120, ancho: 260, alto: 100, tope: 8, cada: 2, tam: 18), ve: "Perro llega a 6; gato, a 8, y pez, a la mitad entre 2 y 4."), .elegir(["Gato", "8", "Perro"], correcta: 0)),
                      guia: "Busca la barra más alta y lee su nombre.", casi: "Casi. La moda es el dato, no su altura.", bien: "Gato tiene la barra más alta."),
            Ejercicio(instruccion: "¿Cuál es la moda?", tipo: .mira(Lamina(Trazo.fila([4, 6, 6, 9, 4, 2], x: 167, y: 90, paso: 48, tam: 46), ve: "4, 6, 6, 9, 4 y 2."), .elegir(["Hay dos: 4 y 6", "Solo el 6", "No hay moda"], correcta: 0)),
                      guia: "¿Hay empate?", casi: "Casi. Cuenta otra vez los que se repiten.", bien: "El 4 y el 6 salen dos veces cada uno."),
            Ejercicio(instruccion: "¿Qué dato agregas para que la moda sea 8?", tipo: .mira(Lamina(Trazo.fila([5, 8, 3, 8, 5], x: 140, y: 90, paso: 48, tam: 46) + [.texto("¿?", 292, 90, 44, .amarillo)], ve: "5, 8, 3, 8, 5 y uno más que falta."), .escribir([Cuenta("Agrego un", 8)])),
                      guia: "Ahora el 5 y el 8 están empatados.", casi: "Casi. ¿Cuál tiene que salir una vez más?", bien: "Así el 8 sale 3 veces y el 5, solo 2."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "En 2, 5, 5, 5, 9 la moda es 3.", dibujo: nil, error: "Dijo cuántas veces, no el dato", otras: ["Debía decir el más grande", "Debía sumar todos"],
                arregla: "Entonces, ¿cuál es la moda?", .escribir([Cuenta("Moda:", 5)]), guia: "¿Qué dato salió esas 3 veces?")),
                      guia: "¿El 3 está entre los datos?", casi: "Casi. El 3 salió de contar algo. ¿Qué contó?", bien: "¡Listo! El 5 sale 3 veces: la moda es 5."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fila([2, 5, 5, 5, 9], x: 167, y: 62, paso: 56, tam: 46, marcados: [1: .amarillo, 2: .amarillo, 3: .amarillo]), [.texto("moda: 5", 167, 120, 42, .amarillo)]),
            descripcion: "2, 5, 5, 5 y 9. La moda es 5.",
            ideas: [.init(titulo: "La moda es el dato que más se repite.", detalle: "Sirve también con palabras"), .init(titulo: "Puede haber dos modas, o ninguna.", detalle: "3, 3, 5, 7, 7: modas 3 y 7")],
            errorComun: "Decir cuántas veces salió en lugar del dato."),
        sigue: "Sigue: emparejar torres para sacar el promedio.")

    static let laMedia = Leccion(
        titulo: "La media",
        saludo: "Unos leyeron mucho y otros, poquito. ¿Y si fuera parejo?",
        promesa: "Vas a emparejar torres y a descubrir de dónde sale el promedio.",
        idea: "Júntalo todo y repártelo parejo.",
        pasos: [
            Paso(frases: [
                Frase("Tres amigos leyeron *2, 7 y 3* libros.", juntar(Trazo.torres([2, 7, 3], x: 76, y: 290, lado: 34, paso: 80), [.texto("2", 93, 330, 34), .texto("7", 173, 330, 34), .texto("3", 253, 330, 34)]), ve: "Tres torres de cubos: una de 2, otra de 7 y otra de 3."),
                Frase("La alta le pasa cubos *a las bajas*…", [.linea("M164 40Q110 30 96 200M82 186L96 202L108 184", .rosa, grosor: 5), .linea("M184 40Q244 30 254 166M240 152L254 168L268 150", .rosa, grosor: 5, en: 0.5)], ve: "Dos flechas salen de la torre de 7 hacia las otras."),
            ]),
            Paso(frases: [
                Frase("…hasta que todas quedan *igual de altas*: 4.", juntar(Trazo.torres([4, 4, 4], x: 76, y: 210, lado: 34, paso: 80, nuevos: [2, 0, 1]), [.linea("M50 72H292", .gis, grosor: 3, en: 0.9), .texto("4", 316, 84, 36, en: 1)]).fijos, ve: "Las tres torres miden 4. Los cubos que se pasaron están en rosa."),
                Frase("Ese 4 es *la media*: lo que toca si se reparte parejo.", [Trazo.texto("la media: 4", 171, 284, 52, .amarillo)].fijos, ve: "La media es 4."),
                Frase("También le dicen ~promedio~, como el de tu boleta.", [.texto("o promedio", 171, 350, 44, .rosa)], ve: "O promedio."),
            ]),
            Paso(frases: [
                Frase("¿Y sin torres? Primero, *júntalo todo*.", [Trazo.texto("2 + 7 + 3 = 12", 171, 96, 50, .amarillo)].fijos, ve: "2 más 7 más 3 es igual a 12."),
                Frase("Luego repártelo ~entre los 3 amigos~.", [Trazo.texto("12 ÷ 3 = 4", 171, 196, 56, .rosa)].fijos, ve: "12 entre 3 es igual a 4."),
                Frase("*Suma y divide*: es lo mismo que emparejar.", [.texto("suma y divide", 171, 320, 50, .amarillo)], ve: "Suma y divide."),
            ]),
            Paso(frases: [
                Frase("Prueba con calificaciones: *5, 9, 10 y 8*.", [Trazo.texto("5 + 9 + 10 + 8 = 32", 171, 100, 38, .amarillo)].fijos, ve: "5 más 9 más 10 más 8 es igual a 32."),
                Frase("¿Entre cuánto? Son ~4 calificaciones~: entre 4.", [Trazo.texto("32 ÷ 4 = 8", 171, 200, 56, .rosa)].fijos, ve: "32 entre 4 es igual a 8."),
                Frase("Tu promedio es *8*, como si siempre sacaras 8.", [.texto("promedio: 8", 171, 320, 52, .amarillo)], ve: "El promedio es 8."),
            ]),
            Paso(frases: [
                Frase("¿Y si alguien tiene *cero*? También cuenta.", juntar(Trazo.torres([0, 5, 4], x: 86, y: 196, lado: 30, paso: 74), [.texto("0", 101, 232, 32, .amarillo), .texto("5", 175, 232, 32), .texto("4", 249, 232, 32)]).fijos, ve: "Tres lugares: uno sin cubos, otro con 5 y otro con 4."),
                Frase("Son 9 cubos para *3 personas*, no para 2.", [Trazo.texto("9 ÷ 3 = 3", 171, 304, 52, .rosa)].fijos, ve: "9 entre 3 es igual a 3."),
                Frase("A quien tiene 0 también ~le toca su parte~.", [.texto("el 0 cuenta", 171, 380, 46, .rosa)], ve: "El 0 cuenta."),
            ]),
            Paso(frases: [
                Frase("La media puede llevar punto: *3 y 4* goles.", [Trazo.texto("3 + 4 = 7", 171, 100, 50, .amarillo), .texto("7 ÷ 2 = 3.5", 171, 180, 50, .amarillo, en: 0.5)].fijos, ve: "3 más 4 es 7. 7 entre 2 es 3.5."),
                Frase("Nadie mete medio gol: es ~lo que tocaría parejo~.", [.texto("3.5 goles por juego", 171, 300, 34, .rosa)], ve: "3.5 goles por juego."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es la media de *4, 9 y 5*?", juntar(Trazo.fila([4, 9, 5], y: 84, paso: 78, tam: 52, .amarillo), Trazo.opciones(["6", "18", "9"], 54)), ve: "4, 9 y 5. Las opciones son 6, 18 y 9."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesDatos, correcto: 0, marca: "sí", bien: "¡Eso! Suman 18, y 18 ÷ 3 = 6.", casi: "Casi. Súmalos y reparte entre los 3.")),
            Paso(voz: .estela, frases: [
                Frase("¿La media puede ser mayor que todos los datos?", juntar(Trazo.fila([2, 7, 3], y: 130, paso: 80, tam: 56), [.texto("¿media: 9?", 171, 270, 50, .rosa, en: 0.6)]), ve: "2, 7 y 3. ¿La media puede ser 9?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No. Al emparejar, *las altas bajan y las bajas suben*.", juntar(Trazo.torres([2, 7, 3], x: 90, y: 240, lado: 28, paso: 68), [.linea("M70 128H268", .rosa, grosor: 5, en: 0.9), .texto("4", 296, 140, 38, .rosa, en: 1.1)]).fijos, ve: "Las torres de 2, 7 y 3, con una raya a la altura 4."),
                Frase("Queda ~entre el menor y el mayor~. ¡Así la revisas!", [.texto("2 < 4 < 7", 171, 330, 56, .rosa)], ve: "4 está entre 2 y 7."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Empareja las tres torres", tipo: .emparejar(Torres([2, 6, 4])),
                      guia: "Toca una torre alta y luego una baja.", casi: "Casi. Pasa cubos de la más alta a la más baja.", bien: "Todas quedaron en 4: esa es la media."),
            Ejercicio(instruccion: "Empareja las torres. ¿Cuánto mide cada una?", tipo: .emparejar(Torres([1, 7, 2, 6])),
                      guia: "Toca una torre alta y luego una baja.", casi: "Casi. Pasa cubos de la más alta a la más baja.", bien: "1 + 7 + 2 + 6 = 16, y 16 ÷ 4 = 4. ¡Lo mismo!"),
            Ejercicio(instruccion: "Saca la media de 3, 8 y 4", tipo: .escribir([Cuenta("3 + 8 + 4 =", 15), Cuenta("15 ÷ 3 =", 5)]),
                      guia: "Primero junta y luego reparte.", casi: "Casi. Revisa la cuenta con calma.", bien: "La media es 5: entre el 3 y el 8."),
            Ejercicio(instruccion: "Metiste 0, 4, 2 y 6 goles. Saca la media", tipo: .escribir([Cuenta("Todos juntos:", 12), Cuenta("Media:", 3)]),
                      guia: "El juego sin goles también cuenta.", casi: "Casi. ¿Entre cuántos juegos repartes?", bien: "12 ÷ 4 = 3 goles por juego."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "La media de 6, 0 y 9 es 15 ÷ 2 = 7.5.", dibujo: nil, error: "No contó el 0: son 3 datos", otras: ["Sumó mal los datos", "Debía multiplicar por 3"],
                arregla: "¿Cuál es la media?", .escribir([Cuenta("15 ÷ 3 =", 5)]), guia: "Reparte entre los tres datos.")),
                      guia: "¿Cuántos datos hay?", casi: "Casi. 6 + 0 + 9 sí es 15. Mira entre cuánto dividió.", bien: "¡Listo! 15 ÷ 3 = 5. El 0 también cuenta."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.torres([2, 7, 3], x: 22, y: 128, lado: 17, paso: 40), [.linea("M10 60H136", .rosa, grosor: 4), .texto("2 + 7 + 3 = 12", 234, 58, 28), .texto("12 ÷ 3 = 4", 234, 108, 34, .rosa)]),
            descripcion: "Torres de 2, 7 y 3 con una raya en el 4. 2 más 7 más 3 es 12, y 12 entre 3 es 4.",
            ideas: [.init(titulo: "Media o promedio: suma y divide.", detalle: "Divide entre cuántos datos hay"), .init(titulo: "Queda entre el menor y el mayor.", detalle: "Así revisas si tiene sentido")],
            errorComun: "No contar a los que tienen 0."),
        sigue: "Sigue: el que queda justo en medio.")

    static let laMediana = Leccion(
        titulo: "La mediana",
        saludo: "Fórmense por estatura. ¿Quién queda justo en medio?",
        promesa: "Vas a ordenar los datos y a encontrar el que queda justo en medio.",
        idea: "La mediana es el de en medio, ya en orden.",
        pasos: [
            Paso(frases: [
                Frase("Cinco amigos, *cada uno de su tamaño*.", personas([156, 171, 144, 162, 150], y: 190), ve: "Cinco personas en desorden: 156, 171, 144, 162 y 150 centímetros."),
                Frase("Fórmalos *del más bajo al más alto*.", personas([144, 150, 156, 162, 171], y: 380, marcada: 2).fijos, ve: "Las mismas personas en orden: 144, 150, 156, 162 y 171."),
                Frase("El de en medio tiene ~dos antes y dos después~.", [.flecha(171, 208, 171, 238, .rosa)], ve: "Una flecha señala a la persona de en medio, de 156 centímetros."),
            ]),
            Paso(frases: [
                Frase("Su estatura, 156 cm, es *la mediana* del grupo.", [Trazo.texto("la mediana: 156", 171, 120, 46, .amarillo)].fijos, ve: "La mediana es 156."),
                Frase("Hay ~tantos más bajos~ como más altos.", [.texto("2 más bajos", 171, 230, 40, .rosa), .texto("2 más altos", 171, 290, 40, .rosa, en: 0.3)], ve: "2 más bajos y 2 más altos."),
            ]),
            Paso(frases: [
                Frase("Ahora con goles. ¿El de en medio es el *9*?", juntar(Trazo.fila([7, 2, 9, 4, 3], y: 80, paso: 60, tam: 52), [.rodea(171, 64, 30, .amarillo, en: 0.7)]).fijos, ve: "7, 2, 9, 4 y 3. El 9 está rodeado."),
                Frase("¡Espera! Están revueltos. *Primero, ordena*.", Trazo.fila([2, 3, 4, 7, 9], y: 220, paso: 60, tam: 52, .amarillo, en: 0.3, cada: 0.2).fijos, ve: "En orden: 2, 3, 4, 7 y 9."),
                Frase("Ahora sí: la mediana es ~4~.", [.rodea(171, 204, 30), .texto("mediana: 4", 171, 334, 50, .rosa, en: 0.4)], ve: "El 4 está rodeado: es la mediana."),
            ]),
            Paso(frases: [
                Frase("¿Son muchos? *Tacha uno de cada lado*.", juntar(Trazo.fila([1, 3, 4, 6, 8, 8, 9], y: 110, paso: 44, tam: 44), [.tachado(39, 95, 15, en: 0.9), .tachado(303, 95, 15, en: 1.2)]).fijos, ve: "1, 3, 4, 6, 8, 8 y 9. El 1 y el 9 están tachados."),
                Frase("Sigue, siempre uno de cada lado, *hasta que quede uno*.", [Trazo.tachado(83, 95, 15), .tachado(259, 95, 15, en: 0.2), .tachado(127, 95, 15, en: 0.7), .tachado(215, 95, 15, en: 0.9)].fijos, ve: "Ya solo queda el 6 sin tachar."),
                Frase("Quedó el ~6~: esa es la mediana.", [.rodea(171, 95, 21), .texto("mediana: 6", 171, 250, 52, .rosa, en: 0.4)], ve: "La mediana es 6."),
            ]),
            Paso(frases: [
                Frase("¿Hay repetidos? *Escríbelos todos*, cada vez que salen.", Trazo.fila([3, 3, 3, 5, 8, 9, 9], y: 100, paso: 44, tam: 44, marcados: [0: .amarillo, 1: .amarillo, 2: .amarillo, 5: .amarillo, 6: .amarillo]).fijos, ve: "3, 3, 3, 5, 8, 9 y 9."),
                Frase("Cada uno *es una persona distinta*. La mediana es ~5~.", [.rodea(171, 85, 21), .texto("mediana: 5", 171, 230, 52, .rosa, en: 0.4)], ve: "El 5 está en medio: es la mediana."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es *la mediana* de estos cinco?", juntar(Trazo.fila([6, 1, 8, 3, 5], y: 84, paso: 58, tam: 50, .amarillo), Trazo.opciones(["8", "5", "3"], 54)), ve: "6, 1, 8, 3 y 5. Las opciones son 8, 5 y 3."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesDatos, correcto: 1, marca: "sí", bien: "¡Eso! En orden: 1, 3, 5, 6, 8.", casi: "Casi. Primero ponlos en orden.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si los ordeno *de mayor a menor*?", Trazo.fila([9, 7, 4, 3, 2], y: 170, paso: 60, tam: 54, en: 0.1, cada: 0.2), ve: "9, 7, 4, 3 y 2."),
            ], cara: .sorpresa, pose: .arriba, boton: "¡Buena idea!", estelaSonrie: true),
            Paso(frases: [
                Frase("¡También sirve! En medio *sigue estando el 4*.", juntar(Trazo.fila([9, 7, 4, 3, 2], y: 110, paso: 60, tam: 54), [.rodea(171, 93, 31, .amarillo, en: 0.5)]).fijos, ve: "9, 7, 4, 3 y 2. El 4 está en medio."),
                Frase("Lo que importa es que ~estén en orden~.", [.texto("primero, en orden", 171, 260, 40, .rosa)], ve: "Primero, en orden."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Toca del menor al mayor", tipo: .ordenar([9, 4, 7, 2, 6]),
                      guia: "Así empieza toda mediana.", casi: "Casi. ¿Cuál es el más chico de los que quedan?", bien: "2, 4, 6, 7, 9: en medio quedó el 6."),
            Ejercicio(instruccion: "Ya están en orden. ¿Cuál es la mediana?", tipo: .mira(Lamina(Trazo.fila([12, 15, 19, 20, 28], x: 167, y: 90, paso: 60, tam: 42), ve: "12, 15, 19, 20 y 28."), .escribir([Cuenta("Mediana:", 19)])),
                      guia: "Tacha uno de cada lado.", casi: "Casi. Deben quedar dos de cada lado.", bien: "Dos antes y dos después del 19."),
            Ejercicio(instruccion: "¿Cuál es la mediana?", tipo: .mira(Lamina(Trazo.fila([8, 3, 10, 5, 1], x: 167, y: 90, paso: 60, tam: 46), ve: "8, 3, 10, 5 y 1, en desorden."), .escribir([Cuenta("Mediana:", 5)])),
                      guia: "¡Ojo, están revueltos!", casi: "Casi. Ordénalos en tu libreta y busca el de en medio.", bien: "En orden: 1, 3, 5, 8, 10."),
            Ejercicio(instruccion: "La mediana de 5 sueldos es $300. ¿Qué dice?", tipo: .elegir(["2 ganan eso o más, y 2, eso o menos", "Todos ganan $300", "El que más gana recibe $300"], correcta: 0),
                      guia: "Imagínalos formados, del menor al mayor.", casi: "Casi. Es el de en medio: ¿cuántos hay de cada lado?", bien: "El de en medio tiene dos de cada lado."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "En 4, 9, 2, 7, 5 la mediana es 2.", dibujo: nil, error: "No los ordenó primero", otras: ["Debía sumarlos", "Debía decir el más grande"],
                arregla: "¿Cuál es la mediana?", .escribir([Cuenta("Mediana:", 5)]), guia: "En orden: 2, 4, 5, 7, 9.")),
                      guia: "El 2 es el más chico. ¿Puede quedar en medio?", casi: "Casi. Mira cómo estaban escritos los números.", bien: "¡Listo! Ya en orden, en medio está el 5."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fila([2, 3, 4, 7, 9], x: 167, y: 58, paso: 56, tam: 44), [.tachado(55, 43, 17), .tachado(279, 43, 17), .tachado(111, 43, 17), .tachado(223, 43, 17), .rodea(167, 43, 25, .amarillo), .texto("mediana: 4", 167, 122, 38, .amarillo)]),
            descripcion: "2, 3, 4, 7 y 9. Tachados los de las orillas, queda el 4: es la mediana.",
            ideas: [.init(titulo: "Primero ordena; luego busca el de en medio.", detalle: "Tacha uno de cada lado"), .init(titulo: "Los repetidos se escriben todos.", detalle: "3, 3, 3, 5, 8, 9, 9: mediana 5")],
            errorComun: "Buscar el de en medio sin ordenar."),
        sigue: "Sigue: ¿y si en medio quedan dos?")

    static let dosEnMedio = Leccion(
        titulo: "Dos en medio",
        saludo: "Hoy son seis amigos. ¡Y en medio quedaron dos!",
        promesa: "Vas a sacar la mediana cuando en medio quedan dos datos.",
        idea: "Con dos en medio, la mediana va entre ellos.",
        pasos: [
            Paso(frases: [
                Frase("Seis edades, *ya en orden*.", Trazo.fila([10, 11, 12, 14, 15, 18], y: 110, paso: 52, tam: 40).fijos, ve: "10, 11, 12, 14, 15 y 18."),
                Frase("Tacha *uno de cada lado*, y otra vez.", [Trazo.tachado(41, 96), .tachado(301, 96, en: 0.2), .tachado(93, 96, en: 0.8), .tachado(249, 96, en: 1)].fijos, ve: "Quedan el 12 y el 14."),
                Frase("Quedaron ~dos en medio~: 12 y 14. ¿Cuál es?", [.rodea(145, 96, 23), .rodea(197, 96, 23, en: 0.3), .texto("¿12 o 14?", 171, 250, 52, .rosa, en: 0.7)], ve: "El 12 y el 14 están rodeados."),
            ]),
            Paso(frases: [
                Frase("Ninguno. La mediana va *justo entre los dos*.", [Trazo.linea("M50 160H292M70 148V172M171 148V172M272 148V172"), .texto("12", 70, 214, 40), .texto("14", 272, 214, 40), .flecha(171, 92, 171, 138, .amarillo, en: 0.6)].fijos, ve: "Una recta con el 12 y el 14. Una flecha señala la mitad."),
                Frase("Entre 12 y 14 está el ~13~: esa es la mediana.", [.bola(Lugar(171, 160), .rosa, r: 12), .texto("13", 171, 214, 40, .rosa), .texto("mediana: 13", 171, 320, 50, .rosa, en: 0.3)], ve: "El punto de en medio es 13."),
            ]),
            Paso(frases: [
                Frase("Si no la ves luego luego, *súmalos*…", [Trazo.texto("12 + 14 = 26", 171, 110, 52, .amarillo)].fijos, ve: "12 más 14 es igual a 26."),
                Frase("…y *divide entre 2*, porque son dos números.", [Trazo.texto("26 ÷ 2 = 13", 171, 200, 52, .amarillo)].fijos, ve: "26 entre 2 es igual a 13."),
                Frase("Es la media ~de esos dos, nada más~. Los otros no entran.", [.texto("solo los de en medio", 171, 310, 34, .rosa)], ve: "Solo los de en medio."),
            ]),
            Paso(frases: [
                Frase("A veces sale con punto: entre *7 y 8*.", [Trazo.texto("7 + 8 = 15", 171, 100, 50), .texto("15 ÷ 2 = 7.5", 171, 180, 50, .amarillo, en: 0.5)].fijos, ve: "7 más 8 es 15. 15 entre 2 es 7.5."),
                Frase("No importa que el 7.5 ~no esté en la lista~.", [.texto("mediana: 7.5", 171, 300, 50, .rosa)], ve: "La mediana es 7.5."),
            ]),
            Paso(frases: [
                Frase("Y si los dos son iguales, *es ese mismo*.", juntar(Trazo.fila([4, 9, 9, 11], y: 130, paso: 70, tam: 54, marcados: [1: .amarillo, 2: .amarillo]), [.texto("mediana: 9", 171, 260, 52, .amarillo, en: 0.6)]), ve: "4, 9, 9 y 11. La mediana es 9."),
            ]),
            Paso(frases: [
                Frase("¿Quedará uno o dos? *Cuenta los datos*.", juntar(Trazo.canicas("BBBBB", x: 71, y: 80, r: 13, paso: 34), [.texto("5", 284, 94, 42, .amarillo)]).fijos, ve: "Cinco puntos."),
                Frase("*Impar*, como 5: queda uno en medio.", [Trazo.punto(139, 80, .amarillo, r: 15), .texto("impar: uno", 171, 160, 42, .amarillo, en: 0.3)].fijos, ve: "Con 5 puntos, uno queda en medio."),
                Frase("~Par~, como 6: quedan dos.", juntar(Trazo.canicas("BBRRBB", x: 54, y: 246, r: 13, paso: 34), [.texto("6", 284, 260, 42, .rosa), .texto("par: dos", 171, 330, 42, .rosa, en: 0.5)]), ve: "Con 6 puntos, dos quedan en medio."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es *la mediana* de estos cuatro?", juntar(Trazo.fila([3, 5, 9, 20], y: 84, paso: 68, tam: 50, .amarillo), Trazo.opciones(["7", "5", "9"], 54)), ve: "3, 5, 9 y 20. Las opciones son 7, 5 y 9."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesDatos, correcto: 0, marca: "sí", bien: "¡Eso! 5 + 9 = 14, y 14 ÷ 2 = 7.", casi: "Casi. En medio quedan el 5 y el 9. ¿Qué hay entre ellos?")),
            Paso(voz: .estela, frases: [
                Frase("¿No puedo escoger uno de los dos y ya?", juntar(Trazo.fila([10, 11, 12, 14, 15, 18], y: 140, paso: 52, tam: 40, marcados: [2: .rosa]), [.texto("¿el 12?", 171, 270, 50, .rosa, en: 0.8)]), ve: "10, 11, 12, 14, 15 y 18. ¿El 12?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Con el 12 quedan *2 antes y 3 después*: no es la mitad.", juntar(Trazo.fila([10, 11, 12, 14, 15, 18], y: 80, paso: 52, tam: 40, marcados: [2: .amarillo]), [.texto("2", 67, 136, 34, .amarillo, en: 0.6), .texto("3", 249, 136, 34, .amarillo, en: 0.8)]), ve: "Antes del 12 hay 2 números; después, 3."),
                Frase("Con 13 quedan ~tres antes y tres después~. ¡Parejo!", juntar(Trazo.fila([10, 11, 12, 14, 15, 18], y: 236, paso: 52, tam: 40), [.linea("M171 196V252", .rosa, grosor: 6, en: 0.6), .texto("13", 171, 294, 40, .rosa, en: 0.7), .texto("3", 93, 294, 34, .rosa, en: 0.9), .texto("3", 249, 294, 34, .rosa, en: 1)]), ve: "Una raya entre el 12 y el 14: tres números de cada lado."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Qué número está justo a la mitad?", tipo: .escribir([Cuenta("Entre 10 y 16:", 13), Cuenta("Entre 20 y 30:", 25), Cuenta("Entre 4 y 5:", decimal: 4.5)]),
                      guia: "Suma los dos y divide entre 2.", casi: "Casi. Debe quedar igual de lejos de los dos.", bien: "¡Eso es lo único nuevo de hoy!"),
            Ejercicio(instruccion: "Ya están en orden. ¿Cuál es la mediana?", tipo: .mira(Lamina(Trazo.fila([2, 6, 10, 15], x: 167, y: 90, paso: 70, tam: 46), ve: "2, 6, 10 y 15."), .escribir([Cuenta("Mediana:", 8)])),
                      guia: "¿Cuáles dos quedan en medio?", casi: "Casi. Usa solo los dos de en medio.", bien: "6 + 10 = 16, y 16 ÷ 2 = 8."),
            Ejercicio(instruccion: "¿Cuál es la mediana?", tipo: .mira(Lamina(Trazo.fila([12, 1, 7, 3], x: 167, y: 90, paso: 70, tam: 46), ve: "12, 1, 7 y 3, en desorden."), .escribir([Cuenta("Mediana:", 5)])),
                      guia: "¿Están en orden?", casi: "Casi. Primero ordénalos: 1, 3, 7, 12.", bien: "En medio, 3 y 7. Entre ellos, el 5."),
            Ejercicio(instruccion: "Hay 8 datos en orden. ¿Cuántos hay en medio?", tipo: .elegir(["Dos", "Uno", "Ninguno"], correcta: 0),
                      guia: "¿8 es par o impar?", casi: "Casi. Tacha uno de cada lado, en tu libreta.", bien: "8 es par: quedan 3 de cada lado y dos en medio."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "En 2, 4, 8, 12 la mediana es 8.", dibujo: nil, error: "Tomó solo uno de los dos", otras: ["No estaban en orden", "Debía sumar los cuatro"],
                arregla: "¿Cuál es la mediana?", .escribir([Cuenta("(4 + 8) ÷ 2 =", 6)]), guia: "Va justo entre el 4 y el 8.")),
                      guia: "¿Cuántos quedan antes del 8? ¿Y después?", casi: "Casi. Hay cuatro datos: ¿cuántos quedan en medio?", bien: "¡Listo! 12 ÷ 2 = 6: dos antes y dos después."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fila([10, 11, 12, 14, 15, 18], x: 167, y: 50, paso: 50, tam: 34, marcados: [2: .amarillo, 3: .amarillo]), [.texto("(12 + 14) ÷ 2 = 13", 167, 114, 36, .amarillo)]),
            descripcion: "10, 11, 12, 14, 15 y 18. En medio, 12 y 14: su mitad es 13.",
            ideas: [.init(titulo: "Si son pares, en medio quedan dos.", detalle: "Súmalos y divide entre 2"), .init(titulo: "La mediana puede no estar en la lista.", detalle: "Entre 7 y 8: mediana 7.5")],
            errorComun: "Escoger uno de los dos de en medio."),
        sigue: "Sigue: ¿qué tan separados están los datos?")

    static let elRango = Leccion(
        titulo: "El rango",
        saludo: "Ana y Beto tienen el mismo promedio… ¡y son muy distintos!",
        promesa: "Vas a medir qué tan separados están los datos con una resta.",
        idea: "Rango: el mayor menos el menor.",
        pasos: [
            Paso(frases: [
                Frase("Ana saca *7, 8, 8 y 9*. Su promedio es 8.", juntar(regla(110), puntos([7, 8, 8, 9], y: 110, .amarillo, en: 0.6), [.texto("Ana", 44, 44, 34, .amarillo)]).fijos, ve: "En una recta del 5 al 10, los puntos de Ana están juntos: 7, 8, 8 y 9."),
                Frase("Beto saca ~5, 7, 10 y 10~. ¡También promedia 8!", juntar(regla(270), puntos([5, 7, 10, 10], y: 270, .rosa, en: 0.6), [.texto("Beto", 50, 204, 34, .rosa)]).fijos, ve: "Los puntos de Beto están separados: 5, 7, 10 y 10."),
                Frase("Ana es pareja; Beto *sube y baja*. El promedio no lo dice.", [.texto("¿cómo se mide eso?", 171, 378, 32)], ve: "¿Cómo se mide eso?"),
            ]),
            Paso(frases: [
                Frase("De Beto, busca *el mayor*, 10, y ~el menor~, 5.", [Trazo.texto("mayor: 10", 171, 90, 46, .amarillo), .texto("menor: 5", 171, 156, 46, .rosa, en: 0.4)].fijos, ve: "El mayor es 10 y el menor, 5."),
                Frase("Réstalos: *10 − 5 = 5*. Eso hay de punta a punta.", [Trazo.texto("10 − 5 = 5", 171, 250, 56, .amarillo)].fijos, ve: "10 menos 5 es igual a 5."),
                Frase("Ese número es ~el rango~.", [.texto("rango: 5", 171, 346, 56, .rosa)], ve: "El rango es 5."),
            ]),
            Paso(frases: [
                Frase("¿Y el de Ana? Su mayor es 9 y su menor, 7.", [Trazo.texto("9 − 7 = 2", 171, 100, 56, .amarillo)].fijos, ve: "9 menos 7 es igual a 2."),
                Frase("Rango *chico*: datos parecidos.", [Trazo.texto("2: parejos", 171, 210, 46, .amarillo)].fijos, ve: "2: parejos."),
                Frase("Rango ~grande~: datos separados.", [.texto("5: separados", 171, 300, 46, .rosa)], ve: "5: separados."),
            ]),
            Paso(frases: [
                Frase("Lo usas a diario: «hoy, mínima de *6°* y máxima de *24°*».", [Trazo.texto("de 6° a 24°", 171, 110, 54, .amarillo)].fijos, ve: "De 6 a 24 grados."),
                Frase("24 − 6 = ~18°~ de diferencia. ¡Lleva suéter!", [.texto("24 − 6 = 18", 171, 230, 54, .rosa)], ve: "24 menos 6 es igual a 18."),
            ]),
            Paso(frases: [
                Frase("¿Y si baja de cero? De *−3°* a *12°*.", [Trazo.linea("M40 130H302M50 118V142M102 118V142M292 118V142"), .texto("−3", 50, 182, 34, .amarillo), .texto("0", 102, 182, 34), .texto("12", 292, 182, 34, .amarillo)].fijos, ve: "Una recta con el menos 3, el 0 y el 12."),
                Frase("Del −3 al 0 hay 3; del 0 al 12 hay 12. *Juntos, 15*.", [Trazo.linea("M52 108Q76 76 100 108", .rosa, en: 0), .texto("3", 76, 78, 32, .rosa, en: 0.3), .linea("M104 108Q196 54 290 108", .rosa, en: 0.5), .texto("12", 197, 66, 32, .rosa, en: 0.8)].fijos, ve: "Un salto de 3 hasta el cero y otro de 12."),
                Frase("Con resta sale igual: *12 − (−3) = 15*.", [.texto("12 − (−3) = 15", 171, 296, 46, .amarillo)], ve: "12 menos menos 3 es igual a 15."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es *el rango* de estos datos?", juntar(Trazo.fila([4, 15, 9, 6], y: 84, paso: 68, tam: 50, .amarillo), Trazo.opciones(["2", "15", "11"], 54)), ve: "4, 15, 9 y 6. Las opciones son 2, 15 y 11."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesDatos, correcto: 2, marca: "sí", bien: "¡Eso! 15 − 4 = 11.", casi: "Casi. Resta: el mayor menos el menor.")),
            Paso(voz: .estela, frases: [
                Frase("¿También tengo que ordenarlos primero?", juntar(Trazo.fila([4, 15, 9, 6], y: 130, paso: 68, tam: 50), [.texto("¿los ordeno?", 171, 260, 48, .rosa, en: 0.7)]), ve: "4, 15, 9 y 6. ¿Los ordeno?"),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("No hace falta: solo usas *el mayor y el menor*.", Trazo.fila([4, 15, 9, 6], y: 110, paso: 68, tam: 50, marcados: [0: .amarillo, 1: .amarillo]).fijos, ve: "El 4 y el 15 están marcados."),
                Frase("Si son muchos, ordenar ayuda ~a no saltarte ninguno~.", [.texto("revisa bien las puntas", 171, 240, 32, .rosa)], ve: "Revisa bien las puntas."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Saca el rango de estos datos", tipo: .mira(Lamina(Trazo.fila([14, 9, 20, 11], x: 167, y: 90, paso: 70, tam: 44), ve: "14, 9, 20 y 11."), .escribir([Cuenta("Mayor:", 20), Cuenta("Menor:", 9), Cuenta("Rango:", 11)])),
                      guia: "Busca las dos puntas y resta.", casi: "Casi. Revisa los cuatro números, uno por uno.", bien: "20 − 9 = 11."),
            Ejercicio(instruccion: "Hoy hizo de 8° a 27°. ¿Cuál es el rango?", tipo: .escribir([Cuenta("Rango:", 19, "°")]),
                      guia: "El mayor menos el menor.", casi: "Casi. Haz la resta con calma: 27 − 8.", bien: "27 − 8 = 19° de diferencia."),
            Ejercicio(instruccion: "¿Quién es más parejo?", tipo: .elegir(["Luz: 7, 8, 8", "Leo: 4, 10, 9", "Iris: 10, 6, 7"], correcta: 0),
                      guia: "Saca el rango de cada quien.", casi: "Casi. Busca el rango más chico.", bien: "Rangos: 1, 6 y 4. Luz casi no cambia."),
            Ejercicio(instruccion: "De −4° subió a 10°. ¿Cuál es el rango?", tipo: .escribir([Cuenta("Rango:", 14, "°")]),
                      guia: "¿Cuánto hay del −4 al 0? ¿Y del 0 al 10?", casi: "Casi. Los dos pedazos se juntan.", bien: "4 + 10 = 14, igual que 10 − (−4)."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "En 5, 12, 3, 9 el rango es 9 − 5 = 4.", dibujo: nil, error: "Restó el último y el primero", otras: ["Debía sumarlos", "Debía dividir entre 4"],
                arregla: "¿Cuál es el rango?", .escribir([Cuenta("12 − 3 =", 9)]), guia: "El mayor menos el menor.")),
                      guia: "¿9 es el mayor? ¿5 es el menor?", casi: "Casi. Mira en qué lugar estaban el 9 y el 5.", bien: "¡Listo! El mayor es 12 y el menor, 3."),
        ],
        apunte: Apunte(
            trazos: [.linea("M40 56H294M60 44V68M274 44V68"), .texto("menor", 60, 32, 22, .rosa), .texto("mayor", 274, 32, 22, .amarillo), .texto("5", 60, 98, 32, .rosa), .texto("10", 274, 98, 32, .amarillo), .bola(Lugar(60, 56), .rosa, r: 8), .bola(Lugar(274, 56), .amarillo, r: 8), .texto("10 − 5 = 5", 167, 126, 32)],
            descripcion: "Una recta del menor, 5, al mayor, 10. 10 menos 5 es 5.",
            ideas: [.init(titulo: "Rango: el mayor menos el menor.", detalle: "5, 7, 10, 10: rango 5"), .init(titulo: "Rango chico: parejos. Grande: separados.", detalle: "No dice cuál es el promedio")],
            errorComun: "Restar el primero y el último sin buscar."),
        sigue: "Sigue: ¿media, mediana o moda? Cuál usar.")

    static let cualUso = Leccion(
        titulo: "¿Cuál uso?",
        saludo: "«Aquí ganan $20 mil en promedio». ¿Será cierto?",
        promesa: "Vas a escoger entre media, mediana y moda según lo que quieras saber.",
        idea: "Un dato muy lejano jala la media.",
        pasos: [
            Paso(frases: [
                Frase("En un taller, cinco personas ganan *esto, en miles*.", Trazo.fila([5, 6, 7, 8, 74], y: 84, paso: 62, tam: 48).fijos, ve: "5, 6, 7, 8 y 74."),
                Frase("La media es *20*. El jefe dice: «aquí se ganan 20 mil».", [Trazo.texto("5 + 6 + 7 + 8 + 74 = 100", 171, 170, 27), .texto("100 ÷ 5 = 20", 171, 230, 46, .amarillo, en: 0.5)].fijos, ve: "Todos juntos son 100. 100 entre 5 es 20."),
                Frase("La cuenta está bien, pero ~cuatro ganan menos de la mitad~.", [.linea("M30 108H242", .rosa, grosor: 5), .texto("¡nadie gana 20!", 171, 330, 44, .rosa, en: 0.4)], ve: "Nadie gana 20."),
            ]),
            Paso(frases: [
                Frase("El ~74~ está lejísimos y *jala la media* hacia él.", juntar(recta74(y: 120), [.flecha(66, 74, 102, 74, .amarillo, en: 1), .texto("media: 20", 190, 84, 32, .amarillo, en: 1.2)]).fijos, ve: "En una recta, cuatro puntos juntos y uno muy lejos, en 74. La media, 20, quedó entre ellos."),
                Frase("La mediana solo ve *quién está en medio*: 7 mil.", juntar(Trazo.fila([5, 6, 7, 8, 74], y: 230, paso: 54, tam: 40), [.rodea(171, 216, 24, .amarillo, en: 0.6)]), ve: "5, 6, 7, 8 y 74. En medio está el 7."),
                Frase("Se parece más a ~lo que gana la mayoría~.", [.texto("mediana: 7", 171, 330, 52, .rosa)], ve: "La mediana es 7."),
            ]),
            Paso(frases: [
                Frase("¿Y si el que ganaba 74 ganara *9*?", Trazo.fila([5, 6, 7, 8, 9], y: 84, paso: 62, tam: 48, marcados: [4: .amarillo]).fijos, ve: "5, 6, 7, 8 y 9."),
                Frase("La media baja *de 20 a 7*: 35 ÷ 5.", [Trazo.texto("media: de 20 a 7", 171, 180, 40, .amarillo)].fijos, ve: "La media pasa de 20 a 7."),
                Frase("La mediana ~ni se movió~: sigue en 7.", [.texto("mediana: 7 y 7", 171, 280, 40, .rosa)], ve: "La mediana era 7 y sigue en 7."),
            ]),
            Paso(frases: [
                Frase("Sin datos lejanos, *la media va bien*: los usa todos.", [Trazo.texto("7, 8, 8, 9", 171, 90, 44), .texto("media: 8", 171, 150, 46, .amarillo, en: 0.4)].fijos, ve: "7, 8, 8 y 9. La media es 8."),
                Frase("Con uno muy lejano, ~mejor la mediana~.", [.texto("5, 6, 7, 8, 74", 171, 260, 44), .texto("mediana: 7", 171, 320, 46, .rosa, en: 0.4)], ve: "5, 6, 7, 8 y 74. La mediana es 7."),
            ]),
            Paso(frases: [
                Frase("¿Y *la moda*? Para saber qué es lo más común.", [Trazo.texto("¿qué talla pido más?", 171, 90, 32), .texto("moda", 171, 150, 52, .amarillo, en: 0.4)].fijos, ve: "¿Qué talla pido más? La moda."),
                Frase("Con palabras, ~es la única que sirve~.", [.texto("sabor, color, deporte", 171, 250, 32), .texto("solo moda", 171, 312, 50, .rosa, en: 0.4)], ve: "Sabor, color, deporte: solo la moda."),
            ]),
            Paso(frases: [
                Frase("Minutos en llegar: uno tardó 95. ¿Qué *describe* al grupo?", juntar(Trazo.fila([5, 6, 7, 7, 95], y: 84, paso: 62, tam: 46, .amarillo), Trazo.opciones(["media: 24", "mediana: 7", "mayor: 95"], 34)), ve: "5, 6, 7, 7 y 95 minutos. Las opciones son: media, 24; mediana, 7, y mayor, 95."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesDatos, correcto: 1, marca: "sí", bien: "¡Eso! Casi todos tardan como 7 minutos.", casi: "Casi. Fíjate: ¿cuánto tarda la mayoría?")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si mejor borro el dato que está lejos?", juntar(Trazo.fila([5, 6, 7, 7, 95], y: 130, paso: 62, tam: 46), [.tachado(295, 114, 28, en: 0.7), .texto("¿lo borro?", 171, 260, 50, .rosa, en: 1)]), ve: "5, 6, 7, 7 y 95. El 95 está tachado."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No lo borres porque estorba. *Revisa si fue un error*.", [Trazo.texto("¿95 o 9.5?", 171, 110, 52, .amarillo)].fijos, ve: "¿95 o 9.5?"),
                Frase("Si es real, ~déjalo y usa la mediana~.", [.texto("se queda", 171, 220, 48, .rosa), .texto("mediana: 7", 171, 290, 48, .rosa, en: 0.4)], ve: "Se queda. La mediana es 7."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "3, 4, 4, 5 y 64. ¿Qué describe al grupo?", tipo: .elegir(["La mediana: 4", "La media: 16", "El mayor: 64"], correcta: 0),
                      guia: "Hay un dato muy lejano.", casi: "Casi. ¿A cuál no le afecta el 64?", bien: "Casi todos andan por el 4. El 64 jala la media."),
            Ejercicio(instruccion: "Para saber qué talla pedir más, ¿cuál usas?", tipo: .elegir(["La moda", "La media", "El rango"], correcta: 0),
                      guia: "Quieres la que más se vende.", casi: "Casi. ¿Cuál dice el dato más común?", bien: "La talla que más se vende es la moda."),
            Ejercicio(instruccion: "Saca la media y la mediana", tipo: .mira(Lamina(Trazo.fila([2, 3, 4, 5, 86], x: 167, y: 90, paso: 60, tam: 44), ve: "2, 3, 4, 5 y 86."), .escribir([Cuenta("Media:", 20), Cuenta("Mediana:", 4)])),
                      guia: "Juntos suman 100. Ya están en orden.", casi: "Casi. Media: suma y divide. Mediana: el de en medio.", bien: "20 contra 4. ¡Mira cuánto jaló el 86!"),
            Ejercicio(instruccion: "En 5, 7 y 9 cambias el 9 por 90. ¿Qué pasa?", tipo: .elegir(["La mediana no cambia", "La media no cambia", "No cambia ninguna"], correcta: 0),
                      guia: "¿Quién queda en medio? ¿Y cuánto suman?", casi: "Casi. El total crece mucho. ¿Y el de en medio?", bien: "El 7 sigue en medio, pero la media se va a 34."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Puntos: 4, 5, 6, 7 y 78. Casi todos hacen como 20.", dibujo: nil, error: "Un dato lejano jaló la media", otras: ["Sumó mal los puntos", "Debía decir el más grande"],
                arregla: "¿Cuál es la mediana?", .escribir([Cuenta("Mediana:", 6)]), guia: "Ya están en orden: busca el de en medio.")),
                      guia: "Suman 100, y 100 ÷ 5 sí es 20.", casi: "Casi. La cuenta está bien. ¿Quién la hizo tan grande?", bien: "¡Listo! Casi todos hacen como 6 puntos."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fila([5, 6, 7, 8, 74], x: 167, y: 46, paso: 58, tam: 38, marcados: [4: .rosa]), [.texto("media: 20", 84, 108, 29, .rosa), .texto("mediana: 7", 250, 108, 29, .amarillo)]),
            descripcion: "5, 6, 7, 8 y 74. La media es 20 y la mediana, 7.",
            ideas: [.init(titulo: "¿Un dato muy lejano? Usa la mediana.", detalle: "Si no hay, la media va bien"), .init(titulo: "¿Lo más común? La moda.", detalle: "Con palabras, es la única que sirve")],
            errorComun: "Creer que el promedio es lo que gana la mayoría."),
        sigue: "Sigue: el azar. ¿Qué es seguro y qué no?")

    // MARK: Dibujos

    /// Cinco personas de distinta estatura, con sus centímetros abajo.
    private static func personas(_ estaturas: [Int], y: Double, marcada: Int? = nil) -> [Trazo] {
        estaturas.enumerated().flatMap { i, cm -> [Trazo] in
            let x = 51 + Double(i) * 60, alto = 82 + Double(cm - 144) * 1.9, t = Double(i) * 0.15, tinta: Trazo.Tinta = i == marcada ? .amarillo : .gis, c = y - 30 - alto
            return [.rueda(Lugar(x, c + 12), 12, tinta, en: t, dura: 0.2), .linea("M\(x) \(c + 24)V\(c + 24 + (alto - 24) * 0.55)M\(x - 15) \(c + 24 + (alto - 24) * 0.22)H\(x + 15)M\(x - 12) \(y - 30)L\(x) \(c + 24 + (alto - 24) * 0.55)L\(x + 12) \(y - 30)", tinta, grosor: 5, en: t + 0.1, dura: 0.3),
                    .texto("\(cm)", x, y - 2, 25, tinta, en: t + 0.2)]
        }
    }

    private static func enRegla(_ v: Int) -> Double { 41 + Double(v - 5) * 52 }

    /// Una recta del 5 al 10.
    private static func regla(_ y: Double) -> [Trazo] {
        [.linea("M28 \(y)H314" + (5...10).map { "M\(enRegla($0)) \(y - 9)V\(y + 9)" }.joined())] + (5...10).map { .texto("\($0)", enRegla($0), y + 40, 28, en: 0.3) }
    }

    /// Un punto por dato; los repetidos van uno sobre otro.
    private static func puntos(_ datos: [Int], y: Double, _ tinta: Trazo.Tinta, en inicio: Double) -> [Trazo] {
        datos.enumerated().map { i, v in .bola(Lugar(enRegla(v), y - 20 - Double(datos[..<i].filter { $0 == v }.count) * 24), tinta, r: 10, en: inicio + Double(i) * 0.2) }
    }

    /// Cuatro puntos juntos y uno muy lejos.
    private static func recta74(y: Double) -> [Trazo] {
        func x(_ v: Double) -> Double { 30 + v * 3.7 }
        return [.linea("M24 \(y)H322")] + [5.0, 6, 7, 8].map { .bola(Lugar(x($0), y), r: 6, en: 0.3) } + [.texto("5 a 8", x(7), y + 36, 26, en: 0.4), .bola(Lugar(x(74), y), .rosa, r: 9, en: 0.6), .texto("74", x(74), y + 36, 28, .rosa, en: 0.6), .linea("M\(x(20)) \(y - 16)V\(y + 16)", .amarillo, grosor: 6, en: 0.9)]
    }
}
