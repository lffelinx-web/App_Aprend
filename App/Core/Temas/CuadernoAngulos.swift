/// El capítulo de Ángulos y trazos en el cuaderno. Dice lo mismo que las clases, con los mismos ejemplos.
extension TemaAngulos {
    static let cuaderno: [Pagina] = [angulo, grados, transportador, nombres, completan, cruzan, compas, mitad, partir, copiar, corto, paralelas]

    private static let angulo = Pagina(
        clase: "¿Qué es un ángulo?",
        ejemplo: .init(titulo: "¿Cuál de dos ángulos es más grande?", pasos: [
            .init("Busca la punta de donde salen los dos lados. Es el vértice."),
            .init("Fíjate cuánto se abren desde ahí. No mires qué tan largos son."),
            .init("El que se abre más es el más grande.", "más abierto"),
        ]),
        porque: "El ángulo es lo que gira un lado, no lo que mide. Si alargas los lados, siguen apuntando igual. Por eso crecen los lados, pero no el ángulo.",
        otro: .init(titulo: "¿Y si está volteado?", pasos: [
            .init("Gira la hoja hasta que un lado te quede acostado."),
            .init("El ángulo se abre lo mismo de lado, de cabeza o parado.", "es el mismo"),
        ]),
        palabras: ["ángulo", "vértice", "lados"], tambien: ["abertura", "geometría", "giro"])

    private static let grados = Pagina(
        clase: "¿Cuántos grados?",
        ejemplo: .init(titulo: "De la vuelta completa a la esquina", pasos: [
            .init("Una vuelta completa se parte en 360 pedacitos: son grados.", "360°"),
            .init("Media vuelta es la mitad. Es el ángulo llano.", "360° ÷ 2 = 180°"),
            .init("Un cuarto de vuelta es la mitad de eso. Es el recto.", "180° ÷ 2 = 90°"),
        ]),
        porque: "360 se reparte fácil: entre 2, 3, 4, 5, 6 y muchos más, y siempre sale exacto. Con 100, un tercio de vuelta no saldría exacto.",
        otro: .init(titulo: "¿Cómo se llama cada uno?", pasos: [
            .init("Compáralo con una esquina. Si se abre menos, es agudo.", "45° < 90°"),
            .init("Si se abre igual, es recto. Se marca con un cuadrito.", "90°"),
            .init("Si se abre más, es obtuso.", "130° > 90°"),
            .init("Si se abre media vuelta, es llano.", "180°"),
        ]),
        palabras: ["grados", "recto", "agudo", "obtuso", "llano"], tambien: ["tipos de ángulos", "clasificar", "vuelta", "medir"])

    private static let transportador = Pagina(
        clase: "El transportador",
        ejemplo: .init(titulo: "Mide un ángulo", pasos: [
            .init("Pon el centro del transportador en el vértice."),
            .init("Acomoda la línea de abajo sobre un lado."),
            .init("Busca la fila que tiene el 0 en ese lado.", "0, 10, 20, 30…"),
            .init("Síguela hasta el otro lado y lee.", "60°"),
        ]),
        porque: "Hay dos filas para que puedas medir desde la derecha o desde la izquierda. La que empieza en 0 sobre tu lado cuenta justo lo que se abrió.",
        otro: .init(titulo: "Revisa si leíste la fila correcta", pasos: [
            .init("Antes de leer, mira: ¿se abre menos o más que una esquina?"),
            .init("Si es agudo, mide menos de 90°.", "60° < 90°"),
            .init("Si te salió 120°, leíste la otra fila.", "120° > 90°"),
        ]),
        palabras: ["transportador", "centro", "fila"], tambien: ["medir ángulos", "grados", "instrumento", "geometría"])

    private static let nombres = Pagina(
        clase: "Puntos, rectas y nombres",
        ejemplo: .init(titulo: "Ponle nombre a un ángulo", pasos: [
            .init("Ponle una letra mayúscula al vértice.", "B"),
            .init("Ponle otra letra a cada lado.", "A y C"),
            .init("Escribe las tres, con el vértice en medio.", "∠ABC"),
            .init("Al revés también es el mismo ángulo.", "∠CBA"),
        ]),
        porque: "En una figura puede haber varios ángulos. Con el nombre, todos saben de cuál hablas. La letra de en medio dice dónde está el vértice.",
        otro: .init(titulo: "Las tres rayas", pasos: [
            .init("Con principio y fin: segmento.", "de A a B"),
            .init("Empieza en un punto y no termina: semirrecta.", "de A, sin fin"),
            .init("No termina hacia ningún lado: recta.", "sin fin"),
        ]),
        palabras: ["punto", "segmento", "recta", "semirrecta"], tambien: ["rayo", "notación", "letras", "geometría"])

    private static let completan = Pagina(
        clase: "Los que se completan",
        ejemplo: .init(titulo: "Una esquina partida: un pedazo mide 60°", pasos: [
            .init("Los dos pedazos juntos hacen una esquina.", "90°"),
            .init("Quita el que ya sabes.", "90° − 60° = 30°"),
            .init("Comprueba juntándolos. Son complementarios.", "60° + 30° = 90°"),
        ]),
        porque: "Los pedazos llenan la esquina o la línea sin dejar huecos. Si sabes el total y una parte, lo que falta es la otra. Es una resta.",
        otro: .init(titulo: "Una línea partida: un pedazo mide 120°", pasos: [
            .init("Los dos juntos hacen una línea.", "180°"),
            .init("Quita el que ya sabes. Son suplementarios.", "180° − 120° = 60°"),
            .init("Para acordarte: C de cuadrito, 90°. S de sigue derecho, 180°."),
        ]),
        palabras: ["complementarios", "suplementarios", "complemento", "suplemento"], tambien: ["ángulo que falta", "adyacentes", "restar"])

    private static let cruzan = Pagina(
        clase: "Rectas que se cruzan",
        ejemplo: .init(titulo: "Uno mide 40°. ¿Y los otros tres?", pasos: [
            .init("El de junto completa una línea con él.", "180° − 40° = 140°"),
            .init("El de enfrente mide igual: 40°."),
            .init("El último está enfrente del de 140°: también mide 140°."),
            .init("Comprueba: dos líneas completas hacen una vuelta.", "180° + 180° = 360°"),
        ]),
        porque: "A los dos de enfrente les falta lo mismo para hacer una línea con el de en medio. Si les falta lo mismo, miden igual.",
        otro: .init(titulo: "Uno mide 65°", pasos: [
            .init("El de enfrente es opuesto por el vértice: igual.", "65°"),
            .init("Los de junto completan 180°.", "180° − 65° = 115°"),
            .init("Si uno mide 90°, los cuatro miden 90°.", "180° − 90° = 90°"),
        ]),
        palabras: ["opuestos por el vértice", "de enfrente"], tambien: ["adyacentes", "rectas secantes", "ángulo que falta"])

    private static let compas = Pagina(
        clase: "El compás guarda medidas",
        ejemplo: .init(titulo: "Copia el segmento AB sin medirlo", pasos: [
            .init("Clava la punta en A y abre el compás hasta B.", "AB"),
            .init("Levántalo sin cerrarlo. Ahí va guardada la medida."),
            .init("Clávalo en C y traza un arquito que corte la raya."),
            .init("Donde corta, marca D. Miden igual: son congruentes.", "CD = AB"),
        ]),
        porque: "Mientras no muevas la abertura, la punta y el lápiz están siempre igual de lejos. No lees ningún número, así que no hay forma de leerlo mal.",
        otro: .init(titulo: "El círculo sale de lo mismo", pasos: [
            .init("Abre el compás 5 cm y clávalo en el centro.", "5 cm"),
            .init("Da la vuelta completa."),
            .init("Todos los puntos del círculo quedan a 5 cm del centro."),
        ]),
        palabras: ["compás", "congruentes", "círculo"], tambien: ["radio", "circunferencia", "copiar", "trazos", "construcción"])

    private static let mitad = Pagina(
        clase: "La mitad justa",
        ejemplo: .init(titulo: "Traza la mediatriz de AB", pasos: [
            .init("Clava en A y abre más de la mitad. Traza un arco grande."),
            .init("Con la misma abertura, clava en B y traza otro."),
            .init("Los arcos se cruzan dos veces. Une los cruces con la regla."),
            .init("Donde corta a AB está la mitad: el punto medio, M.", "AM = MB"),
        ]),
        porque: "Usaste la misma abertura en A y en B, así que cada cruce está igual de lejos de los dos. Y toda la raya que los une, también.",
        otro: .init(titulo: "¿Para qué sirve?", pasos: [
            .init("Para partir a la mitad. Si AB mide 14 cm, AM mide 7.", "14 ÷ 2 = 7"),
            .init("Para hacer un ángulo recto: cae derecha sobre AB.", "90°"),
            .init("Para hallar un lugar igual de lejos de dos casas: está en la mediatriz."),
        ]),
        palabras: ["mediatriz", "punto medio"], tambien: ["trazos", "construcción", "equidistante", "mitad de un segmento", "compás"])

    private static let partir = Pagina(
        clase: "Partir un ángulo en dos",
        ejemplo: .init(titulo: "Traza la bisectriz de un ángulo", pasos: [
            .init("Clava en el vértice y traza un arco que corte los dos lados.", "P y Q"),
            .init("Clava en P y traza un arco adentro del ángulo."),
            .init("Con la misma abertura, haz otro desde Q. Se cruzan en R.", "R"),
            .init("Une el vértice con R. Quedan dos pedazos iguales."),
        ]),
        porque: "P y Q están igual de lejos del vértice, y R está igual de lejos de P y de Q. Los dos lados del dibujo son iguales, y la raya pasa justo en medio.",
        otro: .init(titulo: "Con grados", pasos: [
            .init("La bisectriz de uno de 60° deja dos de 30°.", "60° ÷ 2 = 30°"),
            .init("Al revés: si la mitad mide 35°, el completo mide 70°.", "35° × 2 = 70°"),
            .init("La bisectriz parte ángulos; la mediatriz parte segmentos."),
        ]),
        palabras: ["bisectriz"], tambien: ["trazos", "construcción", "mitad de un ángulo", "compás"])

    private static let copiar = Pagina(
        clase: "Copiar un ángulo",
        ejemplo: .init(titulo: "Copia el ángulo A en el punto B", pasos: [
            .init("Clava en A y traza un arco que corte los dos lados.", "P y Q"),
            .init("Con la misma abertura, clava en B y corta la raya: ahí va R.", "R"),
            .init("Ahora mide con el compás de P a Q.", "PQ"),
            .init("Clávalo en R y corta el arco. Ahí va S.", "RS = PQ"),
            .init("Une B con S. Es el mismo ángulo."),
        ]),
        porque: "Los dos arcos son iguales, y de P a Q hay lo mismo que de R a S. Si abre lo mismo a la misma distancia, es el mismo ángulo.",
        otro: .init(titulo: "¿Qué abertura cambia y cuál no?", pasos: [
            .init("Los dos primeros arcos llevan la misma. Si no, la copia sale mal."),
            .init("Solo la cambias una vez, para medir de P a Q.", "PQ"),
            .init("Si A mide 50°, la copia también. Son ángulos congruentes.", "50°"),
        ]),
        palabras: ["congruentes", "arco"], tambien: ["trazos", "construcción", "reproducir", "compás"])

    private static let corto = Pagina(
        clase: "El camino más corto",
        ejemplo: .init(titulo: "Traza la perpendicular desde P a una recta", pasos: [
            .init("Clava en P y traza un arco que corte la recta dos veces.", "A y B"),
            .init("Desde A y desde B, haz el mismo arco. Se cruzan abajo."),
            .init("Une P con el cruce. Cae derecho, a 90°.", "90°"),
        ]),
        porque: "A y B están igual de lejos de P: el trazo es la mediatriz de AB, y por eso hace 90°. Cualquier otro camino va chueco y es más largo.",
        otro: .init(titulo: "Casos que te pueden tocar", pasos: [
            .init("¿A qué distancia está P? Mide solo el camino que cae derecho.", "distancia"),
            .init("Si P está sobre la recta, marca A y B a los dos lados, con la misma abertura."),
            .init("Luego traza la mediatriz de AB: pasa por P.", "90°"),
        ]),
        palabras: ["perpendicular", "distancia"], tambien: ["trazos", "construcción", "ángulo recto", "altura", "compás"])

    private static let paralelas = Pagina(
        clase: "Rectas que no se tocan",
        ejemplo: .init(titulo: "Traza una paralela a AB que pase por P", pasos: [
            .init("Abre el compás de A a B. Clávalo en P y traza un arco.", "AB"),
            .init("Ahora ábrelo de A a P. Clávalo en B y corta ese arco.", "AP"),
            .init("Donde se cruzan está D. Une P con D.", "PD"),
        ]),
        porque: "De A a P y de B a D diste el mismo paso, así que subiste igual de los dos lados. Por eso la nueva recta siempre queda a la misma distancia.",
        otro: .init(titulo: "¿Son paralelas o no?", pasos: [
            .init("Mide la distancia entre ellas en dos lugares."),
            .init("Si da lo mismo, son paralelas.", "4 = 4"),
            .init("Si cambia, se van acercando y algún día se tocan.", "6 > 4"),
        ]),
        palabras: ["paralelas", "misma distancia"], tambien: ["trazos", "construcción", "rectas", "compás"])
}
