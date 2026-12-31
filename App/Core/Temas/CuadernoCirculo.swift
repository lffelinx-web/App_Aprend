/// El capítulo de Círculo, perímetro y área en el cuaderno. Dice lo mismo que las clases, con los mismos ejemplos.
extension TemaCirculo {
    static let cuaderno: [Pagina] = [partes, rectas, trazar, perimetro, pi, circunferencia, rectangulo, romboide, triangulo, trapecio, rombo, poligonos, circulo, decidir]

    private static let partes = Pagina(
        clase: "La orilla y lo de adentro",
        ejemplo: .init(titulo: "De radio a diámetro", pasos: [
            .init("El radio va del centro a la orilla.", "radio: 4"),
            .init("El diámetro cruza de orilla a orilla, por el centro."),
            .init("Son dos radios, uno tras otro.", "2 × 4 = 8"),
        ]),
        porque: "El compás nunca cambia de abertura mientras da la vuelta. Por eso todos los radios de un círculo miden igual, y dos juntos siempre hacen un diámetro.",
        otro: .init(titulo: "De diámetro a radio", pasos: [
            .init("Una mesa mide 10 de lado a lado. Ese es su diámetro.", "diámetro: 10"),
            .init("El radio es la mitad.", "10 ÷ 2 = 5"),
            .init("La orilla sola se llama circunferencia; con lo de adentro, es el círculo."),
        ]),
        palabras: ["circunferencia", "círculo", "radio", "diámetro", "centro"], tambien: ["partes del círculo", "mitad", "doble"])

    private static let rectas = Pagina(
        clase: "Las rectas del círculo",
        ejemplo: .init(titulo: "¿Qué recta es?", pasos: [
            .init("Cuenta en cuántos puntos toca la orilla."),
            .init("Uno solo: apenas la toca.", "tangente: 1"),
            .init("Dos: entra por un lado y sale por el otro.", "secante: 2"),
            .init("Ninguno: pasa por fuera.", "exterior: 0"),
        ]),
        porque: "El radio que llega a la tangente siempre hace 90° con ella, porque derechito es el camino más corto del centro a la recta. Así toca el piso una llanta.",
        otro: .init(titulo: "Cuerda y arco", pasos: [
            .init("La cuerda va de orilla a orilla, sin salirse."),
            .init("El arco es el pedazo de orilla entre sus dos puntas."),
            .init("La cuerda más larga pasa por el centro.", "es el diámetro"),
        ]),
        palabras: ["tangente", "secante", "exterior", "cuerda", "arco"], tambien: ["rectas notables", "90°", "circunferencia"])

    private static let trazar = Pagina(
        clase: "Traza tu círculo",
        ejemplo: .init(titulo: "Una tapa de 6 cm de diámetro", pasos: [
            .init("Saca el radio: la mitad del diámetro.", "6 ÷ 2 = 3"),
            .init("Abre el compás 3 cm sobre la regla.", "3 cm"),
            .init("Clava, y da la vuelta sin cambiar la abertura."),
        ]),
        porque: "Las puntas del compás están una en el centro y otra en la orilla. Entre ellas hay un radio, no un diámetro. Para un círculo enorme, un clavo y un hilo hacen lo mismo.",
        otro: .init(titulo: "¿Dónde quedó el centro?", pasos: [
            .init("Traza una cuerda y su mediatriz. Pasa por el centro.", "cuerda 1"),
            .init("Traza otra cuerda y su mediatriz.", "cuerda 2"),
            .init("Donde se cruzan las mediatrices está el centro."),
            .init("Si ya tienes el diámetro, basta una: la suya te da la mitad."),
        ]),
        palabras: ["compás", "mediatriz", "cuerda", "hilo"], tambien: ["construir", "trazar", "centro perdido", "regla"])

    private static let perimetro = Pagina(
        clase: "El listón",
        ejemplo: .init(titulo: "Rodea un rectángulo de 5 por 2", pasos: [
            .init("Suma todos sus lados.", "5 + 2 + 5 + 2 = 14"),
            .init("O junta un largo y un ancho…", "5 + 2 = 7"),
            .init("…y repítelo dos veces.", "2 × 7 = 14"),
        ]),
        porque: "El perímetro es toda la orilla. Si todos los lados miden igual, sumar muchas veces lo mismo es multiplicar: 6 lados de 4 son 6 × 4 = 24.",
        otro: .init(titulo: "Una L a la que le faltan dos medidas", pasos: [
            .init("De ancho hay 8 abajo y 3 arriba. Resta.", "8 − 3 = 5"),
            .init("De alto hay 6 de un lado y 2 del otro. Resta.", "6 − 2 = 4"),
            .init("Suma los seis lados. Primero tres…", "8 + 2 + 5 = 15"),
            .init("…y luego los otros.", "15 + 4 + 3 + 6 = 28"),
            .init("El rectángulo completo también mide 28: solo doblaste el listón.", "8 + 6 + 8 + 6 = 28"),
        ]),
        palabras: ["perímetro", "regular", "orilla"], tambien: ["contorno", "cerca", "marco", "sumar lados", "rodear"])

    private static let pi = Pagina(
        clase: "¿Qué es π?",
        ejemplo: .init(titulo: "Encuentra π con un hilo", pasos: [
            .init("Rodea un círculo con hilo y estíralo. Esa es su orilla."),
            .init("Acomoda diámetros junto al hilo. Caben tres.", "3 diámetros"),
            .init("Sobra un pedacito, más o menos 0.14.", "3 + 0.14 = 3.14"),
        ]),
        porque: "Si el círculo crece, crecen su orilla y su diámetro. Por eso el número que los une es el mismo en una moneda y en un planeta: π.",
        otro: .init(titulo: "Comprueba con dos círculos", pasos: [
            .init("Orilla de 31.4 y diámetro de 10. Divide.", "31.4 ÷ 10 = 3.14"),
            .init("Orilla de 314 y diámetro de 100. Divide.", "314 ÷ 100 = 3.14"),
            .init("Sale lo mismo. Sus decimales siguen sin fin; usamos dos."),
        ]),
        palabras: ["pi", "orilla", "diámetro", "decimales"], tambien: ["3.14", "3.1416", "número pi", "circunferencia"])

    private static let circunferencia = Pagina(
        clase: "La vuelta completa",
        ejemplo: .init(titulo: "Una fuente con radio de 5 m", pasos: [
            .init("Saca el diámetro.", "2 × 5 = 10"),
            .init("Multiplícalo por π.", "3.14 × 10 = 31.4"),
            .init("Eso mide su orilla: 31.4 metros."),
        ]),
        porque: "El diámetro cabe π veces en la orilla; por eso la orilla es π × diámetro. Como el diámetro son dos radios, también se escribe 2 × π × radio.",
        otro: .init(titulo: "¿Qué tan ancho es un árbol?", pasos: [
            .init("Mide su orilla con una cinta.", "94.2 cm"),
            .init("Al revés, divide entre π.", "94.2 ÷ 3.14 = 30"),
            .init("Mide 30 cm de lado a lado, y no hubo que cortarlo."),
            .init("¿La orilla de media pizza? Media vuelta, más el corte.", "47.1 + 30 = 77.1"),
        ]),
        palabras: ["π × diámetro", "vuelta", "divide"], tambien: ["perímetro del círculo", "circunferencia", "longitud", "fórmula", "llanta"])

    private static let rectangulo = Pagina(
        clase: "Las losetas",
        ejemplo: .init(titulo: "¿Cuánto cubre un patio de 5 m por 3 m?", pasos: [
            .init("Mira cuántas losetas de 1 metro caben en una fila.", "5"),
            .init("Mira cuántas filas hay.", "3"),
            .init("Multiplica: base por altura.", "5 × 3 = 15"),
            .init("Son 15 metros cuadrados.", "15 m²"),
        ]),
        porque: "Contar una por una cansa. Como todas las filas son iguales, sumar 5 + 5 + 5 es lo mismo que 5 × 3. Eso es base × altura.",
        otro: .init(titulo: "Misma orilla, distinta área", pasos: [
            .init("Un patio de 5 por 3 lleva 16 m de listón.", "5 + 3 + 5 + 3 = 16"),
            .init("Uno de 7 por 1, también.", "7 + 1 + 7 + 1 = 16"),
            .init("Pero en el primero caben 15 losetas…", "5 × 3 = 15"),
            .init("…y en el otro, solo 7.", "7 × 1 = 7"),
        ]),
        palabras: ["área", "base", "altura", "metros cuadrados"], tambien: ["rectángulo", "cuadrado", "superficie", "cubrir", "m²"])

    private static let romboide = Pagina(
        clase: "Corta y mueve",
        ejemplo: .init(titulo: "Un romboide de base 6 y altura 4", pasos: [
            .init("Corta derechito el triángulo de una orilla."),
            .init("Muévelo al otro lado: queda un rectángulo."),
            .init("Tiene la misma base y la misma altura.", "6 × 4 = 24"),
        ]),
        porque: "Al cortar y mover no quitas ni pones nada: cubre lo mismo. Es como una pila de cuadernos; si la empujas de lado, son los mismos cuadernos.",
        otro: .init(titulo: "Cuidado con el lado inclinado", pasos: [
            .init("El lado inclinado mide 5. No se usa para el área."),
            .init("La altura cae derechita, a 90° de la base.", "4"),
            .init("Si lo acuestas y la altura baja a 2, cubre menos.", "6 × 2 = 12"),
        ]),
        palabras: ["romboide", "altura", "inclinado"], tambien: ["paralelogramo", "área", "base por altura", "90°"])

    private static let triangulo = Pagina(
        clase: "La mitad de un romboide",
        ejemplo: .init(titulo: "Un triángulo de base 6 y altura 4", pasos: [
            .init("Con otro igual, de cabeza, haces un romboide."),
            .init("El romboide cubre base por altura.", "6 × 4 = 24"),
            .init("Tu triángulo es la mitad.", "24 ÷ 2 = 12"),
        ]),
        porque: "Se divide entre 2 porque dos triángulos iguales siempre hacen un romboide. Así no tienes que memorizar la fórmula: la puedes dibujar.",
        otro: .init(titulo: "Un triángulo rectángulo de 3, 4 y 5", pasos: [
            .init("Busca los dos lados que hacen la esquina de 90°.", "4 y 3"),
            .init("Uno es la base y el otro, la altura.", "4 × 3 = 12"),
            .init("Saca la mitad. El 5 no se usa.", "12 ÷ 2 = 6"),
        ]),
        palabras: ["triángulo", "la mitad", "base por altura"], tambien: ["área del triángulo", "entre 2", "fórmula"])

    private static let trapecio = Pagina(
        clase: "Dos trapecios juntos",
        ejemplo: .init(titulo: "Bases de 7 y 3, y altura de 4", pasos: [
            .init("Suma las dos bases.", "7 + 3 = 10"),
            .init("Multiplica por la altura: eso cubren dos trapecios.", "10 × 4 = 40"),
            .init("Saca la mitad: uno solo.", "40 ÷ 2 = 20"),
        ]),
        porque: "Dos trapecios iguales, uno de cabeza, hacen un romboide. Su base es la mayor más la menor. Por eso las bases van entre paréntesis: se suman primero.",
        otro: .init(titulo: "El mismo, partido en triángulos", pasos: [
            .init("Traza una diagonal. Uno tiene la base mayor.", "7 × 4 ÷ 2 = 14"),
            .init("El otro tiene la base menor.", "3 × 4 ÷ 2 = 6"),
            .init("Súmalos: da lo mismo.", "14 + 6 = 20"),
        ]),
        palabras: ["trapecio", "base mayor", "base menor", "paréntesis"], tambien: ["área del trapecio", "fórmula", "suma de bases"])

    private static let rombo = Pagina(
        clase: "El rombo y sus diagonales",
        ejemplo: .init(titulo: "Un rombo con diagonales de 8 y 6", pasos: [
            .init("Enciérralo en un rectángulo de 8 por 6.", "8 × 6 = 48"),
            .init("El rombo ocupa la mitad.", "48 ÷ 2 = 24"),
            .init("Diagonal por diagonal, entre 2.", "8 × 6 ÷ 2 = 24"),
        ]),
        porque: "Las diagonales parten el rectángulo en 8 triángulos iguales: 4 quedan adentro del rombo y 4 afuera. Por eso el rombo es la mitad.",
        otro: .init(titulo: "El mismo rombo, como romboide", pasos: [
            .init("Apóyalo en un lado: esa es la base.", "5"),
            .init("Mide su altura.", "4.8"),
            .init("Base por altura: da lo mismo.", "5 × 4.8 = 24"),
            .init("El papalote se mide con sus dos palitos, igual que el rombo.", "6 × 10 ÷ 2 = 30"),
        ]),
        palabras: ["rombo", "diagonales", "papalote"], tambien: ["área del rombo", "deltoide", "cometa", "fórmula"])

    private static let poligonos = Pagina(
        clase: "Figuras con muchos lados",
        ejemplo: .init(titulo: "Una sala en forma de L", pasos: [
            .init("Pártela en dos rectángulos."),
            .init("Saca el área de cada uno.", "8 × 2 = 16"),
            .init("El otro mide 3 por 4.", "3 × 4 = 12"),
            .init("Súmalas.", "16 + 12 = 28"),
        ]),
        porque: "Cualquier figura de lados rectos se puede partir en rectángulos y triángulos. No importa por dónde la cortes: los pedazos siempre suman lo mismo.",
        otro: .init(titulo: "Un hexágono de lado 4 y apotema 3.5", pasos: [
            .init("El apotema va del centro a la mitad de un lado.", "3.5"),
            .init("Un triángulo de los 6.", "4 × 3.5 ÷ 2 = 7"),
            .init("Los seis.", "6 × 7 = 42"),
            .init("De un jalón: perímetro por apotema, entre 2.", "24 × 3.5 ÷ 2 = 42"),
        ]),
        palabras: ["apotema", "regular", "perímetro", "rectángulos"], tambien: ["polígonos", "hexágono", "pentágono", "figuras compuestas", "irregular"])

    private static let circulo = Pagina(
        clase: "El círculo en rebanadas",
        ejemplo: .init(titulo: "Una pizza con radio de 10 cm", pasos: [
            .init("Multiplica radio por radio.", "10 × 10 = 100"),
            .init("Multiplica por π.", "3.14 × 100 = 314"),
            .init("Cubre 314 centímetros cuadrados."),
        ]),
        porque: "Si acomodas las rebanadas en fila, casi hacen un rectángulo. De alto mide un radio y de largo, media orilla: π × radio. Su área es π × radio × radio.",
        otro: .init(titulo: "¿Y con el doble de radio?", pasos: [
            .init("Radio por radio.", "20 × 20 = 400"),
            .init("Por π.", "3.14 × 400 = 1256"),
            .init("Compara con la chica: es 4 veces más, no 2.", "1256 ÷ 314 = 4"),
            .init("Crece a lo ancho y también a lo alto.", "2 × 2 = 4"),
        ]),
        palabras: ["rebanadas", "radio por radio", "media orilla"], tambien: ["área del círculo", "pi por radio al cuadrado", "fórmula", "r²"])

    private static let decidir = Pagina(
        clase: "¿Listón o losetas?",
        ejemplo: .init(titulo: "Una cancha de 20 m por 10 m", pasos: [
            .init("¿Ponerle pasto? Cubres: va el área.", "20 × 10 = 200"),
            .init("Son 200 metros cuadrados.", "200 m²"),
            .init("¿Ponerle cerca? Rodeas: va la orilla.", "20 + 10 + 20 + 10 = 60"),
            .init("Son 60 metros.", "60 m"),
        ]),
        porque: "Rodear usa una medida y sale en metros. Cubrir multiplica dos medidas y sale en metros cuadrados. El π no cuenta: es un número, no una medida.",
        otro: .init(titulo: "Un jardín de 10 m × 10 m con alberca", pasos: [
            .init("Todo el jardín.", "10 × 10 = 100"),
            .init("La alberca tiene radio de 5. Radio por radio.", "5 × 5 = 25"),
            .init("Por π.", "3.14 × 25 = 78.5"),
            .init("El pasto es todo menos la alberca.", "100 − 78.5 = 21.5"),
        ]),
        palabras: ["rodeo", "cubro", "metros", "metros cuadrados"], tambien: ["perímetro o área", "cuál uso", "decidir", "problemas"])
}
