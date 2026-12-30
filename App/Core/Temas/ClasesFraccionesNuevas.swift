import Foundation

// Fracciones y decimales: comparar cualquier par y los números que hay en medio.
extension Leccion {
    static let comparaCualquiera = Leccion(
        titulo: "Compara cualquier par",
        saludo: "¿2/3 o 3/4 de pizza? Hoy vas a saber cuál conviene.",
        promesa: "Vas a comparar fracciones aunque cambien los dos números.",
        idea: "Haz que abajo quede el mismo número.",
        pasos: [
            Paso(frases: [
                Frase("Si abajo es igual, *los pedazos miden lo mismo*.", juntar(
                    Trazo.barra(x: 24, y: 60, ancho: 240, alto: 60, partes: 5, llenas: 4), [.texto("4/5", 304, 102, 36, .amarillo, en: 0.9)],
                    Trazo.barra(x: 24, y: 160, ancho: 240, alto: 60, partes: 5, llenas: 2, .rosa, en: 1.1), [.texto("2/5", 304, 202, 36, .rosa, en: 1.9)]).fijos, ve: "Dos barras partidas en 5: una con 4 partes y otra con 2."),
                Frase("Gana el que tiene más: ~4/5 le gana a 2/5~.", [.texto("4/5 > 2/5", 171, 330, 66, .rosa)], ve: "4/5 es mayor que 2/5."),
            ]),
            Paso(frases: [
                Frase("¿Y *2/3* contra ~3/4~? Los pedazos son distintos.", juntar(
                    Trazo.barra(x: 24, y: 60, ancho: 240, alto: 60, partes: 3, llenas: 2), [.texto("2/3", 304, 102, 36, .amarillo, en: 0.9)],
                    Trazo.barra(x: 24, y: 160, ancho: 240, alto: 60, partes: 4, llenas: 3, .rosa, en: 1.1), [.texto("3/4", 304, 202, 36, .rosa, en: 1.9)]).fijos, ve: "Una barra en 3 con 2 partes y otra en 4 con 3 partes."),
                Frase("Hay que cortarlos *del mismo tamaño*.", [.texto("¿en cuántos?", 171, 330, 50, .amarillo)], ve: "¿En cuántos?"),
            ]),
            Paso(frases: [
                Frase("Corto cada tercio *en 4*. Salen 3 × 4 = 12 pedazos.", juntar(cuadro(x: 26, 3, llenas: 2, .amarillo, cortes: 4), [.texto("3 × 4 = 12", 91, 240, 30, .amarillo, en: 1.6)], Trazo.fraccion(8, 12, x: 91, y: 320, 48, .amarillo, en: 1.8)).fijos, ve: "Un cuadro en 3 columnas, con 2 pintadas. Se corta en 4 renglones: 8 de 12 pedazos."),
                Frase("Y cada cuarto ~en 3~: 4 × 3, ¡también 12!", juntar(cuadro(x: 186, 4, llenas: 3, .rosa, cortes: 3), [.texto("4 × 3 = 12", 251, 240, 30, .rosa, en: 1.6)], Trazo.fraccion(9, 12, x: 251, y: 320, 48, .rosa, en: 1.8)), ve: "Otro cuadro en 4 columnas, con 3 pintadas. Se corta en 3 renglones: 9 de 12 pedazos."),
            ]),
            Paso(frases: [
                Frase("Sin dibujar: 2/3 va ~por 4~, arriba y abajo.", juntar(Trazo.fraccion(2, 3, x: 64, y: 110, 56, .amarillo), [.texto("× 4", 142, 98, 38, .rosa, en: 0.6), .texto("× 4", 142, 156, 38, .rosa, en: 0.8), .texto("=", 200, 124, 36, en: 1)], Trazo.fraccion(8, 12, x: 268, y: 110, 56, .amarillo, en: 1.2)).fijos, ve: "2/3, por 4 arriba y por 4 abajo, es 8/12."),
                Frase("Y 3/4 va *por 3*, arriba y abajo.", juntar(Trazo.fraccion(3, 4, x: 64, y: 290, 56, .rosa), [.texto("× 3", 142, 278, 38, .amarillo, en: 0.6), .texto("× 3", 142, 336, 38, .amarillo, en: 0.8), .texto("=", 200, 304, 36, en: 1)], Trazo.fraccion(9, 12, x: 268, y: 290, 56, .rosa, en: 1.2)).fijos, ve: "3/4, por 3 arriba y por 3 abajo, es 9/12."),
                Frase("El truco: multiplica por *el número de abajo de la otra*.", [.linea("M88 322Q96 226 136 180", .rosa, grosor: 4), .linea("M118 184L138 177L137 198", .rosa, grosor: 4, en: 0.7, dura: 0.2), .linea("M92 150Q130 190 136 234", .amarillo, grosor: 4, en: 1), .linea("M123 226L137 238L147 223", .amarillo, grosor: 4, en: 1.7, dura: 0.2)], ve: "Una flecha va del 4 de abajo al por 4 de la otra fracción. Otra flecha va del 3 de abajo al por 3."),
            ]),
            Paso(frases: [
                Frase("Ahora sí, pedazos iguales: *8* contra ~9~.", juntar(
                    Trazo.barra(x: 24, y: 60, ancho: 230, alto: 60, partes: 12, llenas: 8), [.texto("8/12", 300, 102, 32, .amarillo, en: 0.9)],
                    Trazo.barra(x: 24, y: 160, ancho: 230, alto: 60, partes: 12, llenas: 9, .rosa, en: 1.1), [.texto("9/12", 300, 202, 32, .rosa, en: 1.9)]).fijos, ve: "Dos barras en 12: una con 8 partes y otra con 9."),
                Frase("Por un pedacito, ~gana 3/4~.", [.texto("2/3 < 3/4", 171, 330, 66, .rosa)], ve: "2/3 es menor que 3/4."),
            ]),
            Paso(frases: [
                Frase("El truco siempre sirve: 1/2 y 3/4 quedan *en octavos*.", juntar(Trazo.fraccion(1, 2, x: 40, y: 110, 50), [.texto("=", 82, 122, 34)], Trazo.fraccion(4, 8, x: 124, y: 110, 50, .amarillo, en: 0.3), Trazo.fraccion(3, 4, x: 216, y: 110, 50, en: 0.8), [.texto("=", 258, 122, 34, en: 0.8)], Trazo.fraccion(6, 8, x: 300, y: 110, 50, .amarillo, en: 1.1)), ve: "1/2 es 4/8 y 3/4 es 6/8."),
                Frase("Pero si ves que ~con cuartos alcanza~, también se vale.", juntar(Trazo.fraccion(1, 2, x: 40, y: 280, 50), [.texto("=", 82, 292, 34)], Trazo.fraccion(2, 4, x: 124, y: 280, 50, .rosa, en: 0.3), Trazo.fraccion(3, 4, x: 258, y: 280, 50, .rosa, en: 0.8)), ve: "1/2 es 2/4, y 3/4 ya está en cuartos."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es mayor, *1/2 o 2/5*? Usa el truco y tócala.", juntar(Trazo.fraccion(1, 2, x: 110, y: 110, 60), Trazo.fraccion(2, 5, x: 110, y: 230, 60, .gis, en: 0.4), [.texto("iguales", 110, 356, 42, en: 0.8)]), ve: "1/2, 2/5 e iguales, con un lugar para tocar en cada una."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(250, 116), (250, 236), (250, 344)], correcto: 0, marca: "sí",
                              bien: "¡Eso! 1/2 son 5/10, y 2/5 son 4/10.", casi: "Casi. 1/2 por 5 es 5/10. ¿Y 2/5 por 2?")),
            Paso(voz: .estela, frases: [
                Frase("A 2/3 le falta un pedazo y a 3/4 también. ¿No empatan?", juntar(Trazo.barra(x: 41, y: 90, ancho: 260, alto: 60, partes: 3, llenas: 2), Trazo.barra(x: 41, y: 200, ancho: 260, alto: 60, partes: 4, llenas: 3, .rosa, en: 0.9)), ve: "Dos barras. A cada una le falta un pedazo."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("Les falta uno, pero *de distinto tamaño*: 1/3 y 1/4.", juntar(
                    Trazo.barra(x: 41, y: 60, ancho: 260, alto: 60, partes: 3, llenas: 2), [.texto("1/3", 258, 102, 34, en: 0.9)],
                    Trazo.barra(x: 41, y: 160, ancho: 260, alto: 60, partes: 4, llenas: 3, .rosa, en: 0.4), [.texto("1/4", 269, 202, 32, en: 1.3)]).fijos, ve: "A la primera barra le falta 1/3 y a la segunda, 1/4."),
                Frase("A 3/4 le falta ~el más chico~. Por eso va más adelante.", [.texto("gana 3/4", 171, 330, 66, .rosa)], ve: "Gana 3/4."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "Mismo tamaño: ¿qué signo va?", tipo: .comparar([Par(.init(3, entre: 5), .init(4, entre: 5)), Par(.init(5, entre: 8), .init(3, entre: 8)), Par(.init(1, entre: 4), .init(3, entre: 4))]),
                      guia: "Abajo son iguales: compara los de arriba.", casi: "Casi. Con pedazos iguales, gana quien tiene más.", bien: "Mismo tamaño: gana el que tiene más."),
            Ejercicio(instruccion: "Comparas 2/3 y 4/5. ¿Por cuánto va cada una?", tipo: .escribir([Cuenta("A 2/3 le toca el", 5), Cuenta("A 4/5 le toca el", 3)]),
                      guia: "Por el número de abajo de la otra.", casi: "Casi. Mira el número de abajo de la otra fracción.", bien: "2/3 va por 5 y 4/5 va por 3."),
            Ejercicio(instruccion: "Escribe 2/3 y 4/5 con 15 abajo", tipo: .escribir([Cuenta("2/3 =", 10, "/15"), Cuenta("4/5 =", 12, "/15")]),
                      guia: "2/3 va por 5 y 4/5 va por 3, arriba y abajo.", casi: "Casi. Multiplica arriba por lo mismo que abajo.", bien: "10 contra 12: gana 4/5."),
            Ejercicio(instruccion: "¿Qué signo va en medio?", tipo: .comparar([Par(.init(2, entre: 3), .init(3, entre: 4)), Par(.init(1, entre: 2), .init(2, entre: 5)), Par(.init(3, entre: 5), .init(2, entre: 3))]),
                      guia: "Multiplica cada una por el número de abajo de la otra.", casi: "Casi. A cada una le toca el número de abajo de la otra.", bien: "8/12 y 9/12; 5/10 y 4/10; 9/15 y 10/15."),
            Ejercicio(instruccion: "Ordénalas de menor a mayor", tipo: .ordenar([.init(3, entre: 4), .init(1, entre: 2), .init(2, entre: 3), .init(1, entre: 4)]),
                      guia: "Pásalas todas a doceavos: que abajo quede 12.", casi: "Casi. Son 9, 6, 8 y 3 doceavos.", bien: "¡Listo! 1/4, 1/2, 2/3 y 3/4."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.fraccion(2, 3, x: 40, y: 66, 38, .amarillo), [.texto("=", 78, 76, 30)], Trazo.fraccion(8, 12, x: 122, y: 66, 38, .amarillo), [.texto("<", 167, 78, 38)], Trazo.fraccion(9, 12, x: 212, y: 66, 38, .rosa), [.texto("=", 256, 76, 30)], Trazo.fraccion(3, 4, x: 294, y: 66, 38, .rosa)),
            descripcion: "2/3 = 8/12, que es menor que 9/12 = 3/4.",
            ideas: [.init(titulo: "Cada una, por el número de abajo de la otra.", detalle: "Arriba y abajo: 2/3 por 4 y 3/4 por 3"), .init(titulo: "Con pedazos iguales, compara arriba.", detalle: "8 < 9, entonces 2/3 < 3/4")],
            errorComun: "Creer que empatan porque a las dos les falta un pedazo."),
        sigue: "Sigue: ¿y si te comes más de un entero?")

    /// Una figura en columnas que después se corta en renglones: así se ve de dónde salen los pedazos nuevos.
    private static func cuadro(x: Double, _ columnas: Int, llenas: Int, _ tinta: Trazo.Tinta, cortes: Int) -> [Trazo] {
        let y = 66.0, lado = 130.0
        let renglones = (1..<cortes).map { "M\(x - 5) \(Int(y + lado * Double($0) / Double(cortes)))h\(lado + 10)" }.joined()
        return Trazo.barra(x: x, y: y, ancho: lado, alto: lado, partes: columnas, llenas: llenas, tinta) + [.linea(renglones, grosor: 3.5, en: 1.1, dura: 0.5)]
    }

    static let siempreHayOtro = Leccion(
        titulo: "Siempre hay otro en medio",
        saludo: "¿Qué número sigue del 0.3? ¡Pregunta con trampa!",
        promesa: "Vas a encontrar números en medio de otros, y abajo del cero.",
        idea: "Entre dos números siempre cabe otro.",
        pasos: [
            Paso(frases: [
                Frase("Entre *0.3 y 0.4* parece que no hay nada.", linea("0.3", "0.4", y: 130).fijos, ve: "Una recta con 0.3 y 0.4 en las orillas."),
                Frase("Pero son 0.30 y 0.40. ¡Caben ~31, 32, 33…~ centésimos!", juntar(rayitas(y: 130), [.texto("0.35", 171, 96, 38, .rosa, en: 0.6)]), ve: "Nueve rayitas en medio. La de la mitad es 0.35."),
            ]),
            Paso(frases: [
                Frase("¿Y entre *0.35 y 0.36*? Otra vez agrego un lugar.", linea("0.350", "0.360", y: 130).fijos, ve: "Una recta con 0.350 y 0.360 en las orillas."),
                Frase("Ahí está ~el 0.355~. ¡Y así nunca se acaba!", juntar(rayitas(y: 130), [.texto("0.355", 171, 96, 38, .rosa, en: 0.6)]), ve: "Nueve rayitas en medio. La de la mitad es 0.355."),
            ]),
            Paso(frases: [
                Frase("Con fracciones pasa igual. Entre *1/4 y 1/2*…", juntar([.linea("M41 180H301", en: 0), .linea("M61 168v24M281 168v24", en: 0.3)], Trazo.fraccion(1, 4, x: 61, y: 110, 44, .amarillo, en: 0.4), Trazo.fraccion(1, 2, x: 281, y: 110, 44, .amarillo, en: 0.6)).fijos, ve: "Una recta con 1/4 y 1/2 en las orillas."),
                Frase("…que son 2/8 y 4/8, ~está 3/8~.", juntar([.linea("M171 168v24", .rosa, grosor: 6)], Trazo.fraccion(3, 8, x: 171, y: 110, 44, .rosa, en: 0.3), [.texto("2/8   3/8   4/8", 171, 270, 50, .rosa, en: 0.8)]), ve: "En medio, 3/8. 2/8, 3/8 y 4/8."),
            ]),
            Paso(frases: [
                Frase("Abajo del cero también. El *−0.5* está entre 0 y −1.", juntar(Trazo.recta(x: 110, cero: 60, paso: 140, -2...0).fijos, [.linea("M96 130h28", .amarillo, grosor: 7, en: 1), .texto("-0.5", 190, 142, 46, .amarillo, en: 1.2)]), ve: "En la recta, −0.5 a la mitad entre 0 y −1."),
                Frase("Y −3/4 es −0.75: ~queda más abajo~.", [.linea("M96 165h28", .rosa, grosor: 7), .texto("-0.75", 198, 184, 46, .rosa, en: 0.3)], ve: "−0.75, un poco más abajo."),
            ]),
            Paso(frases: [
                Frase("¿Dónde va el *−1.5*? Toca el lugar.", juntar(Trazo.recta(x: 130, cero: 44, paso: 112, -3...0), [.texto("-1.5", 250, 210, 72, .amarillo, en: 1)]), ve: "Una recta con 0, −1, −2 y −3, y tres lugares para tocar en medio."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(130, 100), (130, 212), (130, 324)], correcto: 1, marca: "sí",
                              bien: "¡Eso! A la mitad entre −1 y −2.", casi: "Casi. Baja al −1 y luego medio lugar más.")),
            Paso(voz: .estela, frases: [
                Frase("Después del 3 sigue el 4. En medio no hay nadie, ¿no?", [.texto("3", 90, 220, 96), .flecha(140, 188, 200, 188, .gis, en: 0.4), .texto("4", 252, 220, 96, en: 0.7)], ve: "3, una flecha y 4."),
            ], cara: .piensa, pose: .barbilla, boton: "Vamos a ver"),
            Paso(frases: [
                Frase("No hay otro *entero*. Pero hay muchísimos más.", juntar(linea("3", "4", y: 130), rayitas(y: 130), [.texto("3.5", 171, 96, 40, .amarillo, en: 0.9)]).fijos, ve: "Una recta del 3 al 4 con rayitas en medio. 3.5 a la mitad."),
                Frase("3.1, 3.14, 3 y medio… ~¡no se pueden contar!~", [.texto("3.1  3.14  3.141…", 171, 300, 38, .rosa)], ve: "3.1, 3.14, 3.141 y así."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuál está entre 0.6 y 0.7?", tipo: .elegir(["0.75", "0.65", "0.5"], correcta: 1),
                      guia: "Son 0.60 y 0.70.", casi: "Casi. Tiene que ser más que 60 y menos que 70 centésimos.", bien: "65 centésimos: justo en medio."),
            Ejercicio(instruccion: "Escribe el que va justo en medio", tipo: .escribir([Cuenta("Entre 1 y 2:", decimal: 1.5), Cuenta("Entre 0.4 y 0.6:", decimal: 0.5), Cuenta("Entre 0 y 0.5:", decimal: 0.25)]),
                      guia: "¿A qué distancia están? Busca la mitad.", casi: "Casi. Debe quedar igual de lejos de los dos.", bien: "1.5, 0.5 y 0.25."),
            Ejercicio(instruccion: "Ordénalos de menor a mayor", tipo: .ordenar([.init(decimal: -0.5), .init(decimal: 0.5), .init(decimal: -1.5), 0]),
                      guia: "El menor es el que está más abajo.", casi: "Casi. Abajo del cero, más lejos es más chico.", bien: "−1.5, −0.5, 0 y 0.5."),
            Ejercicio(instruccion: "¿Qué signo va en medio?", tipo: .comparar([Par(.init(decimal: -0.5), .init(decimal: -0.75)), Par(.init(decimal: -1.2), .init(decimal: 0.3)), Par(.init(decimal: 0.35), .init(decimal: 0.4))]),
                      guia: "¿Cuál está más arriba en la recta?", casi: "Casi. Busca los dos en la recta.", bien: "¡Muy bien! También con punto y con signo."),
            Ejercicio(instruccion: "¿En qué se equivocó Estela?", tipo: .corregir(Correccion(
                dice: "Dije que 0.35 es mayor que 0.4, porque 35 es más que 4.", dibujo: nil, error: "No comparó los décimos", otras: ["Se le olvidó el punto", "Era menor que 0"],
                arregla: "Ahora arréglalo: 0.35 o 0.4", .escribir([Cuenta("El mayor es:", decimal: 0.4)]), guia: "¡Eso fue! Escribe cuál es el mayor.")),
                      guia: "Solo hay un error. Escribe 0.4 como 0.40.", casi: "Casi. Compara primero el lugar junto al punto.", bien: "40 centésimos le ganan a 35. ¡Listo para el examen!"),
        ],
        apunte: Apunte(
            trazos: juntar([.linea("M24 74H310"), .linea("M44 62v24M290 62v24"), .texto("0.3", 44, 44, 30, .amarillo), .texto("0.4", 290, 44, 30, .amarillo), .linea("M167 62v24", .rosa, grosor: 6), .texto("0.35", 167, 44, 30, .rosa), .texto("siempre cabe otro", 167, 122, 28)]),
            descripcion: "Entre 0.3 y 0.4 está 0.35. Siempre cabe otro.",
            ideas: [.init(titulo: "Entre dos números siempre hay otro.", detalle: "Entre 0.3 y 0.4: 0.31, 0.35, 0.39…"), .init(titulo: "Abajo del cero también hay decimales.", detalle: "−0.75 está más abajo que −0.5")],
            errorComun: "Creer que 0.35 le gana a 0.4 porque 35 es más que 4."),
        sigue: "Ya viste todo el tema. ¡Te espera el examen!")

    // MARK: Dibujos

    /// Un pedacito de recta acostada entre dos números.
    private static func linea(_ a: String, _ b: String, y: Double) -> [Trazo] {
        [.linea("M20 \(y)H322"), .linea("M46 \(y - 14)v28M296 \(y - 14)v28", grosor: 5, en: 0.4, dura: 0.3), .texto(a, 52, y + 54, a.count > 3 ? 32 : 40, .amarillo, en: 0.6), .texto(b, 290, y + 54, b.count > 3 ? 32 : 40, .amarillo, en: 0.8)]
    }

    /// Nueve rayitas que parten el pedacito en 10.
    private static func rayitas(y: Double) -> [Trazo] {
        var chicas = ""
        for i in 1...9 where i != 5 { chicas += "M\(46 + i * 25) \(y - 8)v16" }
        return [.linea(chicas, .rosa, grosor: 3, dura: 0.5), .linea("M171 \(y - 13)v26", .rosa, grosor: 6, en: 0.5, dura: 0.2)]
    }
}
