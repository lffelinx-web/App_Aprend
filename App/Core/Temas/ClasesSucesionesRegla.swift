import Foundation

// Sucesiones: primero hallar el extra y después escribir la regla completa.
extension Leccion {
    // MARK: El lugar 0

    static let elLugarCero = Leccion(
        titulo: "El truco del lugar 0",
        saludo: "¿Te acuerdas del extra? Hoy lo encuentras rapidísimo.",
        promesa: "Vas a sacar el extra de una lista con una sola resta.",
        idea: "El extra es lo que iría en el lugar 0.",
        pasos: [
            Paso(frases: [
                Frase("5, 8, 11 siempre tiene *2 más* que 3, 6, 9. Ese es su extra.", juntar(renglon("× 3", [3, 6, 9], y: 116, .amarillo), renglon("lista", [5, 8, 11], y: 266), (1...3).flatMap { i -> [Trazo] in
                    [.flecha(columna(i) - 14, 134, columna(i) - 14, 214, .rosa, en: 0.5 + Double(i) * 0.2), .texto("+2", columna(i) + 16, 184, 28, .rosa, en: 0.6 + Double(i) * 0.2)]
                }).fijos, ve: "Arriba, 3, 6 y 9. Abajo, la lista 5, 8 y 11. A cada uno se le suma 2."),
                Frase("Pero escribir ~otra lista~ para comparar es lento.", [.texto("¿más rápido?", 171, 366, 46, .rosa)], ve: "¿Más rápido?"),
            ]),
            Paso(frases: [
                Frase("Las dos listas empiezan en *el lugar 1*.", juntar(tablaDeDos, [.encerrar(x: columna(1), y: 92, .amarillo, en: 0.8)]).fijos, ve: "Una tabla: lugares 1, 2 y 3; por 3 da 3, 6 y 9; la lista es 5, 8 y 11."),
                Frase("Imagina que das un paso atrás: al ~lugar 0~.", [.texto("0", columna(0), 100, 40, .rosa), .texto("¿?", columna(0), 200, 44, .rosa, en: 0.3), .texto("¿?", columna(0), 300, 44, .rosa, en: 0.5)], ve: "Aparece el lugar 0, antes del 1, con dos signos de interrogación."),
            ]),
            Paso(frases: [
                Frase("Para avanzar sumas 3. Para ir atrás, *quitas 3*.", juntar(tablaDeDos, [.texto("0", columna(0), 100, 40, .rosa), .linea(regreso(222), .rosa, en: 0.5), .texto("- 3", 140, 250, 26, .rosa, en: 0.8), .linea(regreso(322), .rosa, en: 1), .texto("- 3", 140, 352, 26, .rosa, en: 1.3)]).fijos, ve: "Dos flechas van del lugar 1 al lugar 0: menos 3."),
                Frase("Arriba: 3 menos 3 es *0*.", [Trazo.texto("0", columna(0), 200, 48, .amarillo)].fijos, ve: "En el renglón de por 3, el lugar 0 tiene un 0."),
                Frase("En la lista: 5 menos 3 es ~2~. ¡Es el extra!", [.texto("2", columna(0), 300, 48, .rosa), .encerrar(x: columna(0), y: 284, .rosa, en: 0.4)], ve: "En la lista, el lugar 0 tiene un 2, encerrado."),
            ]),
            Paso(frases: [
                Frase("¿Por qué sale? En el lugar 0 multiplicas *0 por 3*: da 0.", [Trazo.texto("0 × 3 = 0", 171, 110, 60, .amarillo)].fijos, ve: "0 × 3 = 0."),
                Frase("Es como tener 0 columnas de fichas: no hay ninguna.", [Trazo.texto("0 columnas, 0 fichas", 171, 180, 34)].fijos, ve: "0 columnas, 0 fichas."),
                Frase("El × no pone nada. ~Lo único que queda es el extra~.", [.texto("0 + 2 = 2", 171, 300, 64, .rosa)], ve: "0 + 2 = 2."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("Pero la lista empieza en el 1. ¿Existe el lugar 0?", [.texto("0", 80, 170, 60, .rosa), .texto("1   2   3", 220, 170, 60, en: 0.3), .texto("¿existe?", 171, 290, 50, .rosa, en: 0.7)], ve: "El lugar 0 antes de 1, 2 y 3. ¿Existe?"),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("En la lista no está. *Solo lo imaginas* para hallar el extra.", juntar([.texto("lugar", 38, 128, 24), .texto("lista", 38, 226, 24)], (1...3).flatMap { i -> [Trazo] in [.texto("\(i)", columna(i), 130, 38), .texto("\([5, 8, 11][i - 1])", columna(i), 230, 48)] }, [.texto("0", columna(0), 130, 38, .tenue), .texto("2", columna(0), 230, 48, .tenue)]).fijos, ve: "La lista 5, 8 y 11 en los lugares 1, 2 y 3. El lugar 0 se ve clarito."),
                Frase("El primer lugar sigue siendo ~el 1~.", [.encerrar(x: columna(1), y: 116, .rosa, en: 0)], ve: "El lugar 1, encerrado."),
            ]),
            Paso(frases: [
                Frase("Otra lista: 9, 11, 13. ¿Cuánto aumenta? *2*.", juntar(trio(9, 11, 13, y: 110), saltitos("+ 2", y: 126)).fijos, ve: "9, 11 y 13. Aumenta de 2 en 2."),
                Frase("Un paso atrás: 9 menos 2. ~El extra es 7~.", [Trazo.texto("9 - 2 = 7", 171, 260, 58, .rosa)].fijos, ve: "9 − 2 = 7."),
                Frase("Compruébalo: 1 × 2 es 2, y *2 más 7 son 9*. ¡Sí!", [.texto("1 × 2 + 7 = 9", 171, 350, 50, .amarillo)], ve: "1 × 2 + 7 = 9."),
            ]),
            Paso(frases: [
                Frase("¿Y 4, 8, 12? Aumenta 4, y *4 menos 4 es 0*.", juntar(trio(4, 8, 12, y: 110), saltitos("+ 4", y: 126), [.texto("4 - 4 = 0", 171, 260, 58, .amarillo, en: 1)]).fijos, ve: "4, 8 y 12. Aumenta de 4 en 4. 4 − 4 = 0."),
                Frase("El extra es 0: esa lista es ~puro ×~, sin nada que sumar.", [.texto("lugar × 4", 171, 350, 50, .rosa)], ve: "Lugar × 4."),
            ]),
            Paso(frases: [
                Frase("En *7, 10, 13*, ¿cuál es el extra? Tócalo.", juntar([.texto("7   10   13", 171, 78, 54, .amarillo)], Trazo.opciones(["3", "4", "7"])), ve: "7, 10 y 13. Las opciones son 3, 4 y 7."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(90, 154), (90, 244), (90, 334)], correcto: 1, marca: "sí", bien: "¡Eso! Aumenta 3, y 7 menos 3 son 4.", casi: "Casi. Mira cuánto aumenta y quítaselo al 7."), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Halla el extra de 6, 8, 10", tipo: .escribir([Cuenta("Aumenta de", 2), Cuenta("Un paso atrás: 6 − 2 =", 4)]),
                      guia: "Primero mira cuánto aumenta de un número a otro.", casi: "Casi. Del 6 al 8 aumenta. Eso se lo quitas al 6.", bien: "El extra es 4: es lo que iría en el lugar 0."),
            Ejercicio(instruccion: "¿Cuál es el extra de 12, 17, 22?", tipo: .elegir(["5", "12", "7"], correcta: 2),
                      guia: "Da un paso atrás desde el 12.", casi: "Casi. Aumenta 5: quítaselo al primero.", bien: "12 − 5 = 7."),
            Ejercicio(instruccion: "Halla el extra de cada lista", tipo: .escribir([Cuenta("5, 9, 13:", 1), Cuenta("8, 11, 14:", 5), Cuenta("10, 20, 30:", 0)]),
                      guia: "El primero menos lo que aumenta.", casi: "Casi. Mira cuánto aumenta esta lista y réstalo del primero.", bien: "5 − 4 = 1, 8 − 3 = 5 y 10 − 10 = 0."),
            Ejercicio(instruccion: "¿Cuál lista no lleva extra?", tipo: .elegir(["6, 12, 18", "6, 10, 14", "6, 8, 10"], correcta: 0),
                      guia: "En su lugar 0 iría un 0.", casi: "Casi. Quítale al 6 lo que aumenta: debe quedar 0.", bien: "6 − 6 = 0: es puro lugar × 6."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "En 7, 12, 17 el extra es 7, porque empieza en 7.", dibujo: nil, error: "No le quitó lo que aumenta", otras: ["Sumó en vez de restar", "Se saltó el lugar 2"],
                arregla: "Halla el extra de 7, 12, 17", .escribir([Cuenta("Aumenta de", 5), Cuenta("7 − 5 =", 2)]), guia: "Primero mira cuánto aumenta.")),
                      guia: "El 7 está en el lugar 1, no en el 0.", casi: "Casi. Fíjate qué le faltó hacer con el 7.", bien: "¡Listo! El primero es 7, pero el extra es 2."),
        ],
        apunte: Apunte(
            trazos: juntar([.texto("lugar", 36, 48, 22), .texto("lista", 36, 100, 22), .texto("0", 84, 48, 30, .rosa), .texto("2", 84, 102, 36, .rosa)], (1...3).flatMap { i -> [Trazo] in [.texto("\(i)", 84 + Double(i) * 42, 48, 30), .texto("\([5, 8, 11][i - 1])", 84 + Double(i) * 42, 102, 36)] }, [.texto("5 - 3 = 2", 284, 84, 23, .rosa)]),
            descripcion: "La lista 5, 8, 11 en los lugares 1, 2 y 3. En el lugar 0 iría un 2, porque 5 − 3 = 2.",
            ideas: [.init(titulo: "Extra: el primero menos lo que aumenta.", detalle: "En 5, 8, 11: 5 − 3 = 2"), .init(titulo: "Es lo que iría en el lugar 0.", detalle: "Ahí el × da 0 y solo queda el extra")],
            errorComun: "Creer que el extra es el primer número."),
        sigue: "Sigue: escribir la regla completa.")

    // MARK: La regla completa

    static let laRegla = Leccion(
        titulo: "Encuentra la regla",
        saludo: "¿Te acuerdas de las 20 mesas de Estela? ¡Hoy sale!",
        promesa: "Vas a escribir la regla de una lista en cuatro pasos.",
        idea: "Lo que aumenta multiplica, y el extra se suma.",
        pasos: [
            Paso(frases: [
                Frase("Con las mesas caben *4, 6, 8, 10…* personas. ¿Y con 20 mesas?", juntar(mesas, [.texto("20 mesas: ¿?", 171, 260, 52, .amarillo, en: 0.9)]).fijos, ve: "Con 1, 2, 3 y 4 mesas caben 4, 6, 8 y 10. ¿Y con 20?"),
                Frase("Con una regla llegas ~directo~, sin escribir los 20.", [.texto("1  2  3  4  5  6  7…", 171, 350, 38, .rosa), .linea("M50 354L292 330", grosor: 5, en: 0.6, dura: 0.3)], ve: "La lista de lugares, tachada."),
            ]),
            Paso(frases: [
                Frase("Paso 1: ¿cuánto aumenta? *De 2 en 2*.", juntar(mesas, saltosDeMesas).fijos, ve: "Entre 4, 6, 8 y 10, + 2."),
                Frase("Lo que aumenta, multiplica: *lugar × 2*.", [.texto("lugar × 2", 171, 330, 62, .amarillo)], ve: "Lugar × 2."),
            ]),
            Paso(frases: [
                Frase("Paso 2: ¿qué iría en el lugar 0? *4 menos 2, 2*.", juntar([.texto("mesas", 40, 58, 24), .texto("sillas", 40, 118, 24)], zip([4, 6, 8], 1...).flatMap { n, i -> [Trazo] in [.texto("\(i)", columna(i), 60, 32), .texto("\(n)", columna(i), 122, 44)] },
                    [.texto("0", columna(0), 60, 32, .rosa, en: 0.4), .linea(regreso(140), .rosa, en: 0.7), .texto("- 2", 140, 170, 26, .rosa, en: 0.9), .texto("2", columna(0), 122, 44, .rosa, en: 1.2), .texto("4 - 2 = 2", 240, 190, 36, .rosa, en: 1.3)]).fijos, ve: "La tabla de las mesas con el lugar 0. Del 4 hacia atrás, menos 2: iría un 2."),
                Frase("Ese es el extra. Son ~las 2 sillas de las puntas~.", Trazo.mesas(3, x: 60, y: 270, lado: 44, puntas: .rosa).fijos, ve: "Tres mesas juntas con dos sillas en las puntas, en rosa."),
                Frase("Hay 2 puntas con pocas mesas o con muchas: ~se suma 2~.", [.texto("+ 2", 280, 312, 62, .rosa)], ve: "+ 2."),
            ]),
            Paso(frases: [
                Frase("Paso 3: junta las dos partes. *Esa es la regla*.", [Trazo.texto("lugar × 2", 130, 130, 56, .amarillo), .texto("+ 2", 286, 130, 56, .rosa, en: 0.5)].fijos, ve: "Lugar × 2 + 2."),
                Frase("Al usarla, ~primero el ×~ y después el extra.", [.texto("20 × 2 + 2", 171, 250, 54), .subraya(62, 204, y: 264, en: 0.4), .texto("primero", 132, 306, 32, .amarillo, en: 0.6)], ve: "En 20 × 2 + 2, la parte 20 × 2 está subrayada: va primero."),
            ]),
            Paso(frases: [
                Frase("Paso 4: compruébala. En el lugar 1 debe dar *4*. ¡Sí!", [Trazo.texto("1 × 2 + 2 = 4", 171, 100, 52, .amarillo)].fijos, ve: "1 × 2 + 2 = 4."),
                Frase("En el lugar 2 debe dar *6*. ¡También!", [Trazo.texto("2 × 2 + 2 = 6", 171, 180, 52, .amarillo)].fijos, ve: "2 × 2 + 2 = 6."),
                Frase("¿Y 20 mesas? 40 más 2: ~caben 42~. ¡Ya salió, Estela!", [.texto("20 × 2 + 2 = 42", 171, 300, 46, .rosa)], ve: "20 × 2 + 2 = 42."),
            ], cara: .sorpresa),
            Paso(frases: [
                Frase("Otra: 8, 11, 14. Aumenta 3: *lugar × 3*.", juntar(trio(8, 11, 14, y: 76), saltitos("+ 3", y: 90), [.texto("lugar × 3", 130, 206, 50, .amarillo, en: 1)]).fijos, ve: "8, 11 y 14. Lugar × 3."),
                Frase("En el lugar 0: 8 menos 3, 5. ~Se suma 5~.", [Trazo.texto("8 - 3 = 5", 171, 260, 36, .rosa), .texto("+ 5", 280, 206, 50, .rosa, en: 0.5)].fijos, ve: "8 − 3 = 5. Lugar × 3 + 5."),
                Frase("Compruébala: lugar 1, *8*; lugar 2, *11*. ¡Sí sirve!", [.texto("1 × 3 + 5 = 8", 171, 326, 40), .texto("2 × 3 + 5 = 11", 171, 382, 40, en: 0.5)], ve: "1 × 3 + 5 = 8. 2 × 3 + 5 = 11."),
            ]),
            Paso(voz: .estela, frases: [
                Frase("En las mesas sumamos 2. ¿Siempre se suma 2?", [.texto("+ 2", 171, 180, 96, .rosa), .texto("¿siempre?", 171, 290, 60, en: 0.6)], ve: "+ 2. ¿Siempre?"),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No: *lo que multiplica* y ~lo que se suma~ cambian.", juntar(resumen("4, 6, 8", "× 2", "+ 2", y: 90, en: 0), resumen("8, 11, 14", "× 3", "+ 5", y: 170, en: 0.7), resumen("5, 9, 13", "× 4", "+ 1", y: 250, en: 1.4)).fijos, ve: "Tres listas con su regla. 4, 6, 8: × 2 + 2. 8, 11, 14: × 3 + 5. 5, 9, 13: × 4 + 1."),
                Frase("Cada lista tiene ~su propia regla~. Por eso haces los pasos.", [.texto("cada una, la suya", 171, 350, 40, .rosa)], ve: "Cada una, la suya."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es la regla de *6, 11, 16*? Tócala.", juntar(
                    [.texto("6   11   16", 171, 78, 52, .amarillo)],
                    zip(["× 5 + 6", "× 6 + 5", "× 5 + 1"], 0...).map { .texto($0, 130, 180 + Double($1) * 84, 46, en: 0.5 + Double($1) * 0.2) }), ve: "6, 11 y 16. Abajo, tres reglas: × 5 + 6, × 6 + 5 y × 5 + 1."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(280, 164), (280, 248), (280, 332)], correcto: 2, marca: "sí",
                              bien: "¡Eso! Aumenta 5, y 6 menos 5 es 1.", casi: "Casi. ¿Cuánto aumenta? ¿Y qué iría en el lugar 0?"), boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Saca la regla de 7, 10, 13, 16 paso a paso", tipo: .escribir([Cuenta("Aumenta de", 3), Cuenta("Lugar 0: 7 − 3 =", 4), Cuenta("Lugar 1: 1 × 3 + 4 =", 7)]),
                      guia: "Paso 1: ¿cuánto aumenta de un número a otro?", casi: "Casi. Hazlo con calma: primero el × y después el +.", bien: "Lugar × 3 + 4. En el lugar 1 da 7: ¡sí es!"),
            Ejercicio(instruccion: "Ahora arma esa regla: 7, 10, 13, 16", tipo: .regla(Regla(por: 3, mas: 4)),
                      guia: "¿Cuánto aumenta? ¿Qué iría en el lugar 0?", casi: "Casi. Compara tu lista con la que buscas.", bien: "Va de 3 en 3, y en el lugar 0 iría un 4."),
            Ejercicio(instruccion: "Arma la regla de 9, 11, 13, 15", tipo: .regla(Regla(por: 2, mas: 7)),
                      guia: "Son los mismos pasos, ahora tú.", casi: "Casi. En el lugar 0 iría 9 menos lo que aumenta.", bien: "Va de 2 en 2, y en el lugar 0 iría un 7."),
            Ejercicio(instruccion: "¿Cuál es la regla de 5, 10, 15, 20?", tipo: .elegir(["Lugar × 5 + 2", "Lugar × 5 + 5", "Lugar × 5"], correcta: 2),
                      guia: "¿Qué iría en el lugar 0? 5 menos 5.", casi: "Casi. Prueba tu regla con el lugar 1: debe dar 5.", bien: "En el lugar 0 iría un 0: no se suma nada."),
            Ejercicio(instruccion: "Llega al lugar 100 de 5, 9, 13, 17…", tipo: .escribir([Cuenta("Aumenta de", 4), Cuenta("El extra:", 1), Cuenta("Lugar 100:", 401)]),
                      guia: "Con los dos primeros armas la regla.", casi: "Casi. La regla es lugar × 4 + 1.", bien: "¡Listo! 400 + 1 = 401, sin escribir la lista."),
        ],
        apunte: Apunte(
            trazos: [.texto("4, 6, 8, 10", 167, 40, 36), .texto("¿cuánto aumenta?", 124, 84, 26, .amarillo), .texto("× 2", 288, 84, 34, .amarillo), .texto("¿qué va en el lugar 0?", 124, 124, 24, .rosa), .texto("+ 2", 288, 124, 34, .rosa)],
            descripcion: "4, 6, 8 y 10. ¿Cuánto aumenta? × 2. ¿Qué va en el lugar 0? + 2.",
            ideas: [.init(titulo: "Lo que aumenta multiplica; el extra se suma.", detalle: "4, 6, 8: lugar × 2 + 2"), .init(titulo: "Compruébala con los lugares 1 y 2.", detalle: "1 × 2 + 2 = 4, y 2 × 2 + 2 = 6")],
            errorComun: "Usar la misma regla en todas las listas."),
        sigue: "Sigue: sacar la regla de un dibujo.")

    // MARK: Dibujos

    /// Dónde va cada lugar en la tabla: el 0, a la izquierda del 1.
    private static func columna(_ lugar: Int) -> Double { 108 + Double(lugar) * 60 }

    private static func renglon(_ nombre: String, _ n: [Int], y: Double, _ tinta: Trazo.Tinta = .gis) -> [Trazo] {
        [.texto(nombre, 36, y - 6, 24, tinta)] + n.enumerated().map { i, k in .texto("\(k)", columna(i + 1), y, 48, tinta, en: 0.1 + Double(i) * 0.1) }
    }

    /// Los lugares, la lista de × 3 y la lista que se busca.
    private static let tablaDeDos: [Trazo] = juntar([.texto("lugar", 38, 98, 24)], (1...3).map { .texto("\($0)", columna($0), 100, 40) }, renglon("× 3", [3, 6, 9], y: 200, .amarillo), renglon("lista", [5, 8, 11], y: 300))

    /// Una flecha que regresa del lugar 1 al 0.
    private static func regreso(_ y: Double) -> String { "M166 \(y - 8)Q138 \(y + 14) 112 \(y - 6)M112 \(y - 6)l3 15M112 \(y - 6)l15 1" }

    private static func trio(_ a: Int, _ b: Int, _ c: Int, y: Double) -> [Trazo] { [a, b, c].enumerated().map { i, k in .texto("\(k)", 75 + Double(i) * 96, y, 58, en: Double(i) * 0.15) } }

    private static func saltitos(_ t: String, y: Double) -> [Trazo] {
        (0..<2).flatMap { i -> [Trazo] in
            let x = 83 + Double(i) * 96
            return [.linea("M\(x) \(y)Q\(x + 40) \(y + 34) \(x + 80) \(y)", .amarillo, en: 0.5 + Double(i) * 0.2, dura: 0.3), .texto(t, x + 40, y + 48, 30, .amarillo, en: 0.6 + Double(i) * 0.2)]
        }
    }

    /// Las mesas de la fiesta: lugar arriba y sillas abajo.
    private static let mesas: [Trazo] = juntar([.texto("mesas", 48, 100, 26), .texto("sillas", 48, 172, 26)], zip([4, 6, 8, 10], 1...).flatMap { n, i -> [Trazo] in [.texto("\(i)", 56 + Double(i) * 60, 100, 34), .texto("\(n)", 56 + Double(i) * 60, 176, 46, en: 0.3)] })

    private static let saltosDeMesas: [Trazo] = (0..<3).flatMap { i -> [Trazo] in
        let x = 121 + Double(i) * 60
        return [.linea("M\(x) 190Q\(x + 26) 216 \(x + 50) 190", .amarillo, en: 0.5 + Double(i) * 0.2, dura: 0.3), .texto("+ 2", x + 26, 238, 28, .amarillo, en: 0.6 + Double(i) * 0.2)]
    }

    /// Una lista con su regla en un renglón.
    private static func resumen(_ lista: String, _ por: String, _ mas: String, y: Double, en inicio: Double) -> [Trazo] {
        [.texto(lista, 88, y, 36, en: inicio), .flecha(170, y - 11, 196, y - 11, .gis, en: inicio + 0.2), .texto(por, 242, y, 42, .amarillo, en: inicio + 0.4), .texto(mas, 304, y, 42, .rosa, en: inicio + 0.6)]
    }
}
