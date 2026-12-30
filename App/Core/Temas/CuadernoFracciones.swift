/// El capítulo de Fracciones en el cuaderno. Dice lo mismo que las clases, con los mismos ejemplos.
extension TemaFracciones {
    static let cuaderno: [Pagina] = [queEs, cualEsMas, cualquierPar, masDeUno, aImpropia, aMixto, masSimple, elPunto, con10o100, dividiendo, sinFin, aFraccion, enMedio]

    private static let queEs = Pagina(
        clase: "¿Qué es una fracción?",
        ejemplo: .init(titulo: "Comes 3 de 4 partes iguales", pasos: [
            .init("Cuenta en cuántas partes iguales partiste. Ese va abajo.", "abajo: 4"),
            .init("Cuenta cuántas tomas. Ese va arriba.", "arriba: 3"),
            .init("Escríbelos con una raya en medio. Se lee «tres cuartos».", "3/4"),
        ]),
        porque: "Las partes deben medir lo mismo. Si un pedazo sale más grande que otro, no es justo, y ya no puedes decir que cada uno es un cuarto.",
        otro: .init(titulo: "¿Qué fracción es 3 de 8 rebanadas?", pasos: [
            .init("En total hay 8 rebanadas: el 8 va abajo."),
            .init("Comes 3: el 3 va arriba.", "3/8"),
            .init("Si te comes todas, es un entero.", "8/8 = 1"),
        ]),
        palabras: ["fracción", "numerador", "denominador"], tambien: ["quebrados", "partes iguales"])

    private static let cualEsMas = Pagina(
        clase: "¿Cuál es más grande?",
        ejemplo: .init(titulo: "¿Qué es más: 1/3 o 1/4?", pasos: [
            .init("De cada una tomas un solo pedazo."),
            .init("Una está partida en 3 y la otra en 4. Más partes, pedazos más chicos."),
            .init("El pedazo de la que tiene menos partes es más grande.", "1/3 > 1/4"),
        ]),
        porque: "Es el mismo chocolate. Si lo repartes entre más amigos, a cada quien le toca menos. Por eso 1/8 es más chico que 1/4, aunque 8 sea más que 4.",
        otro: .init(titulo: "Una fracción que valga lo mismo que 1/2", pasos: [
            .init("Multiplica el de abajo por el número que quieras.", "2 × 4 = 8"),
            .init("Multiplica el de arriba por el mismo.", "1 × 4 = 4"),
            .init("Hay más pedazos, pero más chicos: llegan al mismo lugar.", "1/2 = 4/8"),
        ]),
        palabras: ["tercio", "cuarto", "octavos"], tambien: ["equivalentes", "comparar", "mayor", "menor"])

    private static let cualquierPar = Pagina(
        clase: "Compara cualquier par",
        ejemplo: .init(titulo: "¿Qué es más: 2/3 o 3/4?", pasos: [
            .init("Multiplica cada una por el número de abajo de la otra. 2/3 va por 4, arriba y abajo.", "2/3 = 8/12"),
            .init("Y 3/4 va por 3, arriba y abajo.", "3/4 = 9/12"),
            .init("Ya son pedazos iguales: gana la que tiene más arriba.", "8/12 < 9/12"),
            .init("Entonces gana 3/4.", "2/3 < 3/4"),
        ]),
        porque: "No se pueden comparar pedazos de distinto tamaño. Al multiplicar arriba y abajo por lo mismo, la fracción vale igual: solo cortas sus pedazos más chicos, hasta que los de las dos miden lo mismo.",
        otro: .init(titulo: "A veces basta con cambiar una: 1/2 y 3/4", pasos: [
            .init("El 2 cabe justo en el 4: con cuartos alcanza.", "2 × 2 = 4"),
            .init("Solo cambia 1/2, arriba y abajo por 2.", "1/2 = 2/4"),
            .init("Compara arriba.", "2/4 < 3/4"),
        ]),
        palabras: ["pedazos iguales"], tambien: ["comparar", "denominador común", "mayor", "menor", "ordenar"])

    private static let masDeUno = Pagina(
        clase: "Más de un entero",
        ejemplo: .init(titulo: "¿Qué es 7/4?", pasos: [
            .init("Abajo hay un 4: cada entero está partido en 4."),
            .init("Con 4 pedazos llenas un entero.", "4/4 = 1"),
            .init("Te quedan 3 pedazos más.", "7 − 4 = 3"),
            .init("Es 1 entero y 3 cuartos.", "7/4 = 1 3/4"),
        ]),
        porque: "Arriba puede haber más que abajo: solo quiere decir que tomaste más pedazos de los que tiene un entero. 7/4 y 1 3/4 valen lo mismo; nada más cambia cómo se escriben.",
        otro: .init(titulo: "Cómo reconocerlas", pasos: [
            .init("Propia: arriba hay menos que abajo. No llega a un entero.", "3/4"),
            .init("Impropia: arriba hay más que abajo. Pasa de un entero.", "7/4"),
            .init("Mixto: enteros y un pedazo.", "1 3/4"),
            .init("Si arriba y abajo son iguales, es justo un entero.", "4/4 = 1"),
        ]),
        palabras: ["propia", "impropia", "mixto", "entero"])

    private static let aImpropia = Pagina(
        clase: "De mixto a impropia",
        ejemplo: .init(titulo: "Pasa 2 1/3 a tercios", pasos: [
            .init("En cada entero hay 3 tercios: multiplica los enteros por el de abajo.", "2 × 3 = 6"),
            .init("Súmale el de arriba, que ya estaba.", "6 + 1 = 7"),
            .init("Abajo se queda el mismo número.", "2 1/3 = 7/3"),
        ]),
        porque: "Cada entero trae tantos pedazos como dice el de abajo. Por eso se multiplica: 2 enteros son 2 veces 3 tercios. Y abajo no cambia, porque los pedazos siguen midiendo lo mismo.",
        otro: .init(titulo: "¿Cuántos vasos de 1/3 salen de 2 1/3 litros?", pasos: [
            .init("Cada vaso se lleva un tercio. Cuenta cuántos tercios hay.", "2 × 3 + 1 = 7"),
            .init("Son 7 tercios, uno por vaso.", "7 vasos"),
        ]),
        palabras: ["impropia", "mixto"], tambien: ["convertir"])

    private static let aMixto = Pagina(
        clase: "De impropia a mixto",
        ejemplo: .init(titulo: "Pasa 7/3 a número mixto", pasos: [
            .init("¿Cuántas veces cabe el 3 en el 7? Cabe 2: esos son los enteros.", "2 × 3 = 6"),
            .init("Lo que sobra va arriba.", "7 − 6 = 1"),
            .init("Abajo se queda el mismo número.", "7/3 = 2 1/3"),
        ]),
        porque: "Con 3 tercios se arma un entero. Al dividir entre 3 ves cuántos enteros completos salen. Lo que sobra ya no alcanza para otro, y se queda como pedazo.",
        otro: .init(titulo: "¿Quedó bien?", pasos: [
            .init("Regrésalo: enteros por el de abajo, más el de arriba.", "2 × 3 + 1 = 7"),
            .init("Salieron 7 tercios otra vez: está bien."),
            .init("Si no sobra nada, quedan puros enteros.", "8/4 = 2"),
        ]),
        palabras: ["mixto"], tambien: ["impropia", "convertir", "comprobar"])

    private static let masSimple = Pagina(
        clase: "Hazla más simple",
        ejemplo: .init(titulo: "Haz más simple 12/18", pasos: [
            .init("Los dos son pares: divide arriba y abajo entre 2.", "12/18 = 6/9"),
            .init("Prueba otra vez. Los dos se pueden entre 3.", "6/9 = 2/3"),
            .init("En el 2 y en el 3 solo cabe el 1. Ya terminaste.", "2/3"),
        ]),
        porque: "Dividir arriba y abajo entre lo mismo es juntar pedazos. 6 de 8 rebanadas, juntas de dos en dos, son 3 de 4. Es la misma cantidad con números más chicos.",
        otro: .init(titulo: "¿Entre cuál divido? Prueba en orden", pasos: [
            .init("Entre 2, si los dos son pares.", "6/8 = 3/4"),
            .init("Entre 3, si las cifras de cada uno suman un número de la tabla del 3.", "9/12 = 3/4"),
            .init("Entre 5, si los dos terminan en 0 o en 5.", "10/15 = 2/3"),
            .init("2, 3, 5, 7 y 11 son primos. En 2.º verás por qué bastan."),
        ]),
        palabras: ["más simple", "primos", "pares"], tambien: ["simplificar", "reducir", "divisores", "irreducible"])

    private static let elPunto = Pagina(
        clase: "Lo que dice el punto",
        ejemplo: .init(titulo: "¿Cómo se lee 0.25?", pasos: [
            .init("El primer lugar después del punto es el de los décimos.", "2 décimos"),
            .init("El segundo es el de los centésimos.", "5 centésimos"),
            .init("2 décimos son 20 centésimos. Júntalos.", "20 + 5 = 25"),
            .init("Se lee «25 centésimos».", "0.25 = 25/100"),
        ]),
        porque: "Un entero partido en 10 da décimos. Cada décimo partido en 10 da centésimos, y en el entero hay 100. Por eso cada lugar a la derecha vale 10 veces menos.",
        otro: .init(titulo: "¿Qué es más: 0.5 o 0.25?", pasos: [
            .init("Compara primero los décimos: 5 contra 2.", "0.5 > 0.25"),
            .init("El cero del final no cambia nada.", "0.70 = 0.7"),
            .init("El cero de en medio sí importa: son 7 centésimos.", "0.07 = 7/100"),
        ]),
        palabras: ["décimo", "centésimo"], tambien: ["punto decimal", "comparar decimales"])

    private static let con10o100 = Pagina(
        clase: "A decimal, con 10 o 100",
        ejemplo: .init(titulo: "Pasa 3/4 a decimal", pasos: [
            .init("¿Por cuánto va el 4 para llegar a 100? Divide.", "100 ÷ 4 = 25"),
            .init("Arriba va por lo mismo.", "3 × 25 = 75"),
            .init("Ya quedó en centésimos.", "3/4 = 75/100"),
            .init("100 tiene 2 ceros: el punto se recorre 2 lugares a la izquierda.", "75/100 = 0.75"),
        ]),
        porque: "Lo que va después del punto son décimos y centésimos. Si abajo queda 10 o 100, ya la puedes escribir con punto. Cada lugar que se recorre es dividir entre 10.",
        otro: .init(titulo: "Con 10, y cuando quedan huecos", pasos: [
            .init("Para 3/5 basta el 10: arriba y abajo por 2.", "3/5 = 6/10 = 0.6"),
            .init("Si queda un hueco, se llena con 0.", "7/100 = 0.07"),
            .init("1/3 no llega a 10 ni a 100. Esa se divide."),
        ]),
        palabras: ["recorrer el punto"], tambien: ["convertir", "recorre", "décimos", "centésimos"])

    private static let dividiendo = Pagina(
        clase: "A decimal, dividiendo",
        ejemplo: .init(titulo: "Pasa 3/4 a decimal", pasos: [
            .init("Adentro va el de arriba, y afuera el de abajo.", "3 ÷ 4"),
            .init("El 4 no cabe en 3. Escribe 0 y el punto."),
            .init("3 es 3.0: son 30 décimos. El 4 cabe 7 veces, que son 28.", "30 − 28 = 2"),
            .init("Agrega otro cero: son 20. El 4 cabe 5 veces.", "20 − 20 = 0"),
            .init("Ya no sobra nada: terminaste.", "3/4 = 0.75"),
        ]),
        porque: "La raya de la fracción quiere decir dividir. Lo que sobra lo cambias por pedazos 10 veces más chicos: por eso agregas un cero y sigues.",
        otro: .init(titulo: "Si es impropia: 7/4", pasos: [
            .init("El 4 sí cabe en 7 desde el principio: 1 vez.", "7 − 4 = 3"),
            .init("Pon el punto y sigue con 30. Cabe 7 veces.", "30 − 28 = 2"),
            .init("Sigue con 20. Cabe 5 veces y no sobra nada.", "7/4 = 1.75"),
        ]),
        palabras: ["dividir"], tambien: ["división", "convertir", "casita"])

    private static let sinFin = Pagina(
        clase: "Las que nunca terminan",
        ejemplo: .init(titulo: "Pasa 1/3 a decimal", pasos: [
            .init("El 3 no cabe en 1. Escribe 0 y el punto, y sigue con 10."),
            .init("El 3 cabe 3 veces en 10, y sobra 1.", "10 − 9 = 1"),
            .init("Agrega un cero: otra vez son 10, y otra vez sobra 1."),
            .init("Pon tres puntos: sigue para siempre.", "1/3 = 0.333…"),
        ]),
        porque: "Si vuelve a sobrar lo mismo, la cuenta que sigue es la misma y sale la misma cifra. Por eso nunca termina.",
        otro: .init(titulo: "¿Qué camino uso?", pasos: [
            .init("Si abajo llega a 10 o a 100, multiplica.", "4/25 = 16/100 = 0.16"),
            .init("Si no llega, divide.", "2/3 = 0.666…"),
            .init("Si redondeas, avisa: 1/3 es casi 0.33, pero no es igual."),
        ]),
        palabras: ["nunca termina", "tres puntos"], tambien: ["periódico", "infinito", "redondear", "se repite"])

    private static let aFraccion = Pagina(
        clase: "De decimal a fracción",
        ejemplo: .init(titulo: "Pasa 0.6 a fracción", pasos: [
            .init("Léelo. El 6 está en los décimos.", "6 décimos"),
            .init("Escríbelo como suena.", "0.6 = 6/10"),
            .init("Hazla más simple: arriba y abajo entre 2.", "6/10 = 3/5"),
        ]),
        porque: "El punto ya te dice de qué tamaño son los pedazos: con un lugar son décimos y con dos son centésimos. Por eso abajo van tantos ceros como decimales.",
        otro: .init(titulo: "El atajo del punto: 0.07", pasos: [
            .init("Tiene 2 decimales: abajo van 2 ceros."),
            .init("El punto se recorre 2 lugares a la derecha: arriba queda 7.", "0.07 = 7/100"),
            .init("Si hay enteros, se quedan aparte.", "1.5 = 1 5/10"),
            .init("Y haces más simple el pedazo.", "1 5/10 = 1 1/2"),
        ]),
        palabras: ["recorrer el punto", "décimo"], tambien: ["convertir", "recorre", "centésimos"])

    private static let enMedio = Pagina(
        clase: "Siempre hay otro en medio",
        ejemplo: .init(titulo: "Busca uno entre 0.3 y 0.4", pasos: [
            .init("Agrégales un lugar a los dos.", "0.30 y 0.40"),
            .init("Entre 30 y 40 hay muchos: 31, 35, 39… Elige uno.", "0.3 < 0.35 < 0.4"),
            .init("¿Y entre 0.35 y 0.36? Agrega otro lugar.", "0.35 < 0.355 < 0.36"),
        ]),
        porque: "Cualquier pedazo se puede partir en 10 más chicos. Por eso entre dos números, aunque se vean pegados, siempre cabe otro.",
        otro: .init(titulo: "Con fracciones y abajo del cero", pasos: [
            .init("Entre 1/4 y 1/2: pásalas a octavos.", "2/8 y 4/8"),
            .init("En medio está 3/8.", "1/4 < 3/8 < 1/2"),
            .init("Abajo del cero, −3/4 queda más abajo que −0.5.", "−0.75 < −0.5"),
        ]),
        palabras: ["en medio"], tambien: ["ordenar", "recta", "entre dos números"])
}
