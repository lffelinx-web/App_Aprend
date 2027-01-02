import Foundation

// Círculo, perímetro y área: cubrir figuras de lados rectos. Todas salen del rectángulo.
extension Leccion {
    static let cortaYMueve = Leccion(
        titulo: "Corta y mueve",
        saludo: "¡Este patio está inclinado! Tranquilo, tiene truco.",
        promesa: "Vas a saber cuánto cubre un romboide con un solo corte.",
        idea: "Romboide: base × altura, como el rectángulo.",
        pasos: [
            Paso(frases: [
                Frase("Este patio es *un romboide*. ¿Cuántas losetas lleva?", juntar(Trazo.figura(romboide), [.texto("¿?", 171, 168, 56, .amarillo, en: 1.2)]).fijos, ve: "Un romboide: un rectángulo inclinado."),
                Frase("En las orillas inclinadas ~las losetas no cuadran~.", [.loseta(66, 178, 42, .rosa), .loseta(234, 178, 42, .rosa, en: 0.3), .texto("no cuadran", 171, 300, 44, .rosa, en: 0.6)], ve: "Dos losetas en las orillas se salen del patio."),
            ]),
            Paso(frases: [
                Frase("Corta derechito *este triángulo*…", [Trazo.pinta(pedazo, .amarillo, en: 1.2)].fijos + juntar(Trazo.figura(romboide), [.seg(Lugar(128, 108), Lugar(128, 220), .rosa, grosor: 5, en: 1)]).fijos, ve: "Un corte derecho separa un triángulo de la izquierda."),
            ]),
            Paso(frases: [
                Frase("…y *muévelo al otro lado*.", juntar(Trazo.figura([pedazo[0], pedazo[2], pedazo[1]], .tenue), [.seg(pedazo[2], romboide[2]), .seg(pedazo[1], romboide[1]), .seg(pedazo[1], pedazo[2]), .flecha(96, 262, 248, 262, .amarillo, en: 0.8), .pinta(mudado, .amarillo, en: 1.2)]).fijos, ve: "El triángulo se mueve a la derecha y completa la figura."),
                Frase("¡Quedó ~un rectángulo~! No quitaste ni pusiste nada.", juntar([.linea("M128 108h168v112h-168z", .rosa, grosor: 8)], [.texto("la misma área", 171, 330, 42, .rosa, en: 0.7)]), ve: "Con el triángulo de ese lado, la figura es un rectángulo."),
            ], cara: .sorpresa),
            Paso(frases: [
                Frase("El rectángulo tiene *la misma base*: 6.", juntar(Trazo.figura(romboide), [.seg(romboide[0], romboide[1], .amarillo, grosor: 8, en: 1), .texto("6 m", 148, 260, 36, .amarillo, en: 1.2)]).fijos, ve: "La base del romboide mide 6 metros."),
                Frase("Y ~la misma altura~: 4.", [Trazo.seg(Lugar(128, 108), Lugar(128, 220), .rosa, grosor: 7), .cuadrito(Lugar(128, 220), 22, .rosa, en: 0.3), .texto("4 m", 162, 160, 34, .rosa, en: 0.4)].fijos, ve: "La altura mide 4 metros."),
                Frase("Entonces: *base* por ~altura~. Son 24 metros cuadrados.", [.texto("6 × 4 = 24 m²", 171, 346, 54)], ve: "6 por 4 es igual a 24 metros cuadrados."),
            ]),
            Paso(frases: [
                Frase("Ojo: el lado inclinado mide *5*. ¡Ese no es la altura!", juntar(Trazo.figura(romboide), [.seg(romboide[0], romboide[3], .amarillo, grosor: 8, en: 1), .texto("5", 60, 158, 38, .amarillo, en: 1.2)]).fijos, ve: "El lado inclinado del romboide mide 5."),
                Frase("La altura ~cae derechita~: hace 90° con la base.", [.seg(Lugar(128, 108), Lugar(128, 220), .rosa, grosor: 7), .cuadrito(Lugar(128, 220), 22, .rosa, en: 0.3), .texto("90°", 184, 208, 32, .rosa, en: 0.5), .texto("la altura: derechita", 171, 320, 34, .rosa, en: 0.7)], ve: "La altura baja en ángulo recto hasta la base."),
            ]),
            Paso(frases: [
                Frase("¿Todavía dudas? Mira *una pila de cuadernos*.", pila(x: 40, corre: 0).fijos + [Trazo.texto("derecha", 100, 260, 30, .amarillo, en: 0.9)].fijos, ve: "Una pila de cuadernos bien derecha."),
                Frase("Si la empujas de lado, ~son los mismos cuadernos~.", juntar(pila(x: 190, corre: 8, .rosa), [.texto("inclinada", 250, 260, 30, .rosa, en: 0.9), .texto("cubren lo mismo", 171, 340, 40, en: 1.1)]), ve: "La misma pila, inclinada. Cubre lo mismo."),
            ]),
            Paso(frases: [
                Frase("¿Qué medida *no usas* para sacar el área? Tócala.", juntar(Trazo.figura(grande), [.seg(Lugar(135, 165), Lugar(135, 270), .tenue, grosor: 6, en: 0.9), .cuadrito(Lugar(135, 270), 22, .gis, en: 1), .texto("5", 82, 208, 36, en: 1), .texto("4", 154, 222, 36, en: 1.1), .texto("7", 140, 312, 36, en: 1.2)]), ve: "Un romboide. El lado inclinado mide 5, la altura 4 y la base 7."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(42, 194), (196, 210), (188, 316)], correcto: 0, marca: "sí", bien: "¡Eso! El área es 7 × 4. El 5 no entra.", casi: "Casi. Busca el lado que va inclinado.")),
            Paso(voz: .estela, frases: [
                Frase("Y si lo acuesto más, ¿sigue cubriendo lo mismo?", juntar(Trazo.figura([Lugar(36, 220), Lugar(204, 220), Lugar(332, 164), Lugar(164, 164)], .rosa), [.texto("¿lo mismo?", 171, 320, 44, .rosa, en: 1.2)]), ve: "Un romboide muy acostado."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("Mira la altura: *antes 4, ahora 2*. Cubre menos.", juntar(Trazo.figura([Lugar(36, 170), Lugar(204, 170), Lugar(332, 114), Lugar(164, 114)], .amarillo), [.seg(Lugar(164, 114), Lugar(164, 170), .gis, en: 1), .texto("2", 184, 154, 30, en: 1.1), .texto("6 × 2 = 12", 171, 232, 44, .amarillo, en: 1.3)]).fijos, ve: "El romboide acostado tiene 2 de altura. 6 por 2 es igual a 12."),
                Frase("Solo si la altura no cambia, ~el área tampoco~.", [.texto("misma base", 171, 312, 38, .rosa), .texto("y misma altura", 171, 362, 38, .rosa, en: 0.3)], ve: "Misma base y misma altura: misma área."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuántos metros cuadrados cubre?", tipo: .mira(romboideChico, .escribir([Cuenta("Área:", 21, " m²")])),
                      guia: "Busca la base y la altura que cae derechita.", casi: "Casi. El lado inclinado no se usa.", bien: "7 × 3 = 21 metros cuadrados."),
            Ejercicio(instruccion: "Cortas y mueves un pedazo. ¿Cambia el área?", tipo: .elegir(["Su área crece", "Su área no cambia", "Su área se hace menor"], correcta: 1),
                      guia: "¿Quitaste o pusiste algo?", casi: "Casi. Solo cambió de lugar un pedazo.", bien: "Los mismos pedazos cubren lo mismo."),
            Ejercicio(instruccion: "Saca el área de estos romboides", tipo: .escribir([Cuenta("Base 10, altura 6:", 60), Cuenta("Base 9, altura 4:", 36), Cuenta("Base 12, altura 5:", 60)]),
                      guia: "Son como rectángulos: base × altura.", casi: "Casi. Multiplica las dos medidas.", bien: "¡Y dos distintos cubren lo mismo: 60!"),
            Ejercicio(instruccion: "Romboide: base 9, altura 4, lado 5. ¿Su área?", tipo: .elegir(["Su área es 9 × 5", "Su área es 9 + 4 + 5", "Su área es 9 × 4"], correcta: 2),
                      guia: "Hay una medida de más.", casi: "Casi. ¿Cuál de las tres no sirve para el área?", bien: "9 × 4 = 36. El 5 solo sirve para la orilla."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Romboide de base 8, lado 6 y altura 5. Su área es 48.", dibujo: nil, error: "Usó el lado inclinado", otras: ["Sumó los lados", "Le faltó dividir entre 2"],
                arregla: "¿Cuánto cubre?", .escribir([Cuenta("8 × 5 =", 40)]), guia: "La que cae a 90° es la altura.")),
                      guia: "¿De qué medidas salió el 48?", casi: "Casi. 8 × 6 son 48. ¿Qué es el 6?", bien: "¡Listo! Base por altura: 40."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura([Lugar(24, 104), Lugar(134, 104), Lugar(172, 30), Lugar(62, 30)]), [.seg(Lugar(62, 30), Lugar(62, 104), .rosa, grosor: 5), .texto("6", 80, 131, 26, .amarillo), .texto("4", 80, 76, 26, .rosa), .texto("base × altura", 254, 58, 25, .amarillo), .texto("6 × 4 = 24", 254, 98, 28)]),
            descripcion: "Un romboide de base 6 y altura 4. Su área es 24.",
            ideas: [.init(titulo: "Romboide: base × altura.", detalle: "Cortas, mueves y es un rectángulo"), .init(titulo: "La altura cae a 90° sobre la base.", detalle: "El lado inclinado no es la altura")],
            errorComun: "Multiplicar por el lado inclinado."),
        sigue: "Sigue: parte un romboide en dos.")

    static let laMitadDeUnRomboide = Leccion(
        titulo: "La mitad de un romboide",
        saludo: "Vas a coser banderines. ¿Cuánta tela llevan?",
        promesa: "Vas a sacar el área de cualquier triángulo y a saber por qué.",
        idea: "Triángulo: base × altura ÷ 2.",
        pasos: [
            Paso(frases: [
                Frase("Un banderín es *un triángulo*. Aquí tampoco cuadran las losetas.", Trazo.figura(banderin, .amarillo, grosor: 6).fijos, ve: "Un triángulo."),
                Frase("Truco: ~conviértelo en algo que ya sabes medir~.", [.texto("¿en qué?", 171, 330, 50, .rosa)], ve: "¿En qué lo convertimos?"),
            ]),
            Paso(frases: [
                Frase("Saca *otro igualito*…", juntar(Trazo.figura(banderin, .amarillo, grosor: 6)).fijos + Trazo.figura([Lugar(130, 376), Lugar(290, 376), Lugar(200, 269)], .rosa, grosor: 6, en: 0.6), ve: "Otro triángulo igual, en rosa."),
                Frase("…voltéalo de cabeza y ~pégalo a un lado~.", Trazo.figura(volteado, .rosa, grosor: 6, en: 0.3).fijos, ve: "El segundo triángulo, de cabeza, pegado al primero."),
            ]),
            Paso(frases: [
                Frase("¡Es ~un romboide~! Ese ya lo sabes medir.", juntar(Trazo.figura(banderin, .amarillo, grosor: 6), Trazo.figura(volteado, .rosa, grosor: 6, en: 0.4), [.texto("6", 120, 266, 34, en: 1.2), .seg(Lugar(110, 123), Lugar(110, 230), .gis, en: 1.2), .texto("4", 128, 186, 32, en: 1.4)]).fijos, ve: "Los dos triángulos forman un romboide de base 6 y altura 4."),
                Frase("El romboide cubre *6 × 4 = 24*.", [Trazo.texto("6 × 4 = 24", 171, 320, 46)].fijos, ve: "6 por 4 es igual a 24."),
                Frase("Y un solo triángulo, *la mitad*: 12.", [.texto("24 ÷ 2 = 12", 171, 384, 50, .amarillo)], ve: "24 entre 2 es igual a 12."),
            ]),
            Paso(frases: [
                Frase("Triángulo: *base por altura*, y eso ~entre 2~.", [Trazo.texto("base × altura", 171, 120, 48, .amarillo), .texto("÷ 2", 171, 200, 64, .rosa, en: 0.5)].fijos, ve: "Base por altura, entre 2."),
                Frase("¿Por qué entre 2? Porque ~son dos triángulos iguales~.", [.texto("2 triángulos = 1 romboide", 171, 320, 28)], ve: "2 triángulos hacen 1 romboide."),
            ]),
            Paso(frases: [
                Frase("La altura cae *a 90°* desde la punta hasta la base.", juntar(Trazo.figura([Lugar(50, 170), Lugar(250, 170), Lugar(120, 60)], .amarillo), Trazo.altura(Lugar(120, 60), Lugar(50, 170), Lugar(250, 170), .rosa, en: 0.8)).fijos, ve: "Un triángulo con su altura, que cae sobre la base."),
                Frase("A veces ~cae por fuera~. También vale, ¿te acuerdas?", juntar(Trazo.figura([Lugar(50, 340), Lugar(170, 340), Lugar(270, 236)], .amarillo), [.seg(Lugar(170, 340), Lugar(292, 340), .tenue, grosor: 4, en: 0.8), .seg(Lugar(270, 236), Lugar(270, 340), .rosa, grosor: 6, en: 1), .cuadrito(Lugar(270, 340), giro: 90, 20, .rosa, en: 1.2)]), ve: "Otro triángulo, muy inclinado. Su altura cae fuera de él, sobre la base alargada."),
            ]),
            Paso(frases: [
                Frase("Un banderín de *base 10* y *altura 6*. ¿Cuánto cubre? Tócalo.", juntar([.texto("base 10, altura 6", 171, 84, 36, .amarillo)], Trazo.opciones(["60", "30", "16"])), ve: "Base 10 y altura 6. Las opciones son 60, 30 y 16."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesCirculo, correcto: 1, marca: "sí", bien: "¡Eso! 10 × 6 = 60, y la mitad es 30.", casi: "Casi. Primero multiplica y luego saca la mitad.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y en un triángulo rectángulo? ¿Cuál es la altura?", juntar(Trazo.figura([Lugar(80, 260), Lugar(240, 260), Lugar(80, 140)], .rosa), [.cuadrito(Lugar(80, 260), 24, .gis, en: 0.9), .texto("4", 160, 296, 34, en: 1), .texto("3", 54, 212, 34, en: 1.1), .texto("5", 176, 190, 34, en: 1.2)]), ve: "Un triángulo rectángulo con lados de 3, 4 y 5."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("¡Ya está dibujada! El 4 y el 3 *hacen la esquina de 90°*.", juntar(Trazo.figura([Lugar(80, 200), Lugar(240, 200), Lugar(80, 80)], .gis), [.seg(Lugar(80, 200), Lugar(240, 200), .amarillo, grosor: 8, en: 0.8), .seg(Lugar(80, 200), Lugar(80, 80), .rosa, grosor: 8, en: 1), .cuadrito(Lugar(80, 200), 24, .gis, en: 1.2), .texto("4", 160, 240, 36, .amarillo, en: 1.2), .texto("3", 52, 152, 36, .rosa, en: 1.3)]).fijos, ve: "La base mide 4 y la altura, 3: son los dos lados del ángulo recto."),
                Frase("4 × 3 = 12, y la mitad: *6*. El 5 no se usa.", [.texto("4 × 3 ÷ 2 = 6", 171, 330, 52)], ve: "4 por 3 entre 2 es igual a 6."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuánta tela lleva este banderín?", tipo: .mira(Lamina(juntar(Trazo.figura([Lugar(87, 112), Lugar(247, 112), Lugar(200, 14)], .amarillo), [.seg(Lugar(200, 14), Lugar(200, 112), .rosa, en: 0.6), .texto("8 dm", 160, 141, 25, .amarillo), .texto("5 dm", 170, 88, 22, .rosa)]), ve: "Un triángulo con base de 8 decímetros y altura de 5 decímetros."), .escribir([Cuenta("Base × altura:", 40), Cuenta("Entre 2:", 20, " dm²")])),
                      guia: "Primero el romboide completo; luego la mitad.", casi: "Casi. Multiplica 8 × 5 y después divide entre 2.", bien: "40 ÷ 2 = 20 decímetros cuadrados."),
            Ejercicio(instruccion: "Un romboide de 40 m² se parte en 2 triángulos", tipo: .escribir([Cuenta("Cada uno mide", 20, " m²")]),
                      guia: "Los dos triángulos son iguales.", casi: "Casi. Reparte los 40 entre los dos.", bien: "La mitad de 40: 20 m²."),
            Ejercicio(instruccion: "¿Qué cuenta da su área?", tipo: .mira(Lamina(juntar(Trazo.figura([Lugar(97, 112), Lugar(237, 112), Lugar(97, 14)], .gis), [.cuadrito(Lugar(97, 112), 18), .texto("8", 167, 140, 25, .amarillo), .texto("6", 76, 72, 25, .amarillo), .texto("10", 186, 58, 25, .amarillo)]), ve: "Un triángulo rectángulo. Los lados que hacen el ángulo recto miden 8 y 6. El otro mide 10."), .elegir(["8 × 6 ÷ 2", "8 × 10 ÷ 2", "8 + 6 + 10"], correcta: 0)),
                      guia: "Busca los dos lados que hacen la esquina de 90°.", casi: "Casi. El 10 va inclinado.", bien: "48 ÷ 2 = 24. El 10 no se usa."),
            Ejercicio(instruccion: "Saca el área de estos triángulos", tipo: .escribir([Cuenta("Base 6, altura 3:", 9), Cuenta("Base 10, altura 7:", 35), Cuenta("Base 12, altura 5:", 30)]),
                      guia: "Multiplica y saca la mitad.", casi: "Casi. ¿Ya dividiste entre 2?", bien: "Base × altura ÷ 2, siempre."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Triángulo de base 6 y altura 5: su área es 30.", dibujo: nil, error: "Le faltó dividir entre 2", otras: ["Debía sumar 6 + 5", "Usó el lado inclinado"],
                arregla: "¿Cuánto cubre?", .escribir([Cuenta("6 × 5 ÷ 2 =", 15)]), guia: "30 es lo que cubren dos triángulos.")),
                      guia: "¿Qué figura cubre 6 × 5?", casi: "Casi. La multiplicación está bien. ¿Y luego?", bien: "¡Listo! La mitad de 30: 15."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura([Lugar(24, 108), Lugar(114, 108), Lugar(62, 24)], .amarillo), Trazo.figura([Lugar(62, 24), Lugar(152, 24), Lugar(114, 108)], .tenue), [.seg(Lugar(62, 24), Lugar(62, 108), .rosa), .texto("6", 70, 134, 24, .amarillo), .texto("4", 78, 80, 24, .rosa), .texto("base × altura ÷ 2", 244, 58, 21, .amarillo), .texto("6 × 4 ÷ 2 = 12", 244, 98, 23)]),
            descripcion: "Un triángulo y su copia de cabeza forman un romboide. El triángulo de base 6 y altura 4 cubre 12.",
            ideas: [.init(titulo: "Triángulo: base × altura ÷ 2.", detalle: "Dos iguales hacen un romboide"), .init(titulo: "La altura cae a 90° sobre la base.", detalle: "Puede caer por fuera, y también vale")],
            errorComun: "Olvidar el «entre 2»."),
        sigue: "Sigue: el mismo truco, ahora con trapecios.")

    static let dosTrapeciosJuntos = Leccion(
        titulo: "Dos trapecios juntos",
        saludo: "¿Te gustó el truco de duplicar? Hoy funciona otra vez.",
        promesa: "Vas a sacar el área de un trapecio entendiendo cada paso.",
        idea: "Trapecio: suma las bases, × altura, ÷ 2.",
        pasos: [
            Paso(frases: [
                Frase("Un techo así es *un trapecio*. ¿Cuántas tejas lleva?", Trazo.figura(techo).fijos, ve: "Un trapecio: abajo es más largo que arriba."),
                Frase("Tiene dos bases paralelas: *la mayor* y ~la menor~.", [.seg(techo[0], techo[1], .amarillo, grosor: 8), .texto("mayor", 171, 262, 36, .amarillo, en: 0.3), .seg(techo[3], techo[2], .rosa, grosor: 8, en: 0.6), .texto("menor", 150, 84, 36, .rosa, en: 0.9)], ve: "La base mayor, abajo, en amarillo. La base menor, arriba, en rosa."),
            ]),
            Paso(frases: [
                Frase("Haz otro igual y *ponlo de cabeza* a su lado.", juntar(Trazo.figura(primero, .gis), Trazo.figura(segundo, .rosa, en: 1)).fijos, ve: "Dos trapecios iguales. El segundo está de cabeza, pegado al primero."),
                Frase("¡Otra vez ~un romboide~!", [.texto("¡romboide!", 171, 300, 54, .rosa)], ve: "Romboide."),
            ], cara: .sorpresa),
            Paso(frases: [
                Frase("¿Su base? *La mayor* y ~la menor~, juntas: 7 + 3 = 10.", juntar(Trazo.figura(primero, .gis), Trazo.figura(segundo, .tenue, en: 0.5), [.seg(primero[0], primero[1], .amarillo, grosor: 8, en: 1), .seg(segundo[0], segundo[1], .rosa, grosor: 8, en: 1.2), .texto("7", 115, 224, 34, .amarillo, en: 1.3), .texto("3", 252, 224, 34, .rosa, en: 1.4)]).fijos, ve: "La base del romboide: 7 de la mayor y 3 de la menor. Son 10."),
                Frase("La altura es la misma: *4*.", [Trazo.seg(Lugar(70, 90), Lugar(70, 186), .gis, grosor: 5), .texto("4", 90, 150, 32, en: 0.3)].fijos, ve: "La altura mide 4."),
                Frase("El romboide cubre *10 × 4 = 40*.", [.texto("10 × 4 = 40", 171, 320, 54)], ve: "10 por 4 es igual a 40."),
            ]),
            Paso(frases: [
                Frase("Un solo trapecio es *la mitad*: 40 ÷ 2 = 20.", [Trazo.texto("40 ÷ 2 = 20", 171, 90, 50, .amarillo)].fijos, ve: "40 entre 2 es igual a 20."),
                Frase("Todo junto: suma las bases, por la altura, *entre 2*.", [.texto("(7 + 3) × 4 ÷ 2", 171, 210, 46), .texto("10 × 4 ÷ 2", 171, 276, 42, en: 0.6), .texto("40 ÷ 2 = 20", 171, 342, 42, .amarillo, en: 1.1)], ve: "7 más 3, por 4, entre 2. 10 por 4 entre 2. 40 entre 2 es 20."),
            ]),
            Paso(frases: [
                Frase("El paréntesis dice: *primero junta las bases*.", [Trazo.texto("(7 + 3) × 4 ÷ 2", 171, 90, 46), .texto("= 20", 171, 156, 54, .amarillo, en: 0.6)].fijos, ve: "Con paréntesis da 20."),
                Frase("Sin él, la × va antes y sale ~otra cosa: 13~.", [.texto("7 + 3 × 4 ÷ 2", 171, 270, 46), .texto("= 7 + 6 = 13", 171, 336, 48, .rosa, en: 0.6)], ve: "Sin paréntesis: 7 más 6 es igual a 13."),
            ]),
            Paso(frases: [
                Frase("Bases de *8 y 4*, altura de *5*. ¿Cuál es el área? Tócala.", juntar([.texto("bases 8 y 4, altura 5", 171, 84, 32, .amarillo)], Trazo.opciones(["60", "17", "30"])), ve: "Bases 8 y 4, altura 5. Las opciones son 60, 17 y 30."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesCirculo, correcto: 2, marca: "sí", bien: "¡Eso! 12 × 5 = 60, y la mitad es 30.", casi: "Casi. Suma las bases, por la altura, y saca la mitad.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y no puedo partirlo en triángulos y ya?", juntar(Trazo.figura(techo), [.seg(techo[0], techo[2], .rosa, grosor: 6, en: 1.1), .texto("¿así?", 171, 300, 46, .rosa, en: 1.4)]), ve: "Un trapecio partido por una raya de esquina a esquina."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("¡Claro! Salen dos: uno con *base 7* y otro con ~base 3~.", juntar(Trazo.figura(techo), [.seg(techo[0], techo[2], .gis, grosor: 5, en: 0.8), .seg(techo[0], techo[1], .amarillo, grosor: 8, en: 1), .seg(techo[3], techo[2], .rosa, grosor: 8, en: 1.2), .texto("7", 171, 258, 34, .amarillo, en: 1.2), .texto("3", 150, 88, 34, .rosa, en: 1.4)]).fijos, ve: "Un triángulo tiene la base de 7 y el otro, la de 3. Los dos tienen 4 de altura."),
                Frase("*7 × 4 ÷ 2 = 14* y ~3 × 4 ÷ 2 = 6~.", [Trazo.texto("14", 120, 312, 48, .amarillo), .texto("+", 171, 312, 44, en: 0.3), .texto("6", 218, 312, 48, .rosa, en: 0.4)].fijos, ve: "14 más 6."),
                Frase("Juntos, *20*. Tu camino también sirve, Estela.", [.texto("= 20", 171, 378, 54)], ve: "20."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Saca el área de este techo, paso a paso", tipo: .mira(Lamina(juntar(Trazo.figura([Lugar(77, 110), Lugar(257, 110), Lugar(217, 34), Lugar(117, 34)]), [.seg(Lugar(117, 34), Lugar(117, 110), .gis, grosor: 3, en: 0.6), .texto("9", 167, 138, 25, .amarillo), .texto("5", 167, 26, 25, .rosa), .texto("4", 134, 82, 25)]), ve: "Un trapecio con bases de 9 y 5, y altura de 4."), .escribir([Cuenta("9 + 5 =", 14), Cuenta("Por la altura:", 56), Cuenta("Entre 2:", 28)])),
                      guia: "Suma las bases, por la altura, entre 2.", casi: "Casi. Un paso a la vez.", bien: "Cubre 28. ¡Y sin memorizar nada raro!"),
            Ejercicio(instruccion: "Bases 8 y 6, altura 5. ¿Qué cuenta va?", tipo: .elegir(["8 + 6 × 5 ÷ 2", "(8 + 6) × 5 ÷ 2", "8 × 6 × 5"], correcta: 1),
                      guia: "¿Qué debe hacerse primero?", casi: "Casi. Las bases se juntan antes de multiplicar.", bien: "14 × 5 ÷ 2 = 35."),
            Ejercicio(instruccion: "Saca el área de estos trapecios", tipo: .escribir([Cuenta("Bases 6 y 4, altura 3:", 15), Cuenta("Bases 10 y 2, altura 5:", 30)]),
                      guia: "Suma las bases, por la altura, entre 2.", casi: "Casi. ¿Sacaste la mitad al final?", bien: "15 y 30. ¡Vas volando!"),
            Ejercicio(instruccion: "¿Cuál es el área de este terreno?", tipo: .mira(Lamina(juntar(Trazo.figura([Lugar(119, 114), Lugar(215, 114), Lugar(183, 34), Lugar(119, 34)]), [.cuadrito(Lugar(119, 114), 16), .texto("12 m", 167, 142, 24, .amarillo), .texto("8 m", 151, 26, 24, .rosa), .texto("10 m", 82, 82, 24)]), ve: "Un terreno con forma de trapecio. Abajo mide 12 metros, arriba 8 metros y su altura, 10 metros."), .escribir([Cuenta("Área:", 100, " m²")])),
                      guia: "El lado de 10 m cae derechito: es la altura.", casi: "Casi. (12 + 8), por 10, entre 2.", bien: "20 × 10 ÷ 2 = 100 metros cuadrados."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Bases de 7 y 5, altura de 4: su área es 48.", dibujo: nil, error: "Le faltó dividir entre 2", otras: ["Sumó mal las bases", "Multiplicó las dos bases"],
                arregla: "¿Cuánto cubre un solo trapecio?", .escribir([Cuenta("12 × 4 ÷ 2 =", 24)]), guia: "48 es lo que cubren dos trapecios.")),
                      guia: "7 + 5 = 12 y 12 × 4 = 48. ¿Qué falta?", casi: "Casi. Hasta el 48 va bien.", bien: "¡Listo! La mitad de 48: 24."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura([Lugar(20, 104), Lugar(118, 104), Lugar(84, 38), Lugar(42, 38)]), Trazo.figura([Lugar(118, 104), Lugar(160, 104), Lugar(182, 38), Lugar(84, 38)], .tenue), [.texto("7", 69, 131, 24, .amarillo), .texto("3", 63, 29, 24, .rosa), .texto("(7 + 3) × 4 ÷ 2", 258, 60, 20), .texto("= 20", 258, 100, 30, .amarillo)]),
            descripcion: "Un trapecio y su copia de cabeza forman un romboide. Con bases de 7 y 3 y altura de 4, cubre 20.",
            ideas: [.init(titulo: "Trapecio: (base + base) × altura ÷ 2.", detalle: "(7 + 3) × 4 ÷ 2 = 20"), .init(titulo: "Dos trapecios hacen un romboide.", detalle: "Por eso se divide entre 2")],
            errorComun: "Multiplicar antes de sumar las bases."),
        sigue: "Sigue: ¡a volar un rombo!")

    static let elRomboYSusDiagonales = Leccion(
        titulo: "El rombo y sus diagonales",
        saludo: "Hoy hacemos un papalote en forma de rombo.",
        promesa: "Vas a sacar el área de un rombo con solo medir sus dos palitos.",
        idea: "Rombo: diagonal × diagonal ÷ 2.",
        pasos: [
            Paso(frases: [
                Frase("¿Cuánto papel lleva este *rombo*?", Trazo.figura(rombo).fijos, ve: "Un rombo."),
                Frase("Lo más fácil de medir son sus palitos: las *diagonales*.", [.seg(rombo[3], rombo[1], .amarillo, grosor: 7), .texto("8", 224, 151, 32, .amarillo, en: 0.4), .seg(rombo[2], rombo[0], .rosa, grosor: 7, en: 0.6), .texto("6", 154, 206, 32, .rosa, en: 1)], ve: "Las diagonales del rombo miden 8 y 6."),
            ]),
            Paso(frases: [
                Frase("Enciérralo en *un rectángulo*.", juntar(Trazo.figura(rombo), [.linea("M51 70h240v180h-240z", .amarillo, grosor: 6, en: 1)]).fijos, ve: "Un rectángulo encierra al rombo."),
                Frase("Mide de ancho *una diagonal* y de alto ~la otra~.", [Trazo.texto("8", 171, 288, 38, .amarillo), .texto("6", 316, 172, 38, .rosa, en: 0.4)].fijos, ve: "El rectángulo mide 8 de ancho y 6 de alto."),
            ]),
            Paso(frases: [
                Frase("Traza los palitos: quedan ~4 triángulos afuera~…", juntar([.pinta([Lugar(51, 70), Lugar(171, 70), Lugar(51, 160)], .rosa, en: 0.8), .pinta([Lugar(291, 70), Lugar(171, 70), Lugar(291, 160)], .rosa, en: 1), .pinta([Lugar(291, 250), Lugar(171, 250), Lugar(291, 160)], .rosa, en: 1.2), .pinta([Lugar(51, 250), Lugar(171, 250), Lugar(51, 160)], .rosa, en: 1.4)], Trazo.figura(rombo), [.linea("M51 70h240v180h-240zM51 160h240M171 70v180")]).fijos, ve: "Las diagonales parten todo en 8 triángulos. 4 quedan fuera del rombo."),
                Frase("…y *4 adentro*. Todos son iguales.", [Trazo.pinta(rombo, .amarillo), .linea("M51 160h240M171 70v180", grosor: 4, en: 0.3)].fijos, ve: "Los 4 de adentro forman el rombo."),
                Frase("Entonces el rombo es *la mitad* del rectángulo.", [.texto("¡la mitad!", 171, 330, 54, .amarillo)], ve: "La mitad."),
            ], cara: .sorpresa),
            Paso(frases: [
                Frase("El rectángulo cubre *8* × ~6~ = 48.", [Trazo.texto("8 × 6 = 48", 171, 100, 54)].fijos, ve: "8 por 6 es igual a 48."),
                Frase("El rombo, la mitad: *24*.", [Trazo.texto("48 ÷ 2 = 24", 171, 190, 54, .amarillo)].fijos, ve: "48 entre 2 es igual a 24."),
                Frase("Diagonal por diagonal, entre 2. ~Y ya~.", [.texto("diagonal × diagonal ÷ 2", 171, 310, 29, .rosa)], ve: "Diagonal por diagonal, entre 2."),
            ]),
            Paso(frases: [
                Frase("¿Y el papalote de siempre? Sus palitos *también van a 90°*.", juntar(Trazo.figura(cometa), Trazo.diagonales(cometa, .amarillo, .rosa, en: 1), [.texto("6", 200, 118, 27, en: 1.5), .texto("10", 191, 186, 27, en: 1.6)]).fijos, ve: "Un papalote. Sus palitos miden 6 y 10 y se cruzan a 90 grados."),
                Frase("Se encierra igual, así que ~también es la mitad~: 30.", [.texto("6 × 10 ÷ 2 = 30", 171, 370, 44, .rosa)], ve: "6 por 10 entre 2 es igual a 30."),
            ]),
            Paso(frases: [
                Frase("Un rombo con diagonales de *10 y 4*. ¿Cuánto cubre? Tócalo.", juntar([.texto("diagonales 10 y 4", 171, 84, 36, .amarillo)], Trazo.opciones(["20", "40", "14"])), ve: "Diagonales de 10 y 4. Las opciones son 20, 40 y 14."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: opcionesCirculo, correcto: 0, marca: "sí", bien: "¡Eso! 10 × 4 = 40, y la mitad es 20.", casi: "Casi. Multiplica las diagonales y saca la mitad.")),
            Paso(voz: .estela, frases: [
                Frase("Pero un rombo es un romboide. ¿No era base × altura?", juntar(Trazo.figura(acostado, .rosa), [.texto("¿base × altura?", 171, 330, 40, .rosa, en: 1.1)]), ve: "Un rombo apoyado en uno de sus lados."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("¡También! Su lado mide *5* y su altura, ~4.8~.", juntar(Trazo.figura(acostado), [.seg(acostado[0], acostado[1], .amarillo, grosor: 8, en: 1), .texto("5", 136, 252, 36, .amarillo, en: 1.1), .seg(Lugar(acostado[3].x, acostado[0].y), acostado[3], .rosa, grosor: 7, en: 1.2), .texto("4.8", 158, 150, 32, .rosa, en: 1.4)]).fijos, ve: "El mismo rombo: base de 5 y altura de 4.8."),
                Frase("5 × 4.8 = *24*. ¡Lo mismo! Usa las medidas que tengas.", [.texto("5 × 4.8 = 24", 171, 340, 54, .amarillo)], ve: "5 por 4.8 es igual a 24."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuánto papel lleva este rombo?", tipo: .mira(Lamina(juntar(Trazo.figura([Lugar(167, 138), Lugar(277, 75), Lugar(167, 12), Lugar(57, 75)]), [.seg(Lugar(57, 75), Lugar(277, 75), .amarillo), .seg(Lugar(167, 12), Lugar(167, 138), .rosa), .texto("10", 214, 68, 25, .amarillo), .texto("6", 154, 54, 25, .rosa)]), ve: "Un rombo con diagonales de 10 y 6."), .escribir([Cuenta("Rectángulo:", 60), Cuenta("Rombo:", 30)])),
                      guia: "Primero el rectángulo que lo encierra; luego la mitad.", casi: "Casi. Multiplica 10 × 6 y después saca la mitad.", bien: "60 ÷ 2 = 30."),
            Ejercicio(instruccion: "En el rombo, ¿por qué se divide entre 2?", tipo: .elegir(["Porque es medio rectángulo", "Porque tiene 2 diagonales", "Porque tiene 4 lados"], correcta: 0),
                      guia: "Piensa en el rectángulo que lo encierra.", casi: "Casi. ¿Cuánto del rectángulo ocupa?", bien: "4 triángulos adentro y 4 afuera: la mitad."),
            Ejercicio(instruccion: "Saca el área de estos rombos", tipo: .escribir([Cuenta("Diagonales 12 y 5:", 30), Cuenta("Diagonales 8 y 8:", 32), Cuenta("Diagonales 20 y 7:", 70)]),
                      guia: "Diagonal × diagonal ÷ 2.", casi: "Casi. ¿Ya sacaste la mitad?", bien: "¡Y el de 8 y 8 es un cuadrado!"),
            Ejercicio(instruccion: "Papalote de palitos 4 y 9 dm. ¿Cuánto papel?", tipo: .escribir([Cuenta("Papel:", 18, " dm²")]),
                      guia: "Se cruzan a 90°: funciona igual que el rombo.", casi: "Casi. 4 × 9, y luego la mitad.", bien: "36 ÷ 2 = 18 decímetros cuadrados."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Un rombo con diagonales de 10 y 8 cubre 18.", dibujo: nil, error: "Sumó las diagonales", otras: ["Le faltó dividir entre 2", "Usó los lados"],
                arregla: "¿Cuánto cubre?", .escribir([Cuenta("10 × 8 ÷ 2 =", 40)]), guia: "El rectángulo que lo encierra mide 10 por 8.")),
                      guia: "¿De qué cuenta salió el 18?", casi: "Casi. 10 + 8 son 18. ¿Así se cubre?", bien: "¡Listo! La mitad de 80: 40."),
        ],
        apunte: Apunte(
            trazos: juntar([.linea("M24 24h136v90h-136z", .tenue)], Trazo.figura([Lugar(92, 114), Lugar(160, 69), Lugar(92, 24), Lugar(24, 69)]), [.seg(Lugar(24, 69), Lugar(160, 69), .amarillo), .seg(Lugar(92, 24), Lugar(92, 114), .rosa), .texto("8", 120, 62, 24, .amarillo), .texto("6", 80, 100, 24, .rosa), .texto("8 × 6 = 48", 250, 58, 26), .texto("48 ÷ 2 = 24", 250, 100, 26, .amarillo)]),
            descripcion: "Un rombo dentro de un rectángulo de 8 por 6. El rombo cubre la mitad: 24.",
            ideas: [.init(titulo: "Rombo: diagonal × diagonal ÷ 2.", detalle: "Es la mitad del rectángulo que lo encierra"), .init(titulo: "El papalote se mide igual.", detalle: "Sus palitos se cruzan a 90°")],
            errorComun: "Sumar las diagonales en lugar de multiplicarlas."),
        sigue: "Sigue: figuras con más lados.")

    static let figurasConMuchosLados = Leccion(
        titulo: "Figuras con muchos lados",
        saludo: "¿Una figura rara? Tú córtala, como pastel.",
        promesa: "Vas a sacar el área de figuras raras y de las regulares.",
        idea: "Pártela en figuras que ya sabes medir.",
        pasos: [
            Paso(frases: [
                Frase("Esta sala tiene forma de *L*. No hay fórmula para la L.", juntar(Trazo.figura(sala), medidasSala).fijos, ve: "Una sala en forma de L. Abajo mide 8, a la izquierda 6, arriba 3 y a la derecha 2."),
                Frase("Pero la partes en ~dos rectángulos~, y esos ya los sabes.", [Trazo.seg(sala[3], Lugar(sala[0].x, sala[3].y), .rosa, grosor: 7)].fijos, ve: "Una raya la parte en dos rectángulos."),
                Frase("*8 × 2 = 16* y ~3 × 4 = 12~. Juntos, 28.", [.texto("16", 72, 334, 50, .amarillo), .texto("+", 122, 334, 44, en: 0.3), .texto("12", 170, 334, 50, .rosa, en: 0.5), .texto("= 28", 258, 334, 48, en: 0.9)], ve: "16 más 12 es igual a 28."),
            ]),
            Paso(frases: [
                Frase("¿Una casita? *Un rectángulo* y ~un triángulo~.", juntar(Trazo.figura(Trazo.caja(81, 130, 180, 110), .amarillo, grosor: 6), Trazo.figura([Lugar(81, 130), Lugar(261, 130), Lugar(171, 48)], .rosa, grosor: 6, en: 0.8), [.texto("6", 171, 276, 34, en: 1.4), .texto("4", 286, 196, 34, en: 1.5), .seg(Lugar(171, 48), Lugar(171, 130), .gis, grosor: 4, en: 1.5), .texto("3", 188, 110, 30, en: 1.6)]).fijos, ve: "Una casita. La pared mide 6 por 4. El techo es un triángulo de base 6 y altura 3."),
                Frase("*6 × 4 = 24*. Y el techo, ~6 × 3 ÷ 2 = 9~.", [Trazo.texto("24", 120, 334, 50, .amarillo), .texto("+", 171, 334, 44, en: 0.3), .texto("9", 214, 334, 50, .rosa, en: 0.5)].fijos, ve: "24 más 9."),
                Frase("Son *33 metros cuadrados*. Con eso calculas cuánta pintura comprar.", [.texto("= 33 m²", 171, 390, 46)], ve: "33 metros cuadrados."),
            ]),
            Paso(frases: [
                Frase("Si la figura es *regular*, córtala desde el centro.", juntar(Trazo.figura(hexa, .gis), hexa.enumerated().map { i, p in .seg(hexaC, p, .tenue, en: 1.5 + Double(i) * 0.1) }).fijos, ve: "Un hexágono regular partido desde el centro en 6 triángulos."),
                Frase("Salen *6 triángulos iguales*, con base de 4.", [Trazo.pinta([hexaC, hexa[0], hexa[1]], .amarillo), .texto("4", 171, 268, 34, .amarillo, en: 0.4)].fijos, ve: "Uno de los triángulos, pintado. Su base mide 4."),
                Frase("Su altura tiene nombre: ~apotema~. Va del centro a medio lado.", [.seg(hexaC, hexa[0].hacia(hexa[1], 0.5), .rosa, grosor: 7), .texto("apotema: 3.5", 171, 330, 42, .rosa, en: 0.5)], ve: "El apotema va del centro a la mitad de un lado. Mide 3.5."),
            ]),
            Paso(frases: [
                Frase("Un triángulo: 4 × 3.5 = 14, y la mitad es *7*.", [Trazo.texto("4 × 3.5 ÷ 2 = 7", 171, 110, 44, .amarillo)].fijos, ve: "4 por 3.5 entre 2 es igual a 7."),
                Frase("Son 6 iguales: 6 × 7 = ~42~.", [.texto("6 × 7 = 42", 171, 210, 56, .rosa)], ve: "6 por 7 es igual a 42."),
            ]),
            Paso(frases: [
                Frase("Atajo: junta las 6 bases de una vez. Es *toda la orilla*: 24.", juntar(Trazo.figura(hexaChico, .amarillo, grosor: 7), [.texto("6 × 4 = 24", 171, 206, 42, .amarillo, en: 1.6)]).fijos, ve: "La orilla del hexágono: 6 por 4 es igual a 24."),
                Frase("24 × 3.5 = 84, y la mitad, ~42~. ¡Lo mismo!", [Trazo.texto("24 × 3.5 ÷ 2 = 42", 171, 276, 38, .rosa)].fijos, ve: "24 por 3.5 entre 2 es igual a 42."),
                Frase("*Perímetro* por ~apotema~, entre 2.", [.texto("perímetro × apotema ÷ 2", 171, 356, 28)], ve: "Perímetro por apotema, entre 2."),
            ]),
            Paso(frases: [
                Frase("¿Cuál raya es *el apotema*? Tócala.", juntar(Trazo.figura(grandote, .gis), [.seg(granC, grandote[2], grosor: 6, en: 1.6), .seg(granC, grandote[4].hacia(grandote[5], 0.5), grosor: 6, en: 1.8), .bola(granC, r: 8, en: 2), .seg(grandote[0], grandote[1], grosor: 9, en: 2.1)]), ve: "Un hexágono. Una raya va del centro a un vértice, otra del centro a medio lado y otra es un lado."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(308, 200), (66, 140), (171, 328)], correcto: 1, marca: "sí", bien: "¡Eso! Del centro a la mitad de un lado.", casi: "Casi. Sale del centro y cae a 90° en un lado.")),
            Paso(voz: .estela, frases: [
                Frase("¿Y si parto la L de otra manera?", juntar(Trazo.figura(sala), [.seg(sala[3], Lugar(sala[3].x, sala[0].y), .rosa, grosor: 7, en: 1.5), .texto("¿así?", 171, 330, 46, .rosa, en: 1.8)]), ve: "La misma sala, partida con una raya parada."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Ahora son *3 × 6 = 18* y ~5 × 2 = 10~.", juntar(Trazo.figura(sala), [.seg(sala[3], Lugar(sala[3].x, sala[0].y), .gis, en: 1.5), .texto("18", 106, 170, 40, .amarillo, en: 1.8), .texto("10", 210, 222, 32, .rosa, en: 2)]).fijos, ve: "Un rectángulo de 18 y otro de 10."),
                Frase("18 + 10 = *28*. Córtala como quieras: *da lo mismo*.", [.texto("18 + 10 = 28", 171, 330, 54, .amarillo)], ve: "18 más 10 es igual a 28."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Pártela en dos, saca cada área y suma", tipo: .mira(eleChica, .escribir([Cuenta("Amarillo:", 20), Cuenta("Rosa:", 6), Cuenta("Toda:", 26)])),
                      guia: "Son dos rectángulos: base × altura cada uno.", casi: "Casi. Saca cada área por separado.", bien: "20 + 6 = 26. ¡Bien cortada!"),
            Ejercicio(instruccion: "¿Cuánta pintura lleva esta fachada?", tipo: .mira(fachada, .escribir([Cuenta("Pared:", 40, " m²"), Cuenta("Techo:", 12, " m²"), Cuenta("Toda:", 52, " m²")])),
                      guia: "La pared es un rectángulo; el techo, un triángulo.", casi: "Casi. En el triángulo no olvides el «entre 2».", bien: "40 + 12 = 52 metros cuadrados."),
            Ejercicio(instruccion: "¿Qué es el apotema?", tipo: .elegir(["Del centro a un vértice", "De un vértice a otro", "Del centro a medio lado"], correcta: 2),
                      guia: "Es la altura de los triángulos de adentro.", casi: "Casi. Cae a 90° sobre un lado.", bien: "Del centro a la mitad de un lado."),
            Ejercicio(instruccion: "Hexágono de lado 10 y apotema 8.7. ¿Su área?", tipo: .escribir([Cuenta("Perímetro:", 60, " cm"), Cuenta("60 × 8.7 =", 522), Cuenta("Entre 2:", 261, " cm²")]),
                      guia: "Un hexágono tiene 6 lados.", casi: "Casi. Perímetro × apotema ÷ 2, un paso a la vez.", bien: "261 centímetros cuadrados."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Pentágono de lado 6 y apotema 4. Su área: 6 × 4 ÷ 2 = 12.", dibujo: nil, error: "Midió un solo triángulo", otras: ["Le faltó dividir entre 2", "Confundió el apotema"],
                arregla: "¿Cuánto cubren los 5 triángulos?", .escribir([Cuenta("5 × 12 =", 60)]), guia: "Un pentágono se parte en 5 iguales.")),
                      guia: "¿Cuántos triángulos hay en un pentágono?", casi: "Casi. Esa cuenta es el área de un triángulo.", bien: "¡Listo! 5 triángulos de 12: 60."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(hexaApunte), [.pinta([Lugar(76, 69), hexaApunte[0], hexaApunte[1]], .amarillo), .seg(Lugar(76, 69), hexaApunte[0].hacia(hexaApunte[1], 0.5), .rosa, grosor: 5), .texto("orilla: 24", 240, 40, 25, .amarillo), .texto("apotema: 3.5", 240, 76, 25, .rosa), .texto("24 × 3.5 ÷ 2 = 42", 240, 116, 20)]),
            descripcion: "Un hexágono con un triángulo pintado y su apotema. Orilla de 24, apotema de 3.5: área de 42.",
            ideas: [.init(titulo: "Figura rara: pártela y suma.", detalle: "Una L son dos rectángulos"), .init(titulo: "Regular: perímetro × apotema ÷ 2.", detalle: "Son triángulos iguales desde el centro")],
            errorComun: "Olvidar que son varios triángulos, no uno."),
        sigue: "Sigue: ¡el círculo también se puede cortar!")

    // MARK: Dibujos

    private static let romboide = [Lugar(44, 220), Lugar(212, 220), Lugar(296, 108), Lugar(128, 108)]
    private static let pedazo = [Lugar(44, 220), Lugar(128, 220), Lugar(128, 108)], mudado = [Lugar(212, 220), Lugar(296, 220), Lugar(296, 108)]
    private static let grande = [Lugar(56, 270), Lugar(240, 270), Lugar(319, 165), Lugar(135, 165)]
    private static let banderin = [Lugar(40, 230), Lugar(200, 230), Lugar(110, 123)], volteado = [Lugar(110, 123), Lugar(270, 123), Lugar(200, 230)]
    private static let techo = [Lugar(66, 220), Lugar(276, 220), Lugar(196, 100), Lugar(106, 100)]
    private static let primero = [Lugar(28, 186), Lugar(203, 186), Lugar(145, 90), Lugar(70, 90)], segundo = [Lugar(203, 186), Lugar(278, 186), Lugar(320, 90), Lugar(145, 90)]
    private static let rombo = [Lugar(171, 250), Lugar(291, 160), Lugar(171, 70), Lugar(51, 160)]
    private static let cometa = [Lugar(171, 310), Lugar(249, 128), Lugar(171, 50), Lugar(93, 128)]
    /// Un rombo de lado 5 y altura 4.8 apoyado en un lado: sus diagonales miden 6 y 8.
    private static let acostado = [Lugar(66, 214), Lugar(206, 214), Lugar(245, 80), Lugar(105, 80)]
    private static let sala = [Lugar(67, 236), Lugar(275, 236), Lugar(275, 184), Lugar(145, 184), Lugar(145, 80), Lugar(67, 80)]
    private static let medidasSala: [Trazo] = [.texto("8", 171, 270, 32, en: 1.5), .texto("6", 42, 170, 32, en: 1.5), .texto("3", 106, 70, 32, en: 1.5), .texto("2", 298, 222, 32, en: 1.5)]
    private static let hexaC = Lugar(171, 136), hexa = Trazo.regular(6, hexaC, 108), hexaChico = Trazo.regular(6, Lugar(171, 96), 72)
    private static let granC = Lugar(171, 200), grandote = Trazo.regular(6, granC, 108), hexaApunte = Trazo.regular(6, Lugar(76, 69), 58)

    private static let romboideChico: Lamina = {
        let r = [Lugar(60, 112), Lugar(220, 112), Lugar(280, 42), Lugar(120, 42)]
        let letras: [Trazo] = [.seg(r[3], Lugar(120, 112), .rosa, grosor: 5), .cuadrito(Lugar(120, 112), 16, .rosa), .texto("7 m", 140, 140, 25, .amarillo), .texto("3 m", 150, 82, 24, .rosa), .texto("4 m", 60, 74, 24)]
        return Lamina(Trazo.figura(r) + letras, ve: "Un romboide. Su base mide 7 metros, su altura 3 metros y su lado inclinado 4 metros.")
    }()

    private static let eleChica: Lamina = {
        let letras: [Trazo] = [.texto("10", 167, 141, 24, .amarillo), .texto("2", 262, 108, 24, .amarillo), .texto("3", 111, 38, 24, .rosa), .texto("2", 70, 70, 24, .rosa)]
        return Lamina(Trazo.figura(Trazo.caja(87, 84, 160, 32), .amarillo) + Trazo.figura(Trazo.caja(87, 46, 48, 32), .rosa) + letras, ve: "Una L hecha de dos rectángulos. El amarillo mide 10 por 2 y el rosa, 3 por 2.")
    }()

    private static let fachada: Lamina = {
        let letras: [Trazo] = [.seg(Lugar(167, 8), Lugar(167, 48), .rosa, grosor: 3), .texto("8 m", 167, 143, 24, .amarillo), .texto("5 m", 250, 96, 24, .amarillo), .texto("3 m", 230, 34, 24, .rosa)]
        return Lamina(Trazo.figura(Trazo.caja(111, 52, 112, 68), .amarillo) + Trazo.figura([Lugar(111, 48), Lugar(223, 48), Lugar(167, 6)], .rosa) + letras, ve: "Una fachada. La pared mide 8 metros por 5 metros. El techo es un triángulo de 8 metros de base y 3 metros de altura.")
    }()

    /// Cuadernos apilados. Cada uno se corre un poco respecto al de abajo.
    private static func pila(x: Double, corre: Double, _ tinta: Trazo.Tinta = .amarillo, en inicio: Double = 0) -> [Trazo] {
        (0..<8).map { i in .pinta(Trazo.caja(x + Double(i) * corre, 204 - Double(i) * 19, 86, 16), tinta, en: inicio + Double(i) * 0.1) }
    }
}
