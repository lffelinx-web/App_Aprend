import Foundation

// Fracciones y decimales: los números que hay en medio de otros.
extension Leccion {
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
