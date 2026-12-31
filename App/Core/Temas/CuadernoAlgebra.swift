/// El capítulo de Lenguaje algebraico en el cuaderno. Dice lo mismo que las clases, con los mismos ejemplos.
extension TemaAlgebra {
    static let cuaderno: [Pagina] = [escondido, varias, aSimbolos, menosQue, aPalabras, orden, abrir, juntar, perimetro]

    private static let escondido = Pagina(
        clase: "El número escondido",
        ejemplo: .init(titulo: "Una caja con un número y 3 fichas", pasos: [
            .init("No sabes qué número hay en la caja. Ponle de nombre 𝒙.", "𝒙"),
            .init("Agrega las 3 fichas de afuera.", "𝒙 + 3"),
            .init("Abres la caja y hay un 5. Cambia la 𝒙 por 5.", "5 + 3 = 8"),
        ]),
        porque: "La 𝒙 guarda el lugar de un número que todavía no conoces. Así puedes escribir la cuenta desde antes, y terminarla cuando lo sepas.",
        otro: .init(titulo: "Si 𝒙 = 9, ¿cuánto es 𝒙 − 2?", pasos: [
            .init("Es otro problema: ahora la caja guarda un 9.", "𝒙 = 9"),
            .init("Cambia la 𝒙 por 9 y resuelve.", "9 − 2 = 7"),
            .init("Dentro de un mismo problema, todas las 𝒙 valen igual."),
        ]),
        palabras: ["𝒙"], tambien: ["x", "equis", "incógnita", "variable", "literal", "álgebra", "letra"])

    private static let varias = Pagina(
        clase: "Varias cajas iguales",
        ejemplo: .init(titulo: "Si 𝒙 = 4, ¿cuánto es 2𝒙 + 3?", pasos: [
            .init("2𝒙 son 2 cajas iguales: 2 veces\u{A0}𝒙."),
            .init("Cambia la 𝒙 por 4, entre paréntesis.", "2(4) + 3"),
            .init("Primero el paquete: 2 por 4.", "2(4) = 8"),
            .init("Después, las fichas.", "8 + 3 = 11"),
        ]),
        porque: "En cada caja hay un 4, y son 2 cajas: por eso multiplicas. El × no se escribe para no confundirlo con la 𝒙. Pegado también multiplica: 2(4) es 2 por 4, no 24.",
        otro: .init(titulo: "n × 6, pero más corto", pasos: [
            .init("El número va adelante de la letra, pegado y sin ×.", "6n"),
            .init("Si n vale 3, son 6 por 3. No es 63.", "6(3) = 18"),
        ]),
        palabras: ["veces", "pegado"], tambien: ["coeficiente", "x", "término", "sustituir", "evaluar"])

    private static let aSimbolos = Pagina(
        clase: "De palabras a símbolos",
        ejemplo: .init(titulo: "«El doble de un número, más\u{A0}3»", pasos: [
            .init("El doble es 2 veces.", "2"),
            .init("Un número que no conoces es\u{A0}𝒙.", "2𝒙"),
            .init("Más 3 se queda igual.", "2𝒙 + 3"),
            .init("Pruébala con el 5: el doble es 10, más 3, 13.", "2(5) + 3 = 13"),
        ]),
        porque: "Cada parte de la frase tiene su símbolo. Si la traduces por pedacitos, no tienes que adivinar. No necesitas saber el número: la 𝒙 le guarda su lugar.",
        otro: .init(titulo: "Otras palabras que vas a encontrar", pasos: [
            .init("El triple de un número.", "3𝒙"),
            .init("Un número aumentado en 5.", "𝒙 + 5"),
            .init("Un número disminuido en 2.", "𝒙 − 2"),
            .init("El producto de 4 y un número.", "4𝒙"),
        ]),
        palabras: ["doble", "triple", "aumentado", "disminuido", "producto"], tambien: ["lenguaje algebraico", "traducir", "expresión", "x"])

    private static let menosQue = Pagina(
        clase: "«Menos que» y «la mitad»",
        ejemplo: .init(titulo: "«5 menos que un número»", pasos: [
            .init("Piénsalo con números: 5 menos que 8 es quitarle 5 al 8.", "8 − 5 = 3"),
            .init("Ahora el número no lo conoces: es 𝒙.", "𝒙"),
            .init("A la 𝒙 le quitas 5.", "𝒙 − 5"),
        ]),
        porque: "Con «menos que», primero va el número al que le quitas, aunque en la frase aparezca después. Si dice «5 menos un número», sin el «que», sí es 5 − 𝒙.",
        otro: .init(titulo: "La mitad y las otras partes", pasos: [
            .init("La mitad de un número es entre\u{A0}2.", "𝒙 ÷ 2"),
            .init("La tercera parte, entre 3. La cuarta, entre 4.", "𝒙 ÷ 3"),
            .init("3 menos que el doble: al doble le quitas 3.", "2𝒙 − 3"),
        ]),
        palabras: ["menos que", "mitad", "tercera parte", "cuarta parte"], tambien: ["lenguaje algebraico", "traducir", "x", "división"])

    private static let aPalabras = Pagina(
        clase: "De símbolos a palabras",
        ejemplo: .init(titulo: "¿Qué dice 2𝒙 + 3?", pasos: [
            .init("Empieza por la 𝒙: un número.", "𝒙"),
            .init("El 2 pegado es el doble: el doble de un número.", "2𝒙"),
            .init("Y al final, más 3.", "2𝒙 + 3"),
            .init("Queda: «el doble de un número, más 3»."),
        ]),
        porque: "Se lee en el mismo orden en que se resuelve: primero la 𝒙, luego lo que la multiplica, y al final lo que se suma o se resta. Así no falta ningún símbolo.",
        otro: .init(titulo: "Una historia para 2𝒙 + 10", pasos: [
            .init("La 𝒙 puede ser lo que cuesta un jugo.", "𝒙"),
            .init("Compras 2 jugos.", "2𝒙"),
            .init("Y pagas 10 pesos más de otra cosa.", "2𝒙 + 10"),
        ]),
        palabras: ["símbolos", "historia"], tambien: ["lenguaje algebraico", "lenguaje común", "leer", "traducir", "x"])

    private static let orden = Pagina(
        clase: "El orden importa",
        ejemplo: .init(titulo: "«El doble de la suma de un número y 3»", pasos: [
            .init("Primero se juntan el número y el 3.", "𝒙 + 3"),
            .init("Todo eso va junto: lleva paréntesis.", "(𝒙 + 3)"),
            .init("El doble de todo eso. El 2 pegado multiplica.", "2(𝒙 + 3)"),
            .init("Pruébala con el 5.", "2(5 + 3) = 16"),
        ]),
        porque: "Sin paréntesis, el 3 va una sola vez. Con paréntesis va dos veces, porque duplicas todo el grupo. Por eso con el 5 una da 13 y la otra, 16.",
        otro: .init(titulo: "Las dos frases, lado a lado", pasos: [
            .init("El triple de un número, más 4.", "3𝒙 + 4"),
            .init("El triple de la suma de un número y 4.", "3(𝒙 + 4)"),
            .init("Si 𝒙 vale 2, la primera da 10.", "3(2) + 4 = 10"),
            .init("Y la segunda, 18.", "3(2 + 4) = 18"),
        ]),
        palabras: ["la suma de", "paréntesis"], tambien: ["lenguaje algebraico", "traducir", "jerarquía", "x"])

    private static let abrir = Pagina(
        clase: "Abrir el paréntesis",
        ejemplo: .init(titulo: "Abre 2(𝒙 + 3)", pasos: [
            .init("Son 2 grupos iguales: cada uno con una caja y 3 fichas."),
            .init("El 2 le toca a la 𝒙.", "2𝒙"),
            .init("Y también le toca al 3.", "2(3) = 6"),
            .init("Junta las dos partes.", "2(𝒙 + 3) = 2𝒙 + 6"),
        ]),
        porque: "Es lo mismo que repartir el ×. Si el 2 solo le toca a la 𝒙, te faltan las 3 fichas del otro grupo. Con el 5 se comprueba: las dos dan 16.",
        otro: .init(titulo: "Con una resta: 3(𝒙 − 2)", pasos: [
            .init("El 3 le toca a la 𝒙.", "3𝒙"),
            .init("Y le toca al 2.", "3(2) = 6"),
            .init("El signo de en medio se queda igual.", "3(𝒙 − 2) = 3𝒙 − 6"),
        ]),
        palabras: ["abrir", "paréntesis"], tambien: ["distributiva", "repartir", "desarrollar", "expresiones equivalentes", "x"])

    private static let juntar = Pagina(
        clase: "Cajas con cajas",
        ejemplo: .init(titulo: "Haz más corta 4𝒙 + 2 + 3𝒙", pasos: [
            .init("Busca las cajas: 4𝒙 y 3𝒙. Se pueden juntar.", "4𝒙 + 3𝒙 = 7𝒙"),
            .init("El 2 son fichas sueltas. Va aparte.", "7𝒙 + 2"),
            .init("Lo que sí se junta tiene nombre: términos semejantes. Lo demás ya no se acorta."),
        ]),
        porque: "Una caja no es una ficha: adentro puede haber cualquier número. Con un 2 en la caja, 3𝒙 + 3 da 9 y 6𝒙 da 12. No es lo mismo, así que no se juntan.",
        otro: .init(titulo: "¿Y 5𝒙 − 2𝒙? ¿Y 2𝒙 + 𝒙?", pasos: [
            .init("De 5 cajas quitas 2. Quedan 3.", "5𝒙 − 2𝒙 = 3𝒙"),
            .init("Una 𝒙 sola es una caja, aunque el 1 no se escriba.", "2𝒙 + 𝒙 = 3𝒙"),
        ]),
        palabras: ["términos semejantes"], tambien: ["simplificar", "reducir", "agrupar", "x"])

    private static let perimetro = Pagina(
        clase: "El perímetro con letras",
        ejemplo: .init(titulo: "Un rectángulo mide 𝒙 de largo y 3 de ancho", pasos: [
            .init("Los lados de enfrente miden igual. Suma los cuatro.", "𝒙 + 3 + 𝒙 + 3"),
            .init("Junta las 𝒙, y los números aparte.", "2𝒙 + 6"),
            .init("Si luego mides y 𝒙 vale 5, ya puedes calcularlo.", "2(5) + 6 = 16"),
        ]),
        porque: "El perímetro es todo el contorno: das la vuelta y sumas cada lado. Con letras es igual, y te sirve para cualquier rectángulo con ese ancho.",
        otro: .init(titulo: "Otras figuras", pasos: [
            .init("Un cuadrado tiene 4 lados iguales.", "4𝒙"),
            .init("Un triángulo con lados 𝒙, 𝒙 y 4.", "2𝒙 + 4"),
            .init("El rectángulo, por otro camino: 2 veces largo y ancho.", "2(𝒙 + 3) = 2𝒙 + 6"),
        ]),
        palabras: ["perímetro", "contorno"], tambien: ["rectángulo", "cuadrado", "triángulo", "fórmula", "x", "lados"])
}
