import Foundation

// Datos y azar: contar, tablas y gráficas.
extension Leccion {
    static let cuentaYAnota = Leccion(
        titulo: "Cuenta y anota",
        saludo: "¿Qué sale más en una bolsa de canicas? ¡Vamos a contarlo!",
        promesa: "Vas a juntar datos y a ponerlos en una tabla sin perderte al contar.",
        idea: "La frecuencia dice cuántas veces salió.",
        pasos: [
            Paso(frases: [
                Frase("Sacas *una canica* sin ver, miras su color y la regresas.", juntar(Trazo.bolsa("RABRRARA", x: 171, y: 232, ancho: 180, alto: 168), [.flecha(171, 56, 171, 18, .amarillo, en: 1.2), .punto(222, 34, .amarillo, r: 15, en: 1.4)]), ve: "Una bolsa con canicas rosas, amarillas y blancas. Sale una amarilla."),
                Frase("Lo haces 12 veces. Así fueron saliendo…", Trazo.canicas("RARBRARRABRA", x: 71, y: 290, columnas: 6, en: 0.1, cada: 0.15).fijos, ve: "Doce canicas en orden: rosa, amarilla, rosa, blanca, rosa, amarilla, rosa, rosa, amarilla, blanca, rosa y amarilla."),
                Frase("¿Cuántas salieron *amarillas*? Así revueltas, es fácil perderse.", [.texto("¿cuántas?", 171, 388, 40, .amarillo)], ve: "¿Cuántas?"),
            ]),
            Paso(frases: [
                Frase("Haz una tabla, con *un renglón para cada color*.", juntar(Trazo.canicas("RARBRARRABRA", x: 39, y: 34, r: 9, paso: 24), Trazo.tabla([["color", "rayitas"], ["rosa", ""], ["amarilla", ""], ["blanca", ""]], xs: [84, 236], y: 118, paso: 66), [.linea("M164 84V340", .tenue, grosor: 3, en: 0.6)]).fijos, ve: "Arriba están las 12 canicas. Abajo, una tabla con un renglón para rosa, otro para amarilla y otro para blanca."),
                Frase("Por cada canica, ~una rayita~ en su renglón.", juntar([.tachado(39, 34, 10), .tachado(63, 34, 10, en: 0.5), .tachado(87, 34, 10, en: 1)], Trazo.rayitas(1, x: 190, y: 174, .rosa, en: 0.2), Trazo.rayitas(1, x: 190, y: 240, .rosa, en: 0.7), Trazo.rayitas(1, x: 200, y: 174, .rosa, en: 1.2)).fijos, ve: "Las primeras tres canicas ya están tachadas: dos rayitas para rosa y una para amarilla."),
                Frase("*Tacha* la que ya anotaste: así ninguna se cuenta dos veces.", [.texto("tacha y anota", 171, 388, 38, .amarillo)], ve: "Tacha y anota."),
            ]),
            Paso(frases: [
                Frase("Al llegar a cinco, la rayita va *atravesada*.", juntar(Trazo.rayitas(4, x: 128, y: 110, alto: 84, paso: 28, cada: 0.2), [.linea("M108 142L234 78", .amarillo, grosor: 7, en: 1, dura: 0.4), .texto("5", 171, 212, 56, .amarillo, en: 1.4)]).fijos, ve: "Cuatro rayitas paradas y una atravesada: son 5."),
                Frase("Así las cuentas ~de cinco en cinco~: 5 y 1 más son 6.", juntar(Trazo.rayitas(6, x: 84, y: 296, alto: 60, paso: 20, .rosa), [.texto("= 6", 270, 312, 48, .rosa, en: 0.9)]), ve: "Un grupo de 5 y una rayita más: 6."),
            ]),
            Paso(frases: [
                Frase("Ya están las 12. Ahora *cuenta cada renglón*.", juntar(Trazo.tabla([["color", "rayitas", "veces"], ["rosa", "", ""], ["amarilla", "", ""], ["blanca", "", ""]], xs: [78, 198, 284], y: 64, paso: 66, tam: 29), Trazo.rayitas(6, x: 158, y: 120, en: 0.5, cada: 0.05), Trazo.rayitas(4, x: 158, y: 186, en: 0.8, cada: 0.05), Trazo.rayitas(2, x: 158, y: 252, en: 1, cada: 0.05)).fijos, ve: "La tabla con todas las rayitas: 6 en rosa, 4 en amarilla y 2 en blanca."),
                Frase("Rosa salió ~6~ veces; amarilla, ~4~, y blanca, ~2~.", [Trazo.texto("6", 284, 130, 40, .rosa), .texto("4", 284, 196, 40, .rosa, en: 0.3), .texto("2", 284, 262, 40, .rosa, en: 0.6)].fijos, ve: "En la última columna: 6, 4 y 2."),
                Frase("Ese número es *la frecuencia*: cuántas veces salió algo.", [.texto("frecuencia", 171, 356, 54, .amarillo)], ve: "Frecuencia."),
            ]),
            Paso(frases: [
                Frase("¿No se te pasó ninguna? Revísalo: *suma las frecuencias*.", [Trazo.texto("6 + 4 + 2", 171, 130, 58), .texto("= 12", 171, 216, 62, .amarillo, en: 0.7)].fijos, ve: "6 más 4 más 2 es igual a 12."),
                Frase("Salen 12, ~las mismas que sacaste~. La tabla está completa.", juntar(Trazo.canicas("RARBRARRABRA", x: 39, y: 284, r: 9, paso: 24), [.texto("12 canicas", 171, 350, 42, .rosa, en: 0.8)]), ve: "Las 12 canicas."),
            ]),
            Paso(frases: [
                Frase("No solo se cuentan colores. ¿Cuántos *hermanos* tienen 10 amigos?", juntar(Trazo.fila([1, 2, 0, 1, 3, 1, 2, 1, 0, 2], y: 52, paso: 31, tam: 30), Trazo.tabla([["hermanos", "amigos"], ["0", ""], ["1", ""], ["2", ""], ["3", ""]], xs: [96, 246], y: 112, paso: 52, tam: 34)).fijos, ve: "Diez respuestas: 1, 2, 0, 1, 3, 1, 2, 1, 0 y 2. Abajo, una tabla con cada respuesta: 0, 1, 2 y 3 hermanos."),
                Frase("A la izquierda va *la respuesta*; a la derecha, ~cuántos la dieron~.", [Trazo.texto("2", 246, 164, 34, .rosa), .texto("4", 246, 216, 34, .rosa, en: 0.2), .texto("3", 246, 268, 34, .rosa, en: 0.4), .texto("1", 246, 320, 34, .rosa, en: 0.6)].fijos, ve: "Con 0 hermanos hay 2 amigos; con 1, 4; con 2, 3, y con 3, 1."),
                Frase("No los confundas: *1 hermano* es el dato; ~4~ es su frecuencia.", [Trazo.rodea(96, 205, 22, .amarillo), .rodea(246, 205, 22, .rosa, en: 0.5), .texto("dato", 96, 376, 34, .amarillo, en: 0.3), .texto("frecuencia", 246, 376, 34, .rosa, en: 0.8)], ve: "El 1 está rodeado como dato y el 4, como frecuencia."),
            ]),
            Paso(frases: [
                Frase("¿Cuántos amigos tienen *2 mascotas*? Toca el número.", Trazo.tabla([["mascotas", "amigos"], ["0", "2"], ["1", "5"], ["2", "3"]], xs: [92, 246], y: 100, paso: 86, tam: 40), ve: "Una tabla. Con 0 mascotas hay 2 amigos; con 1, 5 amigos, y con 2, 3 amigos."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(246, 170), (246, 256), (246, 342)], correcto: 2, marca: "sí", bien: "¡Eso! Son 3 amigos con 2 mascotas.", casi: "Casi. Busca el 2 en «mascotas» y ve a su derecha.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si cuento de una vez, sin hacer rayitas?", juntar(Trazo.canicas("RARBRARRABRA", x: 71, y: 120, columnas: 6, en: 0, cada: 0.05), [.texto("¿sin rayitas?", 171, 284, 46, .rosa, en: 0.8)]), ve: "Las 12 canicas revueltas."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Con 12 se puede, pero las recorres *una vez por cada color*.", [Trazo.texto("rosas, amarillas, blancas", 171, 100, 27), .texto("3 vueltas", 171, 160, 48, en: 0.5)].fijos, ve: "Rosas, amarillas y blancas: 3 vueltas."),
                Frase("Con rayitas ~las recorres una sola vez~, aunque sean mil.", juntar(Trazo.rayitas(10, x: 112, y: 244, alto: 52, paso: 14, .rosa), [.texto("1 vuelta", 171, 336, 52, .rosa, en: 1)]), ve: "Con rayitas, una sola vuelta."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Saca 12 canicas y mira cómo se anotan", tipo: .sacar(Sorteo(4, 3, 2, veces: 12)),
                      guia: "Cada una va a la columna de su color.", casi: "Casi. Sigue sacando.", bien: "Las tres frecuencias suman 12: las que sacaste."),
            Ejercicio(instruccion: "Escribe la frecuencia de cada color", tipo: .mira(Lamina(Trazo.canicas("RABRARRAB", x: 37, y: 48, r: 14, paso: 33) + [.texto("rosa, amarilla y blanca", 167, 118, 24)], ve: "Nueve canicas: rosa, amarilla, blanca, rosa, amarilla, rosa, rosa, amarilla y blanca."), .escribir([Cuenta("Rosa:", 4), Cuenta("Amarilla:", 3), Cuenta("Blanca:", 2)])),
                      guia: "En tu libreta, haz una rayita por cada una.", casi: "Casi. Recórrelas una por una, sin saltarte.", bien: "4 + 3 + 2 = 9: están todas."),
            Ejercicio(instruccion: "Votaron 20 personas. ¿Cuántas por mango?", tipo: .mira(Lamina(Trazo.tabla([["sabor", "fresa", "limón", "mango"], ["votos", "8", "5", "¿?"]], xs: [54, 134, 210, 286], y: 54, paso: 52, tam: 26, de: 14, a: 320), ve: "Fresa, 8 votos; limón, 5 votos; mango, no se sabe."), .escribir([Cuenta("Mango:", 7)])),
                      guia: "Las tres frecuencias tienen que sumar 20.", casi: "Casi. Suma fresa y limón. ¿Cuánto falta para 20?", bien: "8 + 5 = 13, y faltan 7 para llegar a 20."),
            Ejercicio(instruccion: "Edad: 12 años. Frecuencia: 9. ¿Qué significa?", tipo: .elegir(["9 personas tienen 12 años", "12 personas tienen 9 años", "Hay 21 personas"], correcta: 0),
                      guia: "La frecuencia dice cuántas veces salió ese dato.", casi: "Casi. ¿Cuál es el dato y cuál dice cuántos?", bien: "El dato es 12 años, y lo dieron 9 personas."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Saqué 12: 6 rosas, 4 amarillas y 3 blancas.", dibujo: nil, error: "Contó una canica dos veces", otras: ["Se le olvidó anotar una", "Le faltó un color"],
                arregla: "Las blancas están mal. ¿Cuántas son?", .escribir([Cuenta("12 − 6 − 4 =", 2)]), guia: "Las tres juntas deben dar 12.")),
                      guia: "Suma 6 + 4 + 3. ¿Cuánto debía dar?", casi: "Casi. Le salieron 13 y solo sacó 12. ¿Sobran o faltan?", bien: "¡Listo! 6 + 4 + 2 = 12."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.tabla([["color", "rayitas", "frecuencia"], ["rosa", "", "6"], ["amarilla", "", "4"]], xs: [66, 168, 266], y: 34, paso: 42, tam: 26, de: 14, a: 320), Trazo.rayitas(6, x: 130, y: 68, alto: 24), Trazo.rayitas(4, x: 130, y: 110, alto: 24)),
            descripcion: "Una tabla: rosa, 6 rayitas, frecuencia 6. Amarilla, 4 rayitas, frecuencia 4.",
            ideas: [.init(titulo: "Frecuencia: cuántas veces salió algo.", detalle: "Una rayita por cada vez, de 5 en 5"), .init(titulo: "Las frecuencias suman el total.", detalle: "6 + 4 + 2 = 12 canicas")],
            errorComun: "Confundir el dato con cuántas veces salió."),
        sigue: "Sigue: ¿qué parte del total es cada color?")

    static let queParteEs = Leccion(
        titulo: "¿Qué parte es?",
        saludo: "Seis goles, ¿son muchos o pocos? ¡Depende de cuántos tiros!",
        promesa: "Vas a decir qué parte del total es un dato, en fracción y en porcentaje.",
        idea: "La frecuencia relativa es la parte del total.",
        pasos: [
            Paso(frases: [
                Frase("Ana metió *6 goles*. Beto también metió *6*. ¿Quién tira mejor?", [Trazo.texto("Ana: 6 goles", 171, 84, 46), .texto("Beto: 6 goles", 171, 190, 46, en: 0.5)].fijos, ve: "Ana, 6 goles. Beto, 6 goles."),
                Frase("Falta un dato: Ana tiró ~20 veces~ y Beto, ~10~.", [Trazo.texto("de 20 tiros", 171, 130, 38, .rosa), .texto("de 10 tiros", 171, 236, 38, .rosa, en: 0.5)].fijos, ve: "Ana, 6 de 20 tiros. Beto, 6 de 10 tiros."),
                Frase("Con la mitad de tiros metió los mismos: *Beto tira mejor*.", [.texto("¡gana Beto!", 171, 336, 54, .amarillo)], ve: "Gana Beto."),
            ]),
            Paso(frases: [
                Frase("No basta contar: hay que ver *qué parte del total* es.", juntar(Trazo.barra(x: 31, y: 50, ancho: 280, alto: 54, partes: 20, llenas: 6), [.texto("6 de 20", 171, 150, 38, .amarillo, en: 1)]).fijos, ve: "Una barra de 20 partes con 6 pintadas."),
                Frase("En fracción: los que metió *arriba* y el total ~abajo~.", [Trazo.texto("6", 171, 236, 64, .amarillo), .linea("M130 254H212", grosor: 5, en: 0.3, dura: 0.2), .texto("20", 171, 314, 64, .rosa, en: 0.5)].fijos, ve: "Seis veinteavos."),
                Frase("Esa parte se llama *frecuencia relativa*.", [.texto("frecuencia relativa", 171, 388, 36, .amarillo)], ve: "Frecuencia relativa."),
            ]),
            Paso(frases: [
                Frase("En *porcentaje* se compara más fácil: ¿cuántos serían de 100?", juntar(Trazo.fraccion(6, 20, x: 90, y: 110, 56), [.texto("=", 171, 128, 52, en: 0.5), .texto("¿?", 256, 90, 46, .amarillo, en: 0.7), .linea("M206 110H306", en: 0.7, dura: 0.2), .texto("100", 256, 158, 52, en: 0.9)]).fijos, ve: "6 de 20 es igual a cuántos de 100."),
                Frase("El 20 cabe *5 veces* en 100. Multiplica arriba y abajo por 5.", [Trazo.texto("20 × 5 = 100", 171, 236, 44), .texto("6 × 5 = 30", 171, 296, 44, .amarillo, en: 0.6)].fijos, ve: "20 por 5 es 100. 6 por 5 es 30."),
                Frase("30 de cada 100: Ana mete el ~30 %~ de sus tiros.", [.texto("30 %", 171, 384, 64, .rosa)], ve: "30 por ciento."),
            ]),
            Paso(frases: [
                Frase("Ahora Beto: 6 de 10. El 10 cabe *10 veces* en 100.", [Trazo.texto("10 × 10 = 100", 171, 90, 44), .texto("6 × 10 = 60", 171, 150, 44, .amarillo, en: 0.6)].fijos, ve: "10 por 10 es 100. 6 por 10 es 60."),
                Frase("Ana ~30 %~, Beto *60 %*. ¡Justo el doble!", [.texto("Ana 30 %", 171, 256, 50, .rosa), .texto("Beto 60 %", 171, 330, 50, .amarillo, en: 0.5)], ve: "Ana, 30 por ciento. Beto, 60 por ciento."),
            ]),
            Paso(frases: [
                Frase("Con las canicas es igual. Aquí salieron *20*.", juntar(Trazo.tabla([["color", "veces"], ["rosa", "10"], ["amarilla", "6"], ["blanca", "4"]], xs: [78, 180], y: 64, paso: 62, tam: 32), [.texto("parte", 276, 64, 27, .amarillo, en: 0.3)]).fijos, ve: "Rosa salió 10 veces; amarilla, 6, y blanca, 4."),
                Frase("20 por 5 es 100: cada frecuencia va *por 5*.", [Trazo.texto("50 %", 276, 126, 34, .rosa), .texto("30 %", 276, 188, 34, .rosa, en: 0.4), .texto("20 %", 276, 250, 34, .rosa, en: 0.8)].fijos, ve: "Rosa, 50 por ciento; amarilla, 30, y blanca, 20."),
                Frase("Súmalos: ~siempre dan 100 %~, porque son todas.", [.texto("50 + 30 + 20 = 100", 171, 352, 36, .rosa)], ve: "50 más 30 más 20 es igual a 100."),
            ]),
            Paso(frases: [
                Frase("De 25 canicas, *5 fueron blancas*. ¿Qué parte es?", juntar([.texto("5 de 25", 171, 84, 52, .amarillo)], Trazo.opciones(["5 %", "20 %", "25 %"])), ve: "5 de 25. Las opciones son 5, 20 y 25 por ciento."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesDatos, correcto: 1, marca: "sí", bien: "¡Eso! 25 × 4 = 100, y 5 × 4 = 20.", casi: "Casi. ¿Cuántas veces cabe el 25 en 100? El 5 va por lo mismo.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si solo digo cuántos fueron? Es más fácil.", [Trazo.texto("Leo: 40 aciertos", 171, 130, 40), .texto("Luz: 60 aciertos", 171, 210, 40, en: 0.4), .texto("¿gana Luz?", 171, 320, 48, .rosa, en: 0.9)], ve: "Leo, 40 aciertos. Luz, 60 aciertos. ¿Gana Luz?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Solo sirve *si todos tienen el mismo total*. Aquí no.", [Trazo.texto("Leo: 40 de 50", 171, 90, 44), .texto("Luz: 60 de 100", 171, 190, 44, en: 0.5)].fijos, ve: "Leo, 40 de 50. Luz, 60 de 100."),
                Frase("Leo tiene *80 %* y Luz, ~60 %~. ¡Le fue mejor a Leo!", [.texto("80 %", 171, 138, 40, .amarillo), .texto("60 %", 171, 238, 40, .rosa, en: 0.4), .texto("gana Leo", 171, 344, 56, .amarillo, en: 0.8)], ve: "Leo, 80 por ciento. Luz, 60 por ciento. Gana Leo."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Qué parte de todas es amarilla?", tipo: .mira(Lamina(Trazo.canicas("RARRARBRAR", x: 32, y: 75, r: 13, paso: 30), ve: "Diez canicas: 6 rosas, 3 amarillas y 1 blanca."), .elegir(["3/10", "3/7", "7/10"], correcta: 0)),
                      guia: "Arriba, las amarillas. Abajo, el total.", casi: "Casi. Abajo van todas, también las amarillas.", bien: "3 amarillas de 10: 3/10."),
            Ejercicio(instruccion: "Pásalo a porcentaje", tipo: .escribir([Cuenta("7 de 10 =", 70, " %"), Cuenta("9 de 20 =", 45, " %"), Cuenta("12 de 50 =", 24, " %")]),
                      guia: "¿Por cuánto multiplicas el total para llegar a 100?", casi: "Casi. Lo que hagas abajo, hazlo también arriba.", bien: "Por 10, por 5 y por 2. ¡Ya te sale!"),
            Ejercicio(instruccion: "Ganaron 15 de 25 juegos. ¿Qué parte es?", tipo: .escribir([Cuenta("Ganó el", 60, " %")]),
                      guia: "El 25 cabe 4 veces en 100.", casi: "Casi. Multiplica también el 15 por 4.", bien: "15 × 4 = 60: ganó el 60 %."),
            Ejercicio(instruccion: "¿A quién le fue mejor en su examen?", tipo: .elegir(["Luz: 8 de 10", "Leo: 12 de 20", "Iris: 15 de 25"], correcta: 0),
                      guia: "No veas quién tiene más: compara qué parte es.", casi: "Casi. Pasa los tres a porcentaje.", bien: "80 %, 60 % y 60 %: gana Luz."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "De 50 personas, 20 usan lentes. Son el 20 %.", dibujo: nil, error: "Son 20 de 50, no de 100", otras: ["Debía restar 50 − 20", "Debía sumar 50 + 20"],
                arregla: "¿Qué porcentaje usa lentes?", .escribir([Cuenta("20 de 50 =", 40, " %")]), guia: "El 50 cabe 2 veces en 100.")),
                      guia: "El 20 % quiere decir 20 de cada 100.", casi: "Casi. ¿Cuántas personas eran en total?", bien: "¡Listo! 20 × 2 = 40: son el 40 %."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fraccion(6, 20, x: 60, y: 66, 44), [.texto("=", 110, 80, 38), .texto("30", 168, 57, 44), .linea("M132 66H204"), .texto("100", 168, 102, 44), .texto("= 30 %", 272, 79, 34, .amarillo)]),
            descripcion: "6 de 20 es igual a 30 de 100, que es 30 por ciento.",
            ideas: [.init(titulo: "Frecuencia relativa: qué parte del total es.", detalle: "6 de 20 es 6/20, o sea 30 %"), .init(titulo: "Lleva el total a 100 y haz lo mismo arriba.", detalle: "20 × 5 = 100 y 6 × 5 = 30")],
            errorComun: "Comparar cuántos son sin fijarse en el total."),
        sigue: "Sigue: gráficas que se entienden de un vistazo.")

    static let graficasDeBarras = Leccion(
        titulo: "Gráficas de barras",
        saludo: "Una tabla se lee. ¡Una gráfica se ve de golpe!",
        promesa: "Vas a hacer y a leer gráficas de barras, y a notar las que engañan.",
        idea: "Cada barra sube hasta su frecuencia.",
        pasos: [
            Paso(frases: [
                Frase("Le preguntaste a 20 personas su *sabor favorito*.", Trazo.tabla([["fresa", "limón", "mango"], ["8", "5", "7"]], xs: [76, 171, 266], y: 46, paso: 54, tam: 34).fijos, ve: "Fresa, 8; limón, 5; mango, 7."),
                Frase("Traza una línea acostada con *los sabores*…", [Trazo.linea("M70 350H320", .amarillo, grosor: 5), .texto("fresa", 112, 384, 26, .amarillo, en: 0.4), .texto("limón", 195, 384, 26, .amarillo, en: 0.6), .texto("mango", 278, 384, 26, .amarillo, en: 0.8)].fijos, ve: "Una línea acostada con los nombres: fresa, limón y mango."),
                Frase("…y una parada con los números: ~cuántas personas~.", numerosDeDosEnDos.fijos, ve: "Una línea parada con los números 0, 2, 4, 6 y 8."),
            ]),
            Paso(frases: [
                Frase("Fresa tiene 8: su barra *sube hasta el 8*.", Trazo.grafica([("fresa", 8, .amarillo), ("limón", 0, .amarillo), ("mango", 0, .amarillo)], x: 70, y: 330, ancho: 250, alto: 240, tope: 8, cada: 2, tam: 26).fijos, ve: "Una barra amarilla llega al 8, sobre fresa."),
                Frase("Limón tiene 5: a la mitad, *entre el 4 y el 6*.", [Trazo.pinta(Trazo.caja(171, 180, 48, 148), .amarillo), .linea("M76 180H168", .rosa, grosor: 3, en: 0.4)].fijos, ve: "La barra de limón llega a la mitad entre el 4 y el 6."),
                Frase("Mango, 7. Todas *igual de anchas*: solo cambia la altura.", [Trazo.pinta(Trazo.caja(254, 120, 48, 208), .amarillo)].fijos, ve: "La barra de mango llega al 7."),
            ]),
            Paso(frases: [
                Frase("Para leerla, ve de *la punta de la barra* al número.", juntar(Trazo.grafica([("perro", 6, .amarillo), ("gato", 4, .amarillo), ("pez", 2, .amarillo)], x: 70, y: 300, ancho: 250, alto: 220, tope: 8, cada: 2, tam: 26), [.flecha(106, 135, 76, 135, .rosa, en: 1.6)]).fijos, ve: "Una gráfica de mascotas. La barra de perro llega al 6."),
                Frase("¿Cuál gana? *La más alta*. Ni siquiera hay que leer números.", [.texto("¡perro!", 171, 384, 48, .amarillo)], ve: "Gana perro."),
            ]),
            Paso(frases: [
                Frase("Si son muchos, los números van *de 10 en 10*.", Trazo.grafica([("lunes", 30, .amarillo), ("martes", 45, .amarillo)], x: 76, y: 300, ancho: 240, alto: 230, tope: 50, cada: 10, tam: 26).fijos, ve: "Una gráfica con números de 10 en 10, hasta 50."),
                Frase("¿Y el martes? Está ~a la mitad entre 40 y 50~: son 45.", [.linea("M80 93H220", .rosa, grosor: 4), .texto("45", 256, 82, 34, .rosa, en: 0.4)], ve: "La barra del martes llega al 45."),
            ]),
            Paso(frases: [
                Frase("Ojo con esta: parece que A vende *el triple* que B.", Trazo.grafica([("A", 95, .rosa), ("B", 85, .rosa)], x: 64, y: 172, ancho: 180, alto: 130, tope: 100, desde: 80, cada: 10, tam: 22), ve: "Una gráfica donde la barra A se ve tres veces más alta que la B."),
                Frase("Mira dónde empieza: ~¡en 80!~ Le cortaron lo de abajo.", [Trazo.rodea(47, 172, 22, .amarillo), .texto("¡80!", 292, 172, 40, .amarillo, en: 0.4)], ve: "El primer número de la gráfica es 80."),
                Frase("Desde el 0 se ve la verdad: *95 y 85*. Casi iguales.", Trazo.grafica([("A", 95, .amarillo), ("B", 85, .amarillo)], x: 64, y: 372, ancho: 180, alto: 130, tope: 100, cada: 50, tam: 22), ve: "La misma gráfica desde el cero: las dos barras son casi iguales."),
            ]),
            Paso(frases: [
                Frase("¿Qué barra vale *25*? Tócala.", Trazo.grafica([("A", 25, .amarillo), ("B", 20, .amarillo), ("C", 10, .amarillo)], x: 70, y: 320, ancho: 250, alto: 250, tope: 30, cada: 10, tam: 34), ve: "Tres barras. A llega a la mitad entre 20 y 30; B, al 20, y C, al 10."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(112, 345), (195, 345), (278, 345)], correcto: 0, marca: "sí", bien: "¡Eso! Está a la mitad entre 20 y 30.", casi: "Casi. El 25 queda a la mitad entre 20 y 30.")),
            Paso(voz: .estela, frases: [
                Frase("¿Importa en qué orden pongo las barras?", juntar(Trazo.grafica([("mango", 7, .gis), ("fresa", 8, .gis), ("limón", 5, .gis)], x: 70, y: 260, ancho: 250, alto: 180, tope: 8, cada: 2), [.texto("¿en qué orden?", 171, 360, 42, .rosa, en: 1.4)]), ve: "La gráfica de sabores en otro orden: mango, fresa y limón."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Con sabores o colores, *no importa*: tú escoges.", [Trazo.texto("fresa, limón, mango", 171, 90, 34, .amarillo), .texto("mango, fresa, limón", 171, 146, 34, .amarillo, en: 0.5)].fijos, ve: "Fresa, limón, mango. Mango, fresa, limón."),
                Frase("Con días, meses o edades, sí: ~van en su orden~.", [.texto("lunes, martes, miércoles", 171, 250, 28, .rosa), .texto("12, 13, 14 años", 171, 306, 38, .rosa, en: 0.5)], ve: "Lunes, martes, miércoles. 12, 13 y 14 años."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Sube cada barra hasta su frecuencia", tipo: .levantar(Columnas([("perro", 6), ("gato", 3), ("pez", 5)])),
                      guia: "Jala cada barra hasta el número de su nombre.", casi: "Casi. Revisa hasta dónde llega cada una.", bien: "6, 3 y 5. ¡Ya es una gráfica!"),
            Ejercicio(instruccion: "¿Cuántos libros leyó cada quien?", tipo: .mira(Lamina(Trazo.grafica([("Ana", 6, .amarillo), ("Leo", 3, .amarillo), ("Luz", 8, .amarillo)], x: 50, y: 120, ancho: 260, alto: 100, tope: 8, cada: 2, tam: 18), ve: "Una gráfica. Ana llega al 6; Leo, a la mitad entre 2 y 4, y Luz, al 8."), .escribir([Cuenta("Ana:", 6), Cuenta("Leo:", 3), Cuenta("Luz:", 8)])),
                      guia: "Ve de la punta de la barra al número.", casi: "Casi. Si queda entre dos números, es el de la mitad.", bien: "Leo queda a la mitad entre 2 y 4: son 3."),
            Ejercicio(instruccion: "¿Cuántas personas votaron en total?", tipo: .mira(Lamina(Trazo.grafica([("sí", 40, .amarillo), ("no", 25, .amarillo), ("no sé", 10, .amarillo)], x: 56, y: 120, ancho: 256, alto: 100, tope: 40, cada: 10, tam: 18), ve: "Una gráfica. Sí llega al 40; no, a la mitad entre 20 y 30, y no sé, al 10."), .escribir([Cuenta("Votaron", 75)])),
                      guia: "Lee las tres barras y júntalas.", casi: "Casi. La de en medio vale 25.", bien: "40 + 25 + 10 = 75 personas."),
            Ejercicio(instruccion: "¿Qué tiene de engañosa esta gráfica?", tipo: .mira(Lamina(Trazo.grafica([("antes", 52, .rosa), ("ahora", 58, .rosa)], x: 56, y: 120, ancho: 200, alto: 96, tope: 60, desde: 50, cada: 5, tam: 18), ve: "Una gráfica que empieza en 50. Antes llega a 52 y ahora, a 58."), .elegir(["No empieza en 0", "Solo tiene dos barras", "Faltan los números"], correcta: 0)),
                      guia: "Mira el primer número de la línea parada.", casi: "Casi. ¿En qué número está el piso?", bien: "Empieza en 50. Desde el 0, 52 y 58 casi se ven iguales."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Los números van de 10 en 10. Subí 3 rayas: son 3.", dibujo: nil, error: "Cada raya vale 10, no 1", otras: ["Debía contar 4 rayas", "Debía empezar en el 1"],
                arregla: "¿Cuánto vale esa barra?", .escribir([Cuenta("3 × 10 =", 30)]), guia: "Cuenta de 10 en 10.")),
                      guia: "¿Cuánto sube de una raya a la siguiente?", casi: "Casi. Fíjate cuánto vale cada raya.", bien: "¡Listo! 10, 20, 30: vale 30."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.grafica([("fresa", 8, .amarillo), ("limón", 5, .amarillo), ("mango", 7, .amarillo)], x: 40, y: 110, ancho: 176, alto: 90, tope: 8, cada: 4, tam: 17), [.texto("desde el 0", 274, 62, 24, .rosa), .texto("y parejas", 274, 92, 24, .rosa)]),
            descripcion: "Una gráfica de barras: fresa 8, limón 5 y mango 7. Empieza desde el 0 y las barras son igual de anchas.",
            ideas: [.init(titulo: "Cada barra sube hasta su frecuencia.", detalle: "Para leerla, ve de la punta al número"), .init(titulo: "Fíjate si los números empiezan en 0.", detalle: "Si no, la diferencia se ve más grande")],
            errorComun: "No fijarse de cuánto en cuánto van los números."),
        sigue: "Sigue: los mismos datos, en un pastel.")

    private static var numerosDeDosEnDos: [Trazo] {
        var r: [Trazo] = [.linea("M70 350V140", .rosa, grosor: 5)]
        for k in 0...4 { r.append(.texto("\(k * 2)", 58, 359 - Double(k) * 50, 26, .rosa, ancla: .fin, en: 0.3 + Double(k) * 0.15)) }
        return r
    }

    /// Lugares para tocar junto a `Trazo.opciones`.
    static let opcionesDatos: [(x: Double, y: Double)] = [(84, 155), (84, 245), (84, 335)]
}
