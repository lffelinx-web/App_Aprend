import Foundation

// Triángulos y cuadriláteros: cuándo cierran, sus nombres y lo que juntan sus ángulos.
extension Leccion {
    // MARK: ¿Siempre cierran?

    static let siempreCierran = Leccion(
        titulo: "¿Siempre cierran?",
        saludo: "Tres palitos y a armar… ¿o a veces no se puede?",
        promesa: "Vas a saber si tres medidas forman un triángulo, sin armarlo.",
        idea: "Los dos cortos juntos le ganan al largo.",
        pasos: [
            Paso(frases: [
                Frase("Con palitos de *6, 4 y 3* sí sale un triángulo.", juntar(Trazo.palos(cA, .amarillo), medidas(cA, "6", "3", "4", en: 1)).fijos, ve: "Un triángulo de palitos que miden 6, 4 y 3."),
                Frase("¿Y con ~7, 3 y 2~?", juntar(palito(31, 290, 280, "7"), palito(31, 334, 120, "3", en: 0.3), palito(31, 378, 80, "2", en: 0.6)), ve: "Tres palitos sueltos de 7, 3 y 2."),
            ]),
            Paso(frases: [
                Frase("Pongo *el más largo* abajo.", juntar(Trazo.palos([cB, cC], .amarillo), [.texto("7", 171, 292, 36, .amarillo, en: 0.5)]).fijos, ve: "El palito de 7, acostado."),
                Frase("Los otros dos salen ~de las puntas~.", juntar(Trazo.palos([cB, cB.a(120, 55)], .rosa), Trazo.palos([cC, cC.a(80, 125)], .rosa, en: 0.4), [.texto("3", 38, 170, 34, .rosa, en: 0.9), .texto("2", 312, 188, 34, .rosa, en: 0.9)]), ve: "El de 3 sale de la punta izquierda y el de 2, de la derecha."),
            ]),
            Paso(frases: [
                Frase("Los bajo para que se alcancen: juntos miden *5*.", juntar(Trazo.palos([cB, cC]), Trazo.palos([Lugar(31, 212), Lugar(151, 212)], .amarillo, en: 0.4), Trazo.palos([Lugar(231, 212), Lugar(311, 212)], .amarillo, en: 0.7), [.texto("3", 91, 188, 34, .amarillo, en: 1), .texto("2", 271, 188, 34, .amarillo, en: 1), .texto("7", 171, 292, 34, en: 0.3)]).fijos, ve: "Los palitos de 3 y 2, acostados sobre el de 7. Queda un hueco en medio."),
                Frase("¡Faltan ~2~! Por más que gires, no cierran.", [.linea("M160 212H222M170 204L160 212L170 220M212 204L222 212L212 220", .rosa, grosor: 4), .texto("faltan 2", 191, 150, 36, .rosa, en: 0.5)], ve: "El hueco mide 2."),
            ], cara: .sorpresa),
            Paso(frases: [
                Frase("¿Y si miden 4 y 3? Juntos hacen *7, igual que el largo*.", juntar(Trazo.palos([cB, cC]), Trazo.palos([Lugar(31, 212), Lugar(191, 212)], .amarillo, en: 0.4), Trazo.palos([Lugar(191, 212), Lugar(311, 212)], .amarillo, en: 0.7), [.texto("4", 111, 188, 34, .amarillo, en: 1), .texto("3", 251, 188, 34, .amarillo, en: 1), .texto("7", 171, 292, 34, en: 0.3)]).fijos, ve: "Los palitos de 4 y 3 cubren justo el de 7."),
                Frase("Apenas se tocan, acostados. ~Queda una raya~, no un triángulo.", [.texto("una raya", 171, 110, 44, .rosa)], ve: "Una raya."),
            ]),
            Paso(frases: [
                Frase("Los dos cortos juntos deben medir *más que el largo*.", [Trazo.texto("4 + 3 > 6", 136, 110, 56, .amarillo), .palomita(296, 96, .amarillo, en: 0.6)].fijos, ve: "4 más 3 es mayor que 6, con una palomita."),
                Frase("Si miden menos, o lo mismo, ~no cierran~.", [.texto("3 + 2 < 7", 171, 230, 62, .rosa), .texto("4 + 3 = 7", 171, 330, 62, .rosa, en: 0.6)], ve: "3 más 2 es menor que 7. 4 más 3 es igual a 7."),
            ]),
            Paso(frases: [
                Frase("¿Por qué? De B a C, lo más corto es *ir derecho*.", [Trazo.bola(cD, r: 11), .bola(cE, r: 11), .letra("B", cD, -12, 46), .letra("C", cE, 12, 46), .seg(cD, cE, .amarillo, grosor: 9, en: 0.6)].fijos, ve: "Una raya derecha de B a C."),
                Frase("Si pasas por A, das la vuelta: ~siempre es más largo~.", [.bola(cF, .rosa, r: 11), .letra("A", cF, 0, -22, .rosa), .seg(cD, cF, .rosa, grosor: 7, en: 0.4), .seg(cF, cE, .rosa, grosor: 7, en: 0.8)], ve: "Otro camino: de B a A y de A a C."),
            ]),
            Paso(frases: [
                Frase("¿Con cuál *sí sale* un triángulo? Tócala.", Trazo.opciones(["5, 5, 8", "2, 4, 9", "3, 5, 8"]), ve: "Tres opciones: 5, 5 y 8; 2, 4 y 9; 3, 5 y 8."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: triple, correcto: 0, marca: "sí", bien: "¡Eso! 5 más 5 son 10, y 10 le gana a 8.", casi: "Casi. Suma los dos cortos: ¿le ganan al largo?")),
            Paso(voz: .estela, frases: [
                Frase("¿Y tengo que probar todas las parejas?", [.texto("4 + 3", 171, 110, 56), .texto("6 + 3", 171, 210, 56, en: 0.4), .texto("6 + 4", 171, 310, 56, en: 0.8)], ve: "Tres sumas: 4 más 3, 6 más 3 y 6 más 4."),
            ], cara: .piensa, pose: .barbilla, boton: "Buena pregunta"),
            Paso(frases: [
                Frase("No. Basta con *los dos cortos* contra el largo.", [Trazo.texto("4 + 3 > 6", 171, 130, 66, .amarillo)].fijos, ve: "4 más 3 es mayor que 6."),
                Frase("El largo ya es más grande que cada uno: ~con él siempre alcanza~.", [.texto("6 + 3 > 4", 171, 250, 52, .rosa), .texto("6 + 4 > 3", 171, 340, 52, .rosa, en: 0.4)], ve: "6 más 3 es mayor que 4. 6 más 4 es mayor que 3."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cierran? Júntalos o di que no alcanza", tipo: .cerrar(Palitos(7, 5, 4)),
                      guia: "Jala las puntas. Si no se puede, toca el botón.", casi: "Sí se puede: 5 más 4 le gana a 7.", bien: "5 + 4 = 9, y 9 le gana a 7."),
            Ejercicio(instruccion: "¿Y estos? Primero suma los dos cortos", tipo: .cerrar(Palitos(8, 4, 3)),
                      guia: "¿Cuánto miden 4 y 3 juntos?", casi: "Suma los dos cortos y compáralos con el 8.", bien: "4 + 3 = 7: no le gana a 8."),
            Ejercicio(instruccion: "¿Con cuáles sale un triángulo?", tipo: .elegir(["6, 7, 10", "2, 5, 8", "4, 5, 9"], correcta: 0),
                      guia: "En cada una, suma los dos números chicos.", casi: "Casi. Los dos cortos juntos deben ganarle al largo.", bien: "6 + 7 = 13, y 13 le gana a 10."),
            Ejercicio(instruccion: "Dos lados miden 3 y 5. ¿Y el otro?", tipo: .elegir(["8", "6", "9"], correcta: 1),
                      guia: "¿Cuánto miden juntos el 3 y el 5?", casi: "Casi. 3 y 5 juntos miden 8: tienen que ganarle.", bien: "Juntos miden 8, y 8 le gana a 6."),
            Ejercicio(instruccion: "¿Cierran? Piénsalo antes de moverlos", tipo: .cerrar(Palitos(6, 3, 3)),
                      guia: "3 y 3 juntos, ¿le ganan a 6?", casi: "3 más 3 son 6. ¿Eso es más que 6?", bien: "¡Listo! Miden lo mismo: queda una raya."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.palos([Lugar(24, 92), Lugar(164, 92)], .gis), Trazo.palos([Lugar(24, 62), Lugar(114, 62)], .amarillo), Trazo.palos([Lugar(114, 62), Lugar(164, 62)], .amarillo), [.texto("cortos", 94, 42, 24, .amarillo), .texto("largo", 94, 122, 22), .texto("4 + 3 > 6: sí", 254, 60, 26, .amarillo), .texto("3 + 2 < 7: no", 254, 102, 26, .rosa)]),
            descripcion: "4 más 3 es mayor que 6: sí cierra. 3 más 2 es menor que 7: no cierra.",
            ideas: [.init(titulo: "Suma los dos cortos y compara con el largo.", detalle: "6, 4 y 3: 4 + 3 = 7, y 7 > 6. Sí cierra"), .init(titulo: "Si miden lo mismo, tampoco cierran.", detalle: "7, 4 y 3: queda una raya")],
            errorComun: "Creer que tres medidas cualquiera siempre cierran."),
        sigue: "Sigue: los triángulos tienen nombre por sus lados.")

    private static let triple = [(x: 70.0, y: 154.0), (x: 70.0, y: 244.0), (x: 70.0, y: 334.0)]
    private static let cA = Trazo.tres(51, 206, base: 240, izquierdo: 120, derecho: 160), cB = Lugar(31, 240), cC = Lugar(311, 240), cD = Lugar(50, 280), cE = Lugar(292, 280), cF = Lugar(190, 120)
    /// Lo que mide cada lado de un triángulo: la base, el izquierdo y el derecho.
    private static func medidas(_ t: [Lugar], _ base: String, _ izquierdo: String, _ derecho: String, _ tam: Double = 34, _ tinta: Trazo.Tinta = .gis, lejos: Double = 28, en inicio: Double = 0) -> [Trazo] {
        [.medida(base, t[0], t[1], adentro: t[2], tinta, tam, lejos: lejos, en: inicio), .medida(izquierdo, t[0], t[2], adentro: t[1], tinta, tam, lejos: lejos, en: inicio), .medida(derecho, t[1], t[2], adentro: t[0], tinta, tam, lejos: lejos, en: inicio)]
    }
    private static func palito(_ x: Double, _ y: Double, _ largo: Double, _ medida: String, en inicio: Double = 0) -> [Trazo] {
        juntar([.seg(Lugar(x, y), Lugar(x + largo, y), .rosa, grosor: 11, en: inicio, dura: 0.3)], [Lugar(x, y), Lugar(x + largo, y)].map { .bola($0, .gis, r: 7, en: inicio + 0.3) }, [.texto(medida, min(x + largo + 24, 326), y + (largo > 250 ? -14 : 11), 30, .rosa, en: inicio + 0.3)])
    }

    // MARK: Por sus lados

    static let porSusLados = Leccion(
        titulo: "Por sus lados",
        saludo: "¿Tú también tienes apellido? Los triángulos sí.",
        promesa: "Vas a decir qué tipo de triángulo es viendo sus lados.",
        idea: "El nombre dice cuántos lados miden igual.",
        pasos: [
            Paso(frases: [
                Frase("Todos son triángulos, pero *no se parecen*.", juntar(Trazo.figura(dA, grosor: 6), Trazo.figura(dB, grosor: 6, en: 0.4), Trazo.figura(dC, grosor: 6, en: 0.8)).fijos, ve: "Tres triángulos distintos."),
                Frase("Para distinguirlos, cuenta ~cuántos lados miden igual~.", [.texto("¿cuántos iguales?", 171, 380, 36, .rosa)], ve: "¿Cuántos lados iguales?"),
            ]),
            Paso(frases: [
                Frase("Si los 3 miden igual, es *equilátero*.", juntar(Trazo.figura(dE, .amarillo, grosor: 7), medidas(dE, "5", "5", "5", lejos: 36, en: 0.8), [.texto("equilátero", 171, 366, 50, .amarillo, en: 1)]).fijos, ve: "Un triángulo con sus tres lados de 5. Equilátero."),
                Frase("Las ~rayitas~ avisan cuáles lados son iguales.", juntar(Trazo.rayitas(dE[0], dE[1], 1, .rosa), Trazo.rayitas(dE[0], dE[2], 1, .rosa, en: 0.2), Trazo.rayitas(dE[1], dE[2], 1, .rosa, en: 0.4)), ve: "Una rayita en cada lado."),
            ]),
            Paso(frases: [
                Frase("Si dos miden igual, es *isósceles*.", juntar(Trazo.figura(dF, .amarillo, grosor: 7), medidas(dF, "4", "6", "6", lejos: 36, en: 0.8), Trazo.rayitas(dF[0], dF[2], 1, .gis, en: 1), Trazo.rayitas(dF[1], dF[2], 1, .gis, en: 1), [.texto("isósceles", 171, 384, 50, .amarillo, en: 1)]).fijos, ve: "Un triángulo con dos lados de 6 y uno de 4. Isósceles."),
                Frase("Al lado distinto se le dice ~base~.", [.seg(dF[0], dF[1], .rosa, grosor: 10), .texto("base", 290, 278, 32, .rosa, en: 0.4)], ve: "El lado de 4 es la base."),
            ]),
            Paso(frases: [
                Frase("Si los 3 son distintos, es *escaleno*.", juntar(Trazo.figura(dG, .amarillo, grosor: 7), medidas(dG, "7", "4", "6", en: 0.8), [.texto("escaleno", 171, 350, 50, .amarillo, en: 1)]), ve: "Un triángulo con lados de 7, 4 y 6. Escaleno."),
            ]),
            Paso(frases: [
                Frase("Acuérdate: un ángulo más abierto tiene enfrente *un lado más largo*.", juntar(Trazo.figura(dG, grosor: 6), [.entre(dG[2], dG[0], dG[1], 40, .amarillo, en: 0.6), .seg(dG[0], dG[1], .amarillo, grosor: 10, en: 0.9)]).fijos, ve: "El ángulo más abierto y, enfrente, el lado más largo."),
                Frase("Entonces, ~a lados iguales, ángulos iguales~.", [.texto("lados iguales,", 171, 320, 38, .rosa), .texto("ángulos iguales", 171, 366, 38, .rosa, en: 0.3)], ve: "Lados iguales, ángulos iguales."),
            ]),
            Paso(frases: [
                Frase("En el isósceles, *los dos de la base* miden igual.", juntar(Trazo.figura(dH), Trazo.rayitas(dH[0], dH[2], 1, .gis), Trazo.rayitas(dH[1], dH[2], 1, .gis), [.entre(dH[0], dH[1], dH[2], 38, .amarillo, en: 0.6), .entre(dH[1], dH[2], dH[0], 38, .amarillo, en: 0.8), .texto("isósceles", 90, 330, 32, .amarillo, en: 1)]).fijos, ve: "Un triángulo isósceles con los dos ángulos de su base pintados."),
                Frase("En el equilátero, ~los tres~.", juntar(Trazo.figura(dI), Trazo.esquinas(dI, 34, [.rosa, .rosa, .rosa], en: 0.5), [.texto("equilátero", 252, 330, 32, .rosa, en: 1)]), ve: "Un triángulo equilátero con sus tres ángulos pintados."),
            ]),
            Paso(frases: [
                Frase("¿Cuál es *isósceles*? Tócalo.", juntar(Trazo.figura(dJ), medidas(dJ, "7", "5", "4", 26, lejos: 20, en: 0.6), Trazo.figura(dK, en: 0.2), medidas(dK, "3", "5", "5", 26, lejos: 20, en: 0.6), Trazo.figura(dL, en: 0.4), medidas(dL, "4", "4", "4", 26, lejos: 20, en: 0.6)), ve: "Tres triángulos. Uno mide 7, 5 y 4; otro, 3, 5 y 5; y el otro, 4, 4 y 4."),
            ], cara: .anima, pose: .baja,
                 toque: .init(lugares: [(54, 90), (54, 220), (54, 340)], correcto: 1, marca: "sí", bien: "¡Eso! Dos lados de 5: es isósceles.", casi: "Casi. Busca el que tiene dos lados iguales y uno distinto.")),
            Paso(voz: .estela, frases: [
                Frase("Si tiene 3 iguales, también tiene 2 iguales. ¿No es isósceles?", juntar(Trazo.figura(dE, .rosa, grosor: 7), Trazo.rayitas(dE[0], dE[2], 1, .gis, en: 0.6), Trazo.rayitas(dE[1], dE[2], 1, .gis, en: 0.8)), ve: "Un triángulo equilátero con dos lados marcados."),
            ], cara: .piensa, pose: .barbilla, boton: "¡Bien visto!", estelaSonrie: true),
            Paso(frases: [
                Frase("Tienes razón: *es un isósceles especial*.", juntar(Trazo.figura(dE, .amarillo, grosor: 7), Trazo.rayitas(dE[0], dE[2], 1, .gis), Trazo.rayitas(dE[1], dE[2], 1, .gis)).fijos, ve: "El triángulo equilátero."),
                Frase("Pero usamos el nombre que dice más: ~equilátero~.", juntar(Trazo.rayitas(dE[0], dE[1], 1, .rosa), [.texto("equilátero", 171, 362, 50, .rosa, en: 0.3)]), ve: "Equilátero, con sus tres rayitas."),
            ], boton: "¡A practicar!"),
        ],
        ejercicios: [
            Ejercicio(instruccion: "¿Cuál es equilátero?", tipo: .angulos(Angulos(figuras: [
                .figura(Poligono(puntos: [Lugar(0, 100), Lugar(60, 100), Lugar(30, 0)], ve: "Un triángulo angosto: dos lados largos y uno corto")),
                .figura(Poligono(puntos: [Lugar(0, 0), Lugar(100, 0), Lugar(50, 86.6)], ve: "Un triángulo de cabeza con sus tres lados iguales")),
                .figura(Poligono(puntos: [Lugar(0, 60), Lugar(140, 60), Lugar(40, 0)], ve: "Un triángulo con sus tres lados distintos")),
            ], toques: [1])),
                      guia: "Busca el que tiene sus tres lados iguales.", casi: "Casi. Ese tiene un lado más largo o más corto.", bien: "Está de cabeza, y sus tres lados miden igual."),
            Ejercicio(instruccion: "Sus lados miden 6, 6 y 4. ¿Qué es?", tipo: .elegir(["Equilátero", "Isósceles", "Escaleno"], correcta: 1),
                      guia: "¿Cuántos lados miden igual?", casi: "Casi. Cuenta cuántos números se repiten.", bien: "Dos iguales: isósceles."),
            Ejercicio(instruccion: "¿Qué tipo de triángulo es?", tipo: .mira(Lamina(juntar(Trazo.figura(lamA), medidas(lamA, "9 cm", "5 cm", "7 cm", 22, lejos: 36)), ve: "Un triángulo con lados de 9, 5 y 7 centímetros."), .elegir(["Isósceles", "Equilátero", "Escaleno"], correcta: 2)),
                      guia: "Compara las tres medidas.", casi: "Casi. ¿Hay alguna medida que se repita?", bien: "Los tres son distintos: escaleno."),
            Ejercicio(instruccion: "¿Cuánto mide el ángulo que falta?", tipo: .mira(Lamina(juntar(Trazo.figura(lamB), Trazo.rayitas(lamB[0], lamB[2]), Trazo.rayitas(lamB[1], lamB[2]), [.entre(lamB[0], lamB[1], lamB[2], 26, .amarillo), .entre(lamB[1], lamB[2], lamB[0], 26, .rosa), .texto("50°", 62, 120, 26, .amarillo), .texto("¿?", 274, 120, 28, .rosa)]), ve: "Un triángulo isósceles. Un ángulo de su base mide 50 grados y se pregunta por el otro."), .escribir([Cuenta("Mide", 50, "°")])),
                      guia: "Las rayitas dicen cuáles lados son iguales.", casi: "Casi. A lados iguales, ángulos iguales.", bien: "Los dos de la base miden igual: 50°."),
            Ejercicio(instruccion: "Un lado de un equilátero mide 7 cm", tipo: .escribir([Cuenta("Otro lado mide", 7, " cm"), Cuenta("Los tres juntos,", 21, " cm")]),
                      guia: "¿Qué tienen de especial sus lados?", casi: "Casi. Los tres miden lo mismo.", bien: "¡Listo! 7 + 7 + 7 = 21."),
        ],
        apunte: Apunte(
            trazos: juntar(Trazo.figura(apA), Trazo.rayitas(apA[0], apA[1]), Trazo.rayitas(apA[0], apA[2]), Trazo.rayitas(apA[1], apA[2]), Trazo.figura(apB), Trazo.rayitas(apB[0], apB[2]), Trazo.rayitas(apB[1], apB[2]), Trazo.figura(apC), [.texto("equilátero", 62, 126, 21, .amarillo), .texto("isósceles", 168, 126, 21, .amarillo), .texto("escaleno", 272, 126, 21, .amarillo)]),
            descripcion: "Un triángulo equilátero con tres lados iguales, uno isósceles con dos y uno escaleno con ninguno.",
            ideas: [.init(titulo: "3 iguales, equilátero. 2, isósceles.", detalle: "Si los tres son distintos: escaleno"), .init(titulo: "A lados iguales, ángulos iguales.", detalle: "En el isósceles, los dos de la base")],
            errorComun: "Decir el nombre por cómo está acomodado."),
        sigue: "Sigue: también tienen nombre por sus ángulos.")

    private static let dA = Trazo.tres(30, 160, base: 110, izquierdo: 110, derecho: 110), dB = Trazo.tres(210, 160, base: 80, izquierdo: 120, derecho: 120), dC = Trazo.tres(70, 320, base: 210, izquierdo: 120, derecho: 160)
    private static let dE = Trazo.tres(76, 254, base: 190, izquierdo: 190, derecho: 190), dF = Trazo.tres(101, 268, base: 140, izquierdo: 210, derecho: 210), dG = Trazo.tres(48, 240, base: 245, izquierdo: 140, derecho: 210)
    private static let dH = Trazo.tres(36, 280, base: 108, izquierdo: 170, derecho: 170), dI = Trazo.tres(184, 280, base: 134, izquierdo: 134, derecho: 134)
    private static let dJ = Trazo.tres(120, 118, base: 168, izquierdo: 120, derecho: 96), dK = Trazo.tres(176, 246, base: 54, izquierdo: 90, derecho: 90), dL = Trazo.tres(160, 372, base: 88, izquierdo: 88, derecho: 88)
    private static let lamA = Trazo.tres(80, 100, base: 180, izquierdo: 100, derecho: 140), lamB = Trazo.tres(92, 128, base: 150, izquierdo: 116.7, derecho: 116.7)
    private static let apA = Trazo.tres(20, 96, base: 84, izquierdo: 84, derecho: 84), apB = Trazo.tres(138, 96, base: 56, izquierdo: 80, derecho: 80), apC = Trazo.tres(222, 96, base: 100, izquierdo: 56, derecho: 82)
}
