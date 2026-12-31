/// El capítulo de Números con signo en el cuaderno. Dice lo mismo que las clases, con los mismos ejemplos.
extension TemaSignos {
    static let cuaderno: [Pagina] = [bajoCero, mayor, desdeAbajo, sumaNegativo, cruzar, restaNegativo, deudas, negativos, repartida, comprobada, vida]

    private static let bajoCero = Pagina(
        clase: "¿Qué hay abajo del cero?",
        ejemplo: .init(titulo: "Está a 3 grados y baja 5", pasos: [
            .init("Baja de uno en uno hasta el cero. Ya bajaste 3.", "2, 1, 0"),
            .init("Todavía faltan 2. Sigue contando, pero con signo menos.", "−1, −2"),
            .init("Quedó en 2 grados bajo cero. Se lee «menos dos».", "−2"),
        ]),
        porque: "El cero no es el final: es de donde se cuenta. Hacia arriba están los positivos y hacia abajo, los negativos. El signo menos avisa de qué lado estás.",
        otro: .init(titulo: "¿Cómo se escribe cada uno?", pasos: [
            .init("5 grados bajo cero: está abajo, lleva signo.", "−5"),
            .init("8 grados sobre cero: está arriba. También puede ser +8.", "8"),
            .init("3 metros bajo el mar: el nivel del mar es el cero.", "−3"),
        ]),
        palabras: ["negativos", "positivos", "bajo cero"], tambien: ["números enteros", "números con signo", "temperatura", "termómetro"])

    private static let mayor = Pagina(
        clase: "¿Cuál es mayor?",
        ejemplo: .init(titulo: "¿Cuál es mayor, −2 o −5?", pasos: [
            .init("Búscalos en la recta. El −2 está más arriba, así que es el mayor."),
            .init("Escribe el signo. Se abre hacia el mayor y la punta señala al más chico.", "−2 > −5"),
            .init("Léelo: menos 2 es mayor que menos 5."),
            .init("Al revés también se puede: menos 5 es menor que menos 2.", "−5 < −2"),
        ]),
        porque: "Abajo del cero, más lejos es más chico. A −5 grados hace más frío que a −2. Y si debes 5 pesos, estás peor que si debes 2.",
        otro: .init(titulo: "Ordena 2, −6, 0 y −3 de menor a mayor", pasos: [
            .init("El que está hasta abajo es el menor.", "−6"),
            .init("Ve subiendo. En la recta acostada, eso es ir a la derecha.", "−6 < −3 < 0 < 2"),
            .init("El 5 y el −5 están igual de lejos del cero, en lados contrarios. Son opuestos."),
        ]),
        palabras: ["mayor que", "menor que", "opuestos"], tambien: ["comparar", "ordenar", "recta numérica", "simétricos", "valor absoluto"])

    private static let desdeAbajo = Pagina(
        clase: "Subir desde abajo",
        ejemplo: .init(titulo: "Debes 4 pesos y te dan 6", pasos: [
            .init("Deber 4 es estar en −4. Te dan 6: se suma.", "−4 + 6"),
            .init("Los primeros 4 pagan la deuda y llegas al cero.", "−4 + 4 = 0"),
            .init("De los 6 te quedan 2.", "6 − 4 = 2"),
            .init("Con esos 2 subes al 2. Tienes 2 pesos.", "−4 + 6 = 2"),
        ]),
        porque: "La deuda y el dinero no se juntan: se descuentan. Serían 10 si los dos fueran dinero, pero 4 son deuda.",
        otro: .init(titulo: "¿Y si no alcanza? −7 + 3", pasos: [
            .init("Debes 7 y te dan 3. Subes 3 lugares, pero no llegas al cero."),
            .init("De los 7 que debías, pagaste 3.", "7 − 3 = 4"),
            .init("Todavía debes 4: sigues bajo cero.", "−7 + 3 = −4"),
        ]),
        palabras: ["deuda", "subir"], tambien: ["suma de enteros", "sumar un positivo", "leyes de los signos"])

    private static let sumaNegativo = Pagina(
        clase: "¿Y si sumas un negativo?",
        ejemplo: .init(titulo: "Tienes 2 pesos y debes 5", pasos: [
            .init("Juntar es sumar, y la deuda es un negativo. El paréntesis separa los signos.", "2 + (−5)"),
            .init("Sal del 2 y baja 5 lugares.", "1, 0, −1, −2, −3"),
            .init("Todavía debes 3 pesos.", "2 + (−5) = −3"),
        ]),
        porque: "Si juntas una deuda con lo que tienes, quedas con menos. Por eso sumar −5 y restar 5 llegan al mismo lugar: 2 + (−5) y 2 − 5 dan −3.",
        otro: .init(titulo: "Ya debías 1 y sumas otra deuda de 3", pasos: [
            .init("Escríbelo. Los dos son deuda.", "−1 + (−3)"),
            .init("Sal del −1 y baja 3 lugares.", "−2, −3, −4"),
            .init("Ahora debes 4: dos deudas son más deuda.", "−1 + (−3) = −4"),
        ]),
        palabras: ["paréntesis", "sumar un negativo"], tambien: ["suma de enteros", "leyes de los signos", "más por menos"])

    private static let cruzar = Pagina(
        clase: "Restar y cruzar el cero",
        ejemplo: .init(titulo: "Tienes 1 peso y compras algo de 4", pasos: [
            .init("Gastar es restar.", "1 − 4"),
            .init("Gastas tu peso y llegas al cero.", "1 − 1 = 0"),
            .init("De los 4 te faltan 3. Los quedas a deber.", "4 − 1 = 3"),
            .init("Bajaste 3 lugares más abajo del cero.", "1 − 4 = −3"),
        ]),
        porque: "La resta no se acaba en el cero. Si gastas más de lo que tienes, lo que falta es deuda, y la deuda se escribe con signo menos.",
        otro: .init(titulo: "Ya debías 2 y gastas otros 3", pasos: [
            .init("Sales del −2 y bajas 3 lugares.", "−2 − 3 = −5"),
            .init("Ojo con el orden. Si tienes 4 y gastas 1, te sobra.", "4 − 1 = 3"),
            .init("Si tienes 1 y gastas 4, te falta. Son opuestos: 3 y −3.", "1 − 4 = −3"),
        ]),
        palabras: ["restar", "opuestos"], tambien: ["resta de enteros", "no alcanza", "leyes de los signos"])

    private static let restaNegativo = Pagina(
        clase: "¿Y si restas un negativo?",
        ejemplo: .init(titulo: "Debes 5 pesos y te perdonan 3", pasos: [
            .init("Quitar es restar, y lo que te quitan es deuda.", "−5 − (−3)"),
            .init("Si te quitan deuda, quedas mejor: subes 3 lugares.", "−4, −3, −2"),
            .init("Ahora solo debes 2.", "−5 − (−3) = −2"),
        ]),
        porque: "La deuda te jalaba hacia abajo. Si te la quitan, subes. Por eso restar −3 y sumar 3 llegan al mismo lugar: −5\u{A0}−\u{A0}(−3) y −5\u{A0}+\u{A0}3 dan −2.",
        otro: .init(titulo: "¿Cuánto es 4 − (−2)?", pasos: [
            .init("Dos signos menos seguidos: estás quitando un negativo."),
            .init("Cámbialo por una suma.", "4 − (−2) = 4 + 2"),
            .init("Y resuelve.", "4 + 2 = 6"),
        ]),
        palabras: ["quitar", "restar un negativo"], tambien: ["resta de enteros", "menos por menos", "leyes de los signos"])

    private static let deudas = Pagina(
        clase: "Varias deudas iguales",
        ejemplo: .init(titulo: "Debes 2 pesos a cada uno de 3 amigos", pasos: [
            .init("Son 3 veces −2.", "3 × (−2)"),
            .init("«Veces» es repetir la suma.", "(−2) + (−2) + (−2)"),
            .init("En total debes 6 pesos.", "3 × (−2) = −6"),
        ]),
        porque: "Juntar varias deudas iguales da una deuda más grande. Por eso positivo por negativo da negativo. Y si volteas el orden, −2 × 3, también es −6.",
        otro: .init(titulo: "¿Cuánto es 8 × (−7)?", pasos: [
            .init("Primero multiplica sin ver los signos.", "8 × 7 = 56"),
            .init("Ahora el signo. Uno es negativo: el resultado también.", "8 × (−7) = −56"),
        ]),
        palabras: ["veces", "negativo"], tambien: ["multiplicación de enteros", "más por menos", "leyes de los signos"])

    private static let negativos = Pagina(
        clase: "Negativo por negativo",
        ejemplo: .init(titulo: "¿Cuánto es −4 × (−3)?", pasos: [
            .init("Multiplica sin ver los signos.", "4 × 3 = 12"),
            .init("Compara los signos. Los dos son negativos: son iguales."),
            .init("Signos iguales dan positivo.", "−4 × (−3) = 12"),
            .init("Si fueran distintos, daría negativo.", "−4 × 3 = −12"),
        ]),
        porque: "Si te quitan 3 deudas de 2 pesos, ya no debes esos 6: es como ganar 6. Eso dice −3 × (−2) = 6.",
        otro: .init(titulo: "También se ve en una lista", pasos: [
            .init("Con una deuda de 2, debes 2.", "1 × (−2) = −2"),
            .init("Con ninguna, no debes nada. Subió 2.", "0 × (−2) = 0"),
            .init("Si la lista sigue igual, vuelve a subir 2.", "−1 × (−2) = 2"),
            .init("Pero al sumar no se usa esta regla: dos deudas son más deuda.", "−4 + (−3) = −7"),
        ]),
        palabras: ["signos iguales", "signos distintos"], tambien: ["multiplicación de enteros", "menos por menos", "leyes de los signos", "regla de los signos"])

    private static let repartida = Pagina(
        clase: "Repartir una deuda",
        ejemplo: .init(titulo: "3 amigos se reparten una deuda de 12", pasos: [
            .init("Es una deuda entre 3.", "−12 ÷ 3"),
            .init("Divide sin ver los signos.", "12 ÷ 3 = 4"),
            .init("Son distintos: negativo. A cada uno le tocan 4 de deuda.", "−12 ÷ 3 = −4"),
            .init("Junta las 3 deudas: vuelve la de 12.", "3 × (−4) = −12"),
        ]),
        porque: "Dividir es la pregunta al revés: ¿3 por cuánto da −12? Por −4. Como dividir y multiplicar van juntos, los signos funcionan igual.",
        otro: .init(titulo: "¿Cómo se lee −12 ÷ (−3)?", pasos: [
            .init("Pregunta: ¿cuántas deudas de 3 hay en una de 12?"),
            .init("Hay 4: las juntas y dan la de 12.", "−3 × 4 = −12"),
            .init("Signos iguales: positivo.", "−12 ÷ (−3) = 4"),
        ]),
        palabras: ["dividir", "contrarias"], tambien: ["división de enteros", "leyes de los signos", "regla de los signos"])

    private static let comprobada = Pagina(
        clase: "Comprueba tu división",
        ejemplo: .init(titulo: "¿−20 ÷ (−4) es 5?", pasos: [
            .init("Toma lo que te salió.", "5"),
            .init("Multiplícalo por el número entre el que dividiste.", "5 × (−4) = −20"),
            .init("¿Dio el primero? Sí, −20: está bien.", "−20 ÷ (−4) = 5"),
        ]),
        porque: "Dividir y multiplicar son contrarias, como ir y regresar por el mismo camino. Si divides y luego multiplicas por lo mismo, debes volver a donde empezaste.",
        otro: .init(titulo: "¿Y si puse −5?", pasos: [
            .init("Haz lo mismo con el −5.", "−5 × (−4) = 20"),
            .init("Empezaste en −20 y llegaste a 20: no regresaste."),
            .init("Hay un error. Aquí era el signo.", "−20 ÷ (−4) = 5"),
        ]),
        palabras: ["comprobar", "de regreso"], tambien: ["comprobación", "revisar", "división"])

    private static let vida = Pagina(
        clase: "Negativos en la vida real",
        ejemplo: .init(titulo: "Un buzo a −4 metros sube 3 y baja 5", pasos: [
            .init("Escribe la historia en orden. Subir se suma y bajar se resta.", "−4 + 3 − 5"),
            .init("Resuelve de izquierda a derecha. Primero sube.", "−4 + 3 = −1"),
            .init("Después baja.", "−1 − 5 = −6"),
            .init("Contesta con la historia: quedó 6 metros bajo el mar."),
        ]),
        porque: "La cuenta es la historia escrita con números. Por eso primero lees todo, decides qué es el cero, y ves si cada cambio te sube o te baja.",
        otro: .init(titulo: "El mismo buzo, por otro camino", pasos: [
            .init("Junta primero los cambios: subir 3 y bajar 5 es bajar 2.", "3 − 5 = −2"),
            .init("Ahora sal de donde estaba.", "−4 − 2 = −6"),
            .init("Llegas a lo mismo. Hay más de un camino correcto."),
        ]),
        palabras: ["nivel del mar", "historia"], tambien: ["problemas", "temperatura", "deber", "ganar", "perder"])
}
