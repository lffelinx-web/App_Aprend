import Foundation

// Círculo, perímetro y área: rodear una figura.
extension Leccion {
    static let elListon = Leccion(
        titulo: "El listón",
        saludo: "¡Hay fiesta! Toca rodear las mesas con listón.",
        promesa: "Vas a medir la orilla de cualquier figura de lados rectos.",
        idea: "El perímetro suma toda la orilla.",
        pasos: [
            Paso(frases: [
                Frase("Para rodear esta mesa, sumas *todos sus lados*.", juntar([Trazo.linea("M66 60h210v84h-210z", .rosa, grosor: 9)], [.texto("5 m", 171, 184, 34, en: 0.7), .texto("5 m", 171, 46, 34, en: 0.8), .texto("2 m", 34, 114, 30, en: 0.9), .texto("2 m", 308, 114, 30, en: 1)]).fijos, ve: "Una mesa rodeada con listón rosa. Mide 5 metros por 2 metros."),
                Frase("5 + 2 + 5 + 2: son ~14 metros de listón~.", [.texto("5 + 2 + 5 + 2 = 14 m", 171, 256, 36, .rosa)], ve: "5 más 2 más 5 más 2 es igual a 14 metros."),
                Frase("Es el *perímetro*. Sirve para cercas, marcos y dobladillos.", [.texto("perímetro", 171, 330, 56, .amarillo), .texto("cercas · marcos · dobladillos", 171, 380, 24, en: 0.5)], ve: "Perímetro. Sirve para cercas, marcos y dobladillos."),
            ]),
            Paso(frases: [
                Frase("En un rectángulo hay un camino corto: *largo y ancho*, 7.", [Trazo.linea("M66 60h210v84h-210z", .tenue, grosor: 6), .linea("M66 144H276V60", .amarillo, grosor: 9, en: 0.5), .texto("5 + 2 = 7", 171, 220, 48, .amarillo, en: 1)].fijos, ve: "Medio listón: un largo y un ancho. 5 más 2 es igual a 7."),
                Frase("Y la otra mitad ~mide lo mismo~: dos veces 7 son 14.", [.linea("M66 144V60H276", .rosa, grosor: 9), .texto("2 × 7 = 14 m", 171, 310, 54, .rosa, en: 0.6)], ve: "La otra mitad, en rosa. 2 por 7 es igual a 14 metros."),
            ]),
            Paso(frases: [
                Frase("Si todos los lados y ángulos son iguales, es *regular*.", juntar(Trazo.figura(hexagono, .rosa, grosor: 8), [.texto("4", 171, 238, 34, en: 1.6)]).fijos, ve: "Un hexágono regular. Cada lado mide 4."),
                Frase("Son 6 lados de 4: no sumes seis veces, ~multiplica~.", [Trazo.texto("6 × 4 = 24", 171, 308, 54, .rosa)].fijos, ve: "6 por 4 es igual a 24."),
                Frase("¿Y al revés? Si gastaste 24, cada lado mide *24 ÷ 6 = 4*.", [.texto("24 ÷ 6 = 4", 171, 382, 46, .amarillo)], ve: "24 entre 6 es igual a 4."),
            ]),
            Paso(frases: [
                Frase("A este cuarto le faltan dos medidas. *Se pueden saber*.", juntar(Trazo.figura(ele), medidas, [.texto("¿?", 212, 156, 34, .amarillo, en: 1.7), .texto("¿?", 172, 112, 34, .rosa, en: 1.8)]).fijos, ve: "Un cuarto en forma de L. Abajo mide 8, a la izquierda 6, arriba 3 y a la derecha 2. Faltan dos lados."),
                Frase("De ancho, abajo hay 8 y arriba 3: *faltan 5*.", [.texto("8 - 3 = 5", 171, 316, 44, .amarillo)], ve: "8 menos 3 es igual a 5."),
                Frase("De alto, un lado mide 6 y el otro 2: ~faltan 4~.", [.texto("6 - 2 = 4", 171, 376, 44, .rosa)], ve: "6 menos 2 es igual a 4."),
            ]),
            Paso(frases: [
                Frase("Ahora sí, *recorre la orilla* desde una esquina.", juntar(Trazo.figura(ele, .rosa, grosor: 8), medidas, [.texto("5", 212, 156, 34, .amarillo, en: 1.6), .texto("4", 168, 112, 34, .amarillo, en: 1.7), .bola(ele[0], .amarillo, r: 11, en: 1.9)]).fijos, ve: "La L completa, con todas sus medidas."),
                Frase("Son 6 lados, y ~sumas los 6~: 28 metros.", [.texto("8 + 2 + 5 + 4 + 3 + 6", 171, 316, 36), .texto("= 28 m", 171, 376, 52, .rosa, en: 0.6)], ve: "8 más 2 más 5 más 4 más 3 más 6 es igual a 28 metros."),
            ]),
            Paso(frases: [
                Frase("Un triángulo con sus 3 lados de *7 cm*. ¿Su perímetro? Tócalo.", juntar(Trazo.figura([Lugar(136, 90), Lugar(206, 90), Lugar(171, 30)], .rosa, grosor: 6), [.texto("7", 171, 118, 26, .amarillo, en: 0.8)], Trazo.opciones(["14 cm", "49 cm", "21 cm"])), ve: "Un triángulo con lados de 7 centímetros. Las opciones son 14, 49 y 21 centímetros."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesCirculo, correcto: 2, marca: "sí", bien: "¡Eso! 3 lados de 7 son 21.", casi: "Casi. ¿Cuántos lados tiene? Cada uno mide 7.")),
            Paso(voz: .estela, frases: [
                Frase("Si a un cuarto le quito una esquina, gasto menos listón, ¿no?", juntar(Trazo.figura(completo), Trazo.figura([ele[2], ele[3], ele[4], completo[2]], .rosa, grosor: 5, en: 1), [.texto("¿menos?", 171, 330, 48, .rosa, en: 1.8)]), ve: "Un cuarto rectangular. Una esquina está marcada en rosa para quitarla."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("El rectángulo completo lleva *8 + 6 + 8 + 6 = 28*.", juntar(Trazo.figura(completo, .amarillo, grosor: 7), [.texto("8", 171, 252, 32, en: 0.9), .texto("6", 40, 142, 32, en: 1), .texto("8 + 6 + 8 + 6 = 28", 171, 316, 40, .amarillo, en: 1.2)]), ve: "Un rectángulo de 8 por 6. Su perímetro es 28."),
                Frase("Sin la esquina, ~¡también 28!~ Solo doblaste el listón.", juntar(Trazo.figura(ele, .rosa, grosor: 8), [.texto("también 28", 171, 376, 46, .rosa, en: 1.6)]), ve: "La L lleva los mismos 28 metros."),
            ], cara: .sorpresa, boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuánta cerca rodea este corral?", tipo: .mira(Lamina(juntar(Trazo.figura(Trazo.caja(76, 24, 180, 80), .rosa, grosor: 6), [.texto("9 m", 166, 132, 26, .amarillo), .texto("4 m", 44, 72, 26, .amarillo)]), ve: "Un corral de 9 metros por 4 metros."), .escribir([Cuenta("Perímetro:", 26, " m")])),
                      guia: "Son dos lados de 9 y dos de 4.", casi: "Casi. Tienen que entrar los cuatro lados.", bien: "9 + 4 + 9 + 4 = 26 m de cerca."),
            Ejercicio(instruccion: "Todos sus lados son iguales. ¿Su perímetro?", tipo: .escribir([Cuenta("5 lados de 6 cm:", 30, " cm"), Cuenta("4 lados de 9 cm:", 36, " cm"), Cuenta("8 lados de 10 cm:", 80, " cm")]),
                      guia: "Es la misma medida muchas veces.", casi: "Casi. Multiplica los lados por lo que mide uno.", bien: "Con lados iguales, basta multiplicar."),
            Ejercicio(instruccion: "Halla lo que falta y rodea la figura", tipo: .mira(eleConLetras, .escribir([Cuenta("Lado a:", 4), Cuenta("Lado b:", 3), Cuenta("Perímetro:", 24)])),
                      guia: "De ancho hay 7 en total; de alto, 5.", casi: "Casi. Resta: el total menos el pedazo que ya sabes.", bien: "7 + 2 + 4 + 3 + 3 + 5 = 24."),
            Ejercicio(instruccion: "Rodeaste un cuadrado con 20 m de listón", tipo: .escribir([Cuenta("Cada lado mide", 5, " m")]),
                      guia: "Un cuadrado tiene 4 lados iguales.", casi: "Casi. Reparte los 20 metros entre los lados.", bien: "20 ÷ 4 = 5 metros por lado."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Mi marco mide 7 cm por 3 cm. Su perímetro es 10 cm.", dibujo: nil, error: "Solo sumó dos lados", otras: ["Multiplicó los lados", "Sumó un lado de más"],
                arregla: "¿Cuánto mide toda la orilla?", .escribir([Cuenta("7 + 3 + 7 + 3 =", 20, " cm")]), guia: "Da la vuelta completa.")),
                      guia: "Un marco tiene 4 lados. ¿De dónde salió el 10?", casi: "Casi. 7 + 3 son 10. ¿Y los otros?", bien: "¡Listo! Los cuatro lados: 20 cm."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(Trazo.caja(40, 28, 120, 66), .rosa, grosor: 6), [.texto("5", 100, 122, 28), .texto("2", 20, 70, 28), .texto("2 × (5 + 2)", 254, 58, 28, .amarillo), .texto("= 14", 254, 100, 32, .rosa)]),
            descripcion: "Un rectángulo de 5 por 2. Su perímetro es 2 por, abre paréntesis, 5 más 2: 14.",
            ideas: [.init(titulo: "Perímetro: suma todos los lados.", detalle: "5 + 2 + 5 + 2 = 14"), .init(titulo: "Lados iguales: multiplica.", detalle: "6 lados de 4: 6 × 4 = 24")],
            errorComun: "Olvidar los lados que no tienen su medida escrita."),
        sigue: "Sigue: ¿y si la orilla es redonda? Ahí entra π.")

    static let queEsPi = Leccion(
        titulo: "¿Qué es π?",
        saludo: "Hoy conoces a un número famosísimo. ¡Hasta tiene su propia letra!",
        promesa: "Vas a descubrir qué número une la orilla con el diámetro.",
        idea: "π dice cuántos diámetros caben en la orilla.",
        pasos: [
            Paso(frases: [
                Frase("La orilla de un círculo *no tiene lados*. ¿Cómo la mides?", [Trazo.rueda(Lugar(171, 120), 80, .rosa, grosor: 8), .texto("¿regla?", 171, 134, 36, en: 0.8), .tacha(100, 242, y: 124, .gis, en: 1.2)].fijos, ve: "Un círculo. Con regla no se puede medir su orilla."),
                Frase("Con un hilo: ~la rodeas~ y luego lo estiras.", [.linea("M30 290H312", .rosa, grosor: 8), .texto("el hilo, estirado", 171, 346, 32, .rosa, en: 0.5)], ve: "El hilo estirado: una raya larga."),
            ]),
            Paso(frases: [
                Frase("Compara el hilo con el *diámetro*. ¿Cuántas veces cabe?", juntar(moneda(r: 42, y: 80), [.linea("M39 190h264", .rosa, grosor: 8, en: 1)]).fijos, ve: "Un círculo con su diámetro en amarillo. Abajo, su orilla estirada."),
                Frase("Una, dos… *¡tres veces!*", veces(x: 39, y: 214, 84, cada: 0.5, numeros: true).fijos, ve: "El diámetro cabe 3 veces en la orilla estirada."),
                Frase("…y ~sobra un pedacito~.", [.pinta(Trazo.caja(293, 207, 11, 14), .rosa), .texto("3 y un pedacito", 171, 340, 44, .rosa, en: 0.4)], ve: "Sobra un pedacito."),
            ]),
            Paso(frases: [
                Frase("¿Fue suerte? Prueba con *uno más chico*.", juntar(moneda(r: 25, y: 80), [.linea("M92 160h157", .rosa, grosor: 8, en: 0.9)]).fijos, ve: "Un círculo más chico y su orilla estirada."),
                Frase("¡También! ~3 y un pedacito~.", juntar(veces(x: 92, y: 184, 50, cada: 0.3), [.pinta(Trazo.caja(244, 177, 6, 14), .rosa, en: 1), .texto("3 y un pedacito", 171, 260, 44, .rosa, en: 1.2)]).fijos, ve: "En el círculo chico también cabe 3 veces y sobra un pedacito."),
                Frase("Pasa con *todos*: monedas, llantas y planetas.", [.texto("monedas · llantas · planetas", 171, 340, 25, .amarillo)], ve: "Pasa con todos los círculos."),
            ], cara: .sorpresa),
            Paso(frases: [
                Frase("Ese número se llama *pi*, y se escribe así.", [Trazo.texto("π", 171, 170, 170, .amarillo)].fijos, ve: "La letra griega pi."),
                Frase("El pedacito es 0.14, más o menos: ~π vale 3.14~.", [Trazo.texto("π = 3.14", 171, 270, 64, .rosa)].fijos, ve: "Pi vale más o menos 3.14."),
                Frase("Sus decimales *nunca terminan*; por eso usamos solo dos.", [.texto("3.14159265358…", 171, 356, 38)], ve: "3.14159265358 y sigue."),
            ]),
            Paso(frases: [
                Frase("¿Para qué sirve? Medir el diámetro es *fácil*…", [Trazo.rueda(Lugar(171, 120), 76, .tenue), .seg(Lugar(95, 120), Lugar(247, 120), .amarillo, grosor: 8, en: 0.6), .texto("¡fácil!", 171, 234, 36, .amarillo, en: 0.9)].fijos, ve: "Un círculo con su diámetro."),
                Frase("…y con π sabrás la orilla ~sin usar hilo~. Es la próxima clase.", [.rueda(Lugar(171, 120), 76, .rosa, grosor: 8), .texto("sin hilo", 171, 320, 50, .rosa, en: 0.7)], ve: "La orilla del círculo, en rosa."),
            ]),
            Paso(frases: [
                Frase("El diámetro mide *10 cm*. ¿Más o menos cuánto mide la orilla?", juntar([.rueda(Lugar(171, 66), 46, .rosa), .seg(Lugar(125, 66), Lugar(217, 66), .amarillo, grosor: 6, en: 0.5), .texto("10 cm", 171, 56, 23, .amarillo, en: 0.7)], Trazo.opciones(["20 cm", "31 cm", "100 cm"])), ve: "Un círculo de 10 centímetros de diámetro. Las opciones son 20, 31 y 100 centímetros."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesCirculo, correcto: 1, marca: "sí", bien: "¡Eso! 3 veces 10 son 30, y un pedacito.", casi: "Casi. El diámetro cabe 3 veces y un pedacito.")),
            Paso(voz: .estela, frases: [
                Frase("Un círculo más grande tiene un π más grande, ¿no?", [.rueda(Lugar(80, 220), 38), .texto("π", 80, 236, 46, en: 0.6), .rueda(Lugar(230, 190), 90, .rosa, en: 0.8), .texto("π", 230, 226, 110, .rosa, en: 1.4)], ve: "Un círculo chico con un pi chico y uno grande con un pi grande."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No. Si crece la orilla, *también crece el diámetro*.", [Trazo.texto("orilla", 90, 80, 34, .rosa), .texto("diámetro", 246, 80, 34, .amarillo), .texto("31.4", 90, 140, 44, .rosa, en: 0.4), .texto("10", 246, 140, 44, .amarillo, en: 0.6), .texto("314", 90, 200, 44, .rosa, en: 0.9), .texto("100", 246, 200, 44, .amarillo, en: 1.1)].fijos, ve: "Orilla de 31.4 con diámetro de 10. Orilla de 314 con diámetro de 100."),
                Frase("Divide orilla entre diámetro: ~siempre sale 3.14~.", [.texto("31.4 ÷ 10 = 3.14", 171, 290, 42), .texto("314 ÷ 100 = 3.14", 171, 356, 42, en: 0.5)], ve: "31.4 entre 10 es 3.14. 314 entre 100 también es 3.14."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Rueda la llanta una vuelta completa", tipo: .rodar,
                      guia: "Jálala a la derecha. Cuenta los diámetros amarillos.", casi: "Casi. Falta para la vuelta completa.", bien: "3 diámetros y un pedacito. ¡Eso es π!"),
            Ejercicio(instruccion: "¿Cuántos diámetros caben en la orilla?", tipo: .elegir(["2 exactos", "3 y un pedacito", "4 y un pedacito"], correcta: 1),
                      guia: "Estira la orilla y acomoda diámetros junto a ella.", casi: "Casi. Es lo que vale π.", bien: "3.14 veces, en cualquier círculo."),
            Ejercicio(instruccion: "Divide la orilla entre el diámetro", tipo: .escribir([Cuenta("31.4 ÷ 10 =", decimal: 3.14), Cuenta("314 ÷ 100 =", decimal: 3.14)]),
                      guia: "Entre 10, el punto se recorre un lugar. Entre 100, dos.", casi: "Casi. Fíjate dónde queda el punto.", bien: "Dos círculos distintos y el mismo número: π."),
            Ejercicio(instruccion: "Una glorieta mide 100 m de lado a lado", tipo: .elegir(["Su orilla mide unos 200 m", "Su orilla mide unos 1000 m", "Su orilla mide unos 314 m"], correcta: 2),
                      guia: "¿Cuántas veces caben esos 100 m en la orilla?", casi: "Casi. Caben 3 veces y un pedacito.", bien: "3.14 veces 100 son 314 metros."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Mi llanta es enorme, así que su π vale 10.", dibujo: nil, error: "π vale lo mismo en todas", otras: ["Su π debe valer 3 exacto", "π es lo que mide el diámetro"],
                arregla: "Su orilla mide 6.28 m; su diámetro, 2 m", .escribir([Cuenta("6.28 ÷ 2 =", decimal: 3.14)]), guia: "Orilla entre diámetro: sale π.")),
                      guia: "¿Cambia π cuando el círculo crece?", casi: "Casi. Crecen los dos: la orilla y el diámetro.", bien: "¡Listo! Grande o chica, π vale 3.14."),
        ],
        apunte: Apunte(
            trazos: juntar(moneda(r: 32, y: 44), [.linea("M66 96h201", .rosa, grosor: 7), .pinta(Trazo.caja(260, 109, 8, 14), .rosa)], veces(x: 66, y: 116, 64, cada: 0.2), [.texto("π = 3.14", 268, 56, 32, .amarillo)]),
            descripcion: "Un círculo, su orilla estirada y el diámetro, que cabe 3 veces y un pedacito. Pi es 3.14.",
            ideas: [.init(titulo: "π = orilla ÷ diámetro.", detalle: "31.4 ÷ 10 = 3.14"), .init(titulo: "Vale lo mismo en todos los círculos.", detalle: "3.14: tres veces y un pedacito")],
            errorComun: "Creer que π es 3.14 exacto: sus decimales siguen."),
        sigue: "Sigue: usa π para medir una vuelta completa.")

    static let laVueltaCompleta = Leccion(
        titulo: "La vuelta completa",
        saludo: "Tu bici sabe cuánto avanza en cada vuelta. Hoy tú también.",
        promesa: "Vas a medir la orilla de un círculo con solo saber su diámetro.",
        idea: "La orilla del círculo es π × diámetro.",
        pasos: [
            Paso(frases: [
                Frase("El diámetro cabe en la orilla ~π veces~. ¿Te acuerdas?", juntar(moneda(r: 42, y: 80), [.linea("M39 180h264", .rosa, grosor: 8, en: 0.9), .pinta(Trazo.caja(293, 197, 11, 14), .rosa, en: 1.9)], veces(x: 39, y: 204, 84, cada: 0.2)).fijos, ve: "Un círculo, su orilla estirada y el diámetro 3 veces y un pedacito."),
                Frase("Entonces la orilla mide *π por diámetro*.", [.texto("orilla =", 171, 290, 42, .rosa), .texto("π × diámetro", 171, 356, 52, .amarillo, en: 0.4)], ve: "Orilla igual a pi por diámetro."),
            ]),
            Paso(frases: [
                Frase("Una llanta mide *50 cm* de diámetro. ¿Cuánto avanza por vuelta?", [Trazo.rueda(Lugar(171, 100), 68, .rosa, grosor: 7), .seg(Lugar(103, 100), Lugar(239, 100), .amarillo, grosor: 6, en: 0.6), .texto("50 cm", 171, 88, 30, .amarillo, en: 0.8), .texto("3.14 × 50", 171, 236, 48, en: 1.1)].fijos, ve: "Una llanta de 50 centímetros. 3.14 por 50."),
                Frase("100 veces 3.14 son *314*, y 50 es la mitad de 100.", [.texto("3.14 × 100 = 314", 171, 300, 36)], ve: "3.14 por 100 es igual a 314."),
                Frase("La mitad de 314: ~157 cm~ en cada vuelta.", [.texto("= 157 cm", 171, 372, 56, .rosa)], ve: "157 centímetros."),
            ]),
            Paso(frases: [
                Frase("Si te dan el *radio*, primero saca el diámetro: 2 × 5 = 10.", [Trazo.rueda(Lugar(171, 100), 68, .rosa, grosor: 7), .bola(Lugar(171, 100), r: 7, en: 0.5), .seg(Lugar(171, 100), Lugar(239, 100), .amarillo, grosor: 6, en: 0.6), .texto("5 m", 206, 88, 28, .amarillo, en: 0.8), .texto("2 × 5 = 10 m", 171, 226, 42, .amarillo, en: 1.1)].fijos, ve: "Un círculo con radio de 5 metros. Su diámetro es 2 por 5: 10 metros."),
                Frase("3.14 × 10: el punto ~se recorre un lugar~. Son 31.4 m.", [Trazo.texto("3.14 × 10 = 31.4 m", 171, 296, 38, .rosa)].fijos, ve: "3.14 por 10 es igual a 31.4 metros."),
                Frase("Por eso también la verás escrita *2 × π × radio*.", [.texto("2 × π × radio", 171, 370, 46, .amarillo)], ve: "2 por pi por radio."),
            ]),
            Paso(frases: [
                Frase("¿Para qué? Si la llanta da *10 vueltas*, avanza 10 orillas.", juntar(cuatro, [.linea("M16 146H326", .rosa, grosor: 7, en: 1.6)]).fijos, ve: "Una llanta que rueda y avanza."),
                Frase("157 × 10 = *1570 cm*. Son 15.7 metros.", [Trazo.texto("157 × 10 = 1570", 171, 236, 42, .amarillo), .texto("15.7 metros", 171, 300, 46, .rosa, en: 0.5)].fijos, ve: "157 por 10 es igual a 1570 centímetros: 15.7 metros."),
                Frase("Así cuenta tu recorrido *una bici con velocímetro*.", [.palomita(171, 366)], ve: "Una palomita."),
            ]),
            Paso(frases: [
                Frase("¿Y al revés? Este árbol mide *94.2 cm* de orilla.", [Trazo.rueda(Lugar(171, 110), 76, .rosa, grosor: 9), .rueda(Lugar(171, 110), 50, .tenue, grosor: 3, en: 0.5), .rueda(Lugar(171, 110), 24, .tenue, grosor: 3, en: 0.7), .texto("94.2 cm", 171, 230, 40, .rosa, en: 0.9)].fijos, ve: "Un tronco visto desde arriba. Su orilla mide 94.2 centímetros."),
                Frase("Para saber su ancho sin cortarlo, *divide entre π*.", [.texto("94.2 ÷ 3.14", 171, 300, 46)], ve: "94.2 entre 3.14."),
                Frase("Mide ~30 cm~ de lado a lado. ¡Y sigue vivo!", [.texto("= 30 cm", 171, 370, 56, .amarillo)], ve: "30 centímetros."),
            ]),
            Paso(frases: [
                Frase("Un aro mide *20 cm* de diámetro. ¿Cuánto mide su orilla? Tócalo.", juntar([.rueda(Lugar(171, 66), 46, .rosa, grosor: 7), .seg(Lugar(125, 66), Lugar(217, 66), .amarillo, en: 0.5), .texto("20 cm", 171, 56, 23, .amarillo, en: 0.7)], Trazo.opciones(["62.8 cm", "31.4 cm", "23.14 cm"])), ve: "Un aro de 20 centímetros de diámetro. Las opciones son 62.8, 31.4 y 23.14 centímetros."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesCirculo, correcto: 0, marca: "sí", bien: "¡Eso! 3.14 × 20 es el doble de 31.4.", casi: "Casi. Multiplica 3.14 por el diámetro: 20.")),
            Paso(voz: .estela, frases: [
                Frase("Y la orilla de media pizza, ¿es la mitad y ya?", [.arco(Lugar(171, 210), 104, 0, 180, .rosa, grosor: 9), .seg(Lugar(67, 210), Lugar(275, 210), en: 0.5), .texto("30 cm", 171, 246, 34, .amarillo, en: 0.7), .texto("¿la mitad?", 171, 330, 44, .rosa, en: 1)], ve: "Media pizza. De lado a lado mide 30 centímetros."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("La parte redonda sí: *94.2 ÷ 2 = 47.1*.", [Trazo.arco(Lugar(171, 156), 104, 0, 180, .rosa, grosor: 9), .texto("94.2 ÷ 2 = 47.1", 171, 256, 40, .rosa, en: 0.7)].fijos, ve: "La parte redonda mide 94.2 entre 2: 47.1 centímetros."),
                Frase("Pero falta *el corte*, que es un diámetro: 30.", [Trazo.seg(Lugar(67, 156), Lugar(275, 156), .amarillo, grosor: 9), .texto("30", 171, 142, 34, .amarillo, en: 0.4)].fijos, ve: "El corte derecho mide 30 centímetros."),
                Frase("Toda la orilla: 47.1 + 30 = *77.1 cm*.", [.texto("47.1 + 30 = 77.1 cm", 171, 346, 38)], ve: "47.1 más 30 es igual a 77.1 centímetros."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuánto mide la orilla? Usa π = 3.14", tipo: .escribir([Cuenta("Diámetro 10:", decimal: 31.4), Cuenta("Diámetro 100:", decimal: 314), Cuenta("Diámetro 2:", decimal: 6.28)]),
                      guia: "Multiplica 3.14 por el diámetro.", casi: "Casi. Por 10 el punto se recorre un lugar; por 100, dos.", bien: "π × diámetro, y listo."),
            Ejercicio(instruccion: "¿Cuánto mide la orilla? Usa π = 3.14", tipo: .mira(Lamina([.rueda(cP, 60, .rosa), .bola(cP, r: 6), .seg(cP, Lugar(227, 75), .amarillo, grosor: 6), .texto("10 m", 195, 65, 20, .amarillo)], ve: "Un círculo con radio de 10 metros."), .escribir([Cuenta("Diámetro:", 20, " m"), Cuenta("Orilla:", decimal: 62.8, " m")])),
                      guia: "Lo marcado es el radio. Primero saca el diámetro.", casi: "Casi. Es 3.14 por el diámetro, no por el radio.", bien: "3.14 × 20 = 62.8 metros."),
            Ejercicio(instruccion: "Radio de 3 m. ¿Qué cuenta da la orilla?", tipo: .elegir(["3.14 × 3", "3.14 × 6", "3.14 + 6"], correcta: 1),
                      guia: "La orilla es π × diámetro.", casi: "Casi. Con radio 3, ¿cuánto mide el diámetro?", bien: "Diámetro 6: 3.14 × 6."),
            Ejercicio(instruccion: "Una pista redonda mide 314 m de orilla", tipo: .escribir([Cuenta("Diámetro: 314 ÷ 3.14 =", 100, " m"), Cuenta("Radio:", 50, " m")]),
                      guia: "¿Por cuánto se multiplica 3.14 para llegar a 314?", casi: "Casi. El diámetro es orilla ÷ π; el radio, su mitad.", bien: "100 m de ancho y 50 m de radio."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Radio de 50 m: la orilla mide 3.14 × 50 = 157 m.", dibujo: nil, error: "Usó el radio, no el diámetro", otras: ["Multiplicó mal", "Debía dividir entre π"],
                arregla: "¿Cuánto mide la orilla?", .escribir([Cuenta("Diámetro:", 100, " m"), Cuenta("3.14 × 100 =", 314, " m")]), guia: "Primero el diámetro: dos radios.")),
                      guia: "La cuenta está bien hecha. ¿El 50 es lo que iba?", casi: "Casi. 3.14 × 50 sí es 157. Mira qué es el 50.", bien: "¡Listo! 314 m: el doble de lo que dijo Estela."),
        ],
        apunte: Apunte(
            trazos: [.rueda(Lugar(76, 69), 52, .rosa, grosor: 6), .seg(Lugar(24, 69), Lugar(128, 69), .amarillo, grosor: 6), .texto("10", 76, 58, 26, .amarillo), .texto("π × diámetro", 236, 44, 28, .amarillo), .texto("3.14 × 10", 236, 82, 27), .texto("= 31.4", 236, 120, 30, .rosa)],
            descripcion: "Un círculo con diámetro de 10. Su orilla mide pi por diámetro: 31.4.",
            ideas: [.init(titulo: "Orilla = π × diámetro.", detalle: "También: 2 × π × radio"), .init(titulo: "Diámetro = orilla ÷ π.", detalle: "94.2 ÷ 3.14 = 30")],
            errorComun: "Multiplicar π por el radio y olvidar el\u{A0}2."),
        sigue: "Sigue: ya sabes rodear. Ahora toca cubrir.")

    // MARK: Dibujos

    private static let cP = Lugar(167, 75)
    private static let hexagono = Trazo.regular(6, Lugar(171, 118), 96)
    /// Un cuarto en forma de L de 8 por 6 al que le falta una esquina de 5 por 4.
    private static let ele = [Lugar(67, 220), Lugar(275, 220), Lugar(275, 168), Lugar(145, 168), Lugar(145, 64), Lugar(67, 64)]
    private static let completo = Trazo.caja(67, 64, 208, 156)
    private static let medidas: [Trazo] = [.texto("8", 171, 252, 32, en: 1.5), .texto("6", 42, 152, 32, en: 1.5), .texto("3", 106, 54, 32, en: 1.5), .texto("2", 298, 206, 32, en: 1.5)]

    private static let conLetras = [Lugar(97, 118), Lugar(237, 118), Lugar(237, 78), Lugar(157, 78), Lugar(157, 18), Lugar(97, 18)]
    private static let letras: [Trazo] = [.texto("7", 167, 144, 25, .amarillo), .texto("5", 76, 76, 25, .amarillo), .texto("3", 127, 42, 25, .amarillo), .texto("2", 256, 106, 25, .amarillo), .texto("a", 200, 68, 25), .texto("b", 176, 50, 25)]
    private static let eleConLetras = Lamina(Trazo.figura(conLetras, .rosa, grosor: 5) + letras, ve: "Una figura en forma de L. Abajo mide 7, a la izquierda 5, arriba 3 y a la derecha 2. El lado a va acostado y el lado b, parado.")

    /// Tres diámetros, uno tras otro, debajo de la orilla estirada.
    private static func veces(x: Double, y: Double, _ paso: Double, cada: Double, numeros: Bool = false) -> [Trazo] {
        (0..<3).flatMap { (i: Int) -> [Trazo] in
            let x0 = x + Double(i) * paso, cuando = Double(i) * cada
            let raya = Trazo.pinta(Trazo.caja(x0 + 2, y - 7, paso - 4, 14), .amarillo, en: cuando)
            return numeros ? [raya, .texto("\(i + 1)", x0 + paso / 2, y + 42, 34, .amarillo, en: cuando + 0.2)] : [raya]
        }
    }

    private static let cuatro: [Trazo] = [50.0, 130, 210, 290].enumerated().map { i, x in .rueda(Lugar(x, 110), 34, en: Double(i) * 0.4, dura: 0.4) }

    /// Un círculo con su diámetro pintado.
    private static func moneda(r: Double, y: Double) -> [Trazo] {
        [.rueda(Lugar(171, y), r, .rosa, grosor: 7), .seg(Lugar(171 - r, y), Lugar(171 + r, y), .amarillo, grosor: 7, en: 0.6)]
    }
}
