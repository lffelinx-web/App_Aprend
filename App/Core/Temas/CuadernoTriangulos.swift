/// El capítulo de Triángulos y cuadriláteros en el cuaderno. Dice lo mismo que las clases, con los mismos ejemplos.
extension TemaTriangulos {
    static let cuaderno: [Pagina] = [partes, cierran, porLados, porAngulos, juntan, falta, tresLados, otrosDatos, alturas, medianas, circulos, cuatro, familia, diagonales, juntanCuatro]

    private static let partes = Pagina(
        clase: "Tres lados, tres ángulos",
        ejemplo: .init(titulo: "Revisa si una figura es un triángulo", pasos: [
            .init("Cuenta sus lados. Tienen que ser tres.", "3 lados"),
            .init("Mira que los tres sean derechos. Si uno es curvo, no es."),
            .init("Mira que cierre en sus tres puntas, los vértices.", "A, B y C"),
            .init("Nómbralo con sus vértices. Puedes empezar por cualquiera.", "△ABC o △BCA"),
        ]),
        porque: "Con tres palitos unidos por las puntas, nada se mueve. Con cuatro, la figura se ladea. Por eso los puentes y las torres llevan triángulos.",
        otro: .init(titulo: "¿Qué lado está enfrente de A?", pasos: [
            .init("Busca los lados que tocan a A. Llevan su letra.", "AB y CA"),
            .init("El que sobra no la lleva: está enfrente.", "BC"),
            .init("Si el ángulo A se abre más, el lado de enfrente crece."),
        ]),
        palabras: ["triángulo", "vértices", "lados", "enfrente"], tambien: ["partes", "geometría", "figura", "opuesto"])

    private static let cierran = Pagina(
        clase: "¿Siempre cierran?",
        ejemplo: .init(titulo: "¿Sale un triángulo con 6, 4 y 3?", pasos: [
            .init("Busca el lado más largo.", "6"),
            .init("Suma los otros dos, los cortos.", "4 + 3 = 7"),
            .init("Compara. Los cortos deben ganarle al largo.", "7 > 6"),
            .init("Le ganan: sí cierra."),
        ]),
        porque: "Ir derecho siempre es más corto que dar la vuelta. El lado largo va derecho y los otros dos dan la vuelta: juntos tienen que medir más.",
        otro: .init(titulo: "¿Y con 7, 4 y 3?", pasos: [
            .init("El más largo mide 7. Suma los cortos.", "4 + 3 = 7"),
            .init("Son iguales: no le ganan.", "7 = 7"),
            .init("Los cortos se acuestan sobre el largo. Queda una raya."),
        ]),
        palabras: ["cierran", "cortos", "largo"], tambien: ["desigualdad del triángulo", "existe", "medidas", "palitos"])

    private static let porLados = Pagina(
        clase: "Por sus lados",
        ejemplo: .init(titulo: "Ponle nombre a uno de 6, 6 y 4", pasos: [
            .init("Cuenta cuántos lados miden igual.", "6 = 6"),
            .init("Son dos: es isósceles.", "isósceles"),
            .init("El lado distinto es su base.", "4"),
            .init("Los dos ángulos de la base también son iguales."),
        ]),
        porque: "Un ángulo más abierto tiene enfrente un lado más largo. Si dos lados miden igual, los ángulos de enfrente se abren igual.",
        otro: .init(titulo: "Los tres nombres", pasos: [
            .init("Tres lados iguales: equilátero.", "5, 5 y 5"),
            .init("Dos lados iguales: isósceles.", "6, 6 y 4"),
            .init("Los tres distintos: escaleno.", "7, 4 y 6"),
        ]),
        palabras: ["equilátero", "isósceles", "escaleno", "base"], tambien: ["tipos de triángulos", "clasificar", "lados iguales"])

    private static let porAngulos = Pagina(
        clase: "Por sus ángulos",
        ejemplo: .init(titulo: "Ponle nombre a uno de 110°, 40° y 30°", pasos: [
            .init("Busca el ángulo más abierto. Ese manda.", "110°"),
            .init("Compáralo con una esquina.", "110° > 90°"),
            .init("Se abre más: es obtusángulo.", "obtusángulo"),
        ]),
        porque: "Solo cabe un ángulo recto o uno obtuso. Con dos rectos, los lados subirían paralelos y nunca se juntarían. Por eso basta con mirar el más abierto.",
        otro: .init(titulo: "Los tres nombres", pasos: [
            .init("El más abierto mide justo 90°: rectángulo.", "90°, 60° y 30°"),
            .init("El más abierto pasa de 90°: obtusángulo.", "110°, 40° y 30°"),
            .init("Ni el más abierto llega a 90°: acutángulo.", "50°, 60° y 70°"),
            .init("También lleva su nombre por lados, como isósceles."),
        ]),
        palabras: ["rectángulo", "obtusángulo", "acutángulo"], tambien: ["tipos de triángulos", "clasificar", "ángulo recto", "agudo", "obtuso"])

    private static let juntan = Pagina(
        clase: "Los tres juntan 180°",
        ejemplo: .init(titulo: "Compruébalo con papel", pasos: [
            .init("Recorta un triángulo, el que quieras, y pinta sus tres puntas."),
            .init("Corta las tres puntas y ponlas juntas, punta con punta."),
            .init("Abajo queda una línea derecha. Una línea mide 180°.", "180°"),
        ]),
        porque: "Pasa un lápiz por los tres lados, girándolo en cada esquina. Sale mirando a la derecha y termina mirando a la izquierda: dio media vuelta, 180°.",
        otro: .init(titulo: "¿Pueden ser 50°, 60° y 70°?", pasos: [
            .init("Suma los primeros dos.", "50° + 60° = 110°"),
            .init("Suma el tercero.", "110° + 70° = 180°"),
            .init("Juntan 180°: sí pueden ser de un triángulo."),
            .init("Uno gigante junta lo mismo: crecen sus lados, no sus ángulos."),
        ]),
        palabras: ["180°", "media vuelta", "puntas"], tambien: ["suma de ángulos", "ángulos interiores", "triángulo"])

    private static let falta = Pagina(
        clase: "El ángulo que falta",
        ejemplo: .init(titulo: "Dos miden 70° y 60°. ¿Y el otro?", pasos: [
            .init("Suma los dos que ya sabes.", "70° + 60° = 130°"),
            .init("Réstalos de lo que juntan los tres.", "180° − 130° = 50°"),
            .init("Comprueba sumando los tres.", "70° + 60° + 50° = 180°"),
        ]),
        porque: "Los tres ángulos siempre juntan 180°. Si ya sabes dos, lo que falta para llegar a 180 solo puede ser el tercero.",
        otro: .init(titulo: "Isósceles: el de arriba mide 40°", pasos: [
            .init("Quita el que ya sabes.", "180° − 40° = 140°"),
            .init("Eso es de los dos de la base, que son iguales."),
            .init("Repártelo entre los dos.", "140° ÷ 2 = 70°"),
            .init("Si es rectángulo, los otros dos juntan 90°.", "90° − 35° = 55°"),
        ]),
        palabras: ["suma", "falta", "complementarios"], tambien: ["restar", "ecuación", "ángulos interiores", "isósceles"])

    private static let tresLados = Pagina(
        clase: "Trázalo con sus 3 lados",
        ejemplo: .init(titulo: "Lados de 6, 5 y 4 cm", pasos: [
            .init("Revisa que cierre.", "5 + 4 > 6"),
            .init("Traza el más largo con la regla. Es la base BC.", "6 cm"),
            .init("Abre el compás 5 cm, clava en B y traza un arco.", "5 cm desde B"),
            .init("Ábrelo 4 cm, clava en C y traza otro arco.", "4 cm desde C"),
            .init("Donde se cruzan está A. Únela con B y con C."),
        ]),
        porque: "El arco de B marca todo lo que está a 5 cm de B; el de C, todo lo que está a 4 de C. Solo el cruce cumple las dos medidas a la vez.",
        otro: .init(titulo: "Un equilátero, con una sola abertura", pasos: [
            .init("Traza la base BC y abre el compás de B a C.", "BC"),
            .init("Traza un arco desde B y otro desde C, sin mover la abertura."),
            .init("Une el cruce con B y con C: los tres lados miden igual."),
        ]),
        palabras: ["compás", "arco", "cruce", "base"], tambien: ["construir", "trazar", "regla", "construcción"])

    private static let otrosDatos = Pagina(
        clase: "Trázalo con otros datos",
        ejemplo: .init(titulo: "Lados de 6 y 4 cm, con 50° entre ellos", pasos: [
            .init("Traza el lado de 6 cm. Una de sus puntas es B.", "6 cm"),
            .init("En B, mide 50° con el transportador y traza una raya.", "50°"),
            .init("Sobre esa raya, mide 4 cm desde B. Ahí va A.", "4 cm"),
            .init("Une A con C. El tercer lado sale solo."),
        ]),
        porque: "Con dos lados y el ángulo entre ellos ya nada se mueve: solo hay una forma de cerrar. Por eso no hace falta medir el tercer lado.",
        otro: .init(titulo: "Un lado de 5 cm, con 40° y 60°", pasos: [
            .init("Traza el lado de 5 cm.", "5 cm"),
            .init("Abre 40° en B y 60° en C.", "40° y 60°"),
            .init("Donde se cruzan las rayas está A. Su ángulo sale solo.", "180° − 100° = 80°"),
            .init("Con puros ángulos no alcanza: salen muchos, de distinto tamaño."),
        ]),
        palabras: ["transportador", "ángulo entre ellos"], tambien: ["LAL", "ALA", "construir", "trazar", "datos"])

    private static let alturas = Pagina(
        clase: "Las alturas",
        ejemplo: .init(titulo: "Traza la altura desde A", pasos: [
            .init("Busca el lado de enfrente de A. Esa es la base.", "BC"),
            .init("Clava el compás en A y corta la base en dos lugares."),
            .init("Desde cada corte, con la misma abertura, traza un arco abajo."),
            .init("Une A con el cruce de los arcos. Llega a la base a 90°.", "90°"),
        ]),
        porque: "Lo alto se mide derecho, no de ladito, como cuando te miden a ti. Un lado inclinado es más largo que la altura.",
        otro: .init(titulo: "Cuando la altura cae afuera", pasos: [
            .init("Si el ángulo de la base es obtuso, la base no alcanza."),
            .init("Alárgala con la regla."),
            .init("Baja derecho hasta esa raya. También es altura.", "90°"),
            .init("Cada triángulo tiene una por vértice.", "3 alturas"),
        ]),
        palabras: ["altura", "base", "90°"], tambien: ["perpendicular", "compás", "alto", "rectas notables"])

    private static let medianas = Pagina(
        clase: "Las medianas",
        ejemplo: .init(titulo: "Traza la mediana desde A", pasos: [
            .init("Busca el lado de enfrente de A.", "BC"),
            .init("Encuentra su mitad con la mediatriz. Es el punto M.", "BM = MC"),
            .init("Une A con M. Esa es la mediana.", "AM"),
        ]),
        porque: "Imagina el triángulo en tiras acostadas. La mediana parte todas a la mitad, así que pesa lo mismo de cada lado. Donde se cruzan las tres se equilibra.",
        otro: .init(titulo: "¿Mediana o altura?", pasos: [
            .init("Mira a dónde llega. Si es a la mitad del lado, es mediana."),
            .init("Si llega haciendo una esquina, es altura.", "90°"),
            .init("En el isósceles, la que sale de su punta es las dos cosas."),
        ]),
        palabras: ["mediana", "baricentro", "mitad"], tambien: ["equilibrio", "centro", "rectas notables", "punto medio"])

    private static let circulos = Pagina(
        clase: "Mediatrices y bisectrices",
        ejemplo: .init(titulo: "El círculo que pasa por los 3 vértices", pasos: [
            .init("Traza la mediatriz de un lado y la de otro.", "AB y BC"),
            .init("Donde se cruzan está O, el circuncentro.", "O"),
            .init("Clava el compás en O, ábrelo hasta A y traza el círculo.", "OA = OB = OC"),
        ]),
        porque: "La mediatriz de AB está igual de lejos de A y de B; la de BC, de B y de C. En su cruce estás igual de lejos de los tres vértices.",
        otro: .init(titulo: "El círculo que toca los 3 lados", pasos: [
            .init("Traza la bisectriz de dos ángulos.", "de A y de B"),
            .init("Donde se cruzan está el incentro. Ahí clavas el compás."),
            .init("Ábrelo hasta un lado, a 90°, y traza el círculo.", "90°"),
            .init("Truco: la mediatriz va con un lado; la bisectriz, con un ángulo."),
        ]),
        palabras: ["mediatriz", "bisectriz", "circuncentro", "incentro"], tambien: ["círculo", "circunscrito", "inscrito", "rectas notables"])

    private static let cuatro = Pagina(
        clase: "Cuatro lados",
        ejemplo: .init(titulo: "Ponle nombre a una de cuatro lados", pasos: [
            .init("Busca los lados opuestos: los que no se tocan.", "AB y CD, BC y DA"),
            .init("Revisa cada par: ¿son paralelos?"),
            .init("Dos pares: es un paralelogramo.", "2 pares"),
            .init("Un solo par: es un trapecio.", "1 par"),
            .init("Ninguno: es un trapezoide.", "0 pares"),
        ]),
        porque: "El nombre no cambia si giras la hoja. Los lados paralelos siguen siendo paralelos aunque la figura quede inclinada o de cabeza.",
        otro: .init(titulo: "¿Cómo sé si dos lados son paralelos?", pasos: [
            .init("Mide su separación en un lugar, a 90°.", "4 cm"),
            .init("Mídela en otro lugar."),
            .init("Si sale igual, son paralelos.", "4 = 4"),
            .init("Si cambia, no lo son: más adelante se juntan.", "4 > 3.5"),
        ]),
        palabras: ["cuadrilátero", "paralelogramo", "trapecio", "trapezoide", "opuestos"], tambien: ["clasificar", "lados paralelos", "figuras de cuatro lados"])

    private static let familia = Pagina(
        clase: "Cuatro paralelogramos",
        ejemplo: .init(titulo: "Dos preguntas para saber cuál es", pasos: [
            .init("Pregunta uno: ¿sus 4 lados miden igual?"),
            .init("Pregunta dos: ¿sus 4 ángulos son rectos?", "90°"),
            .init("Sí a las dos: cuadrado. No a las dos: romboide."),
            .init("Solo los lados: rombo. Solo los ángulos: rectángulo."),
        ]),
        porque: "En un paralelogramo, si deslizas un lado sin girarlo, cae justo sobre su opuesto. Por eso los opuestos siempre miden igual.",
        otro: .init(titulo: "¿El cuadrado también es rectángulo?", pasos: [
            .init("El rectángulo pide 4 ángulos rectos. El cuadrado los tiene.", "4 de 90°"),
            .init("El rombo pide 4 lados iguales. También los tiene."),
            .init("Es las dos cosas a la vez, y su nombre propio es cuadrado."),
        ]),
        palabras: ["cuadrado", "rectángulo", "rombo", "romboide"], tambien: ["paralelogramos", "clasificar", "lados iguales", "ángulos rectos"])

    private static let diagonales = Pagina(
        clase: "Las diagonales",
        ejemplo: .init(titulo: "¿Una puerta quedó chueca?", pasos: [
            .init("Mide de una esquina a la contraria. Es una diagonal.", "236 cm"),
            .init("Mide la otra diagonal.", "224 cm"),
            .init("Compáralas. En un rectángulo miden lo mismo.", "236 > 224"),
            .init("No son iguales: la puerta se ladeó."),
        ]),
        porque: "Si das media vuelta a un paralelogramo, cae en su lugar y cada vértice cambia con el de enfrente. Por eso sus diagonales se parten a la mitad.",
        otro: .init(titulo: "Lo que dicen las diagonales", pasos: [
            .init("Miden igual: rectángulo."),
            .init("Se cruzan haciendo una esquina: rombo.", "90°"),
            .init("Las dos cosas: cuadrado. Ninguna: romboide."),
            .init("Ojo: en el papalote solo una queda partida a la mitad."),
        ]),
        palabras: ["diagonal", "se cruzan", "mitad"], tambien: ["rectángulo", "rombo", "papalote", "perpendiculares"])

    private static let juntanCuatro = Pagina(
        clase: "Los cuatro juntan 360°",
        ejemplo: .init(titulo: "Tres miden 80°, 95° y 110°. ¿Y el otro?", pasos: [
            .init("Suma los tres que ya sabes.", "80° + 95° + 110° = 285°"),
            .init("Réstalos de lo que juntan los cuatro.", "360° − 285° = 75°"),
            .init("Comprueba: la suma debe dar la vuelta completa.", "285° + 75° = 360°"),
        ]),
        porque: "Una diagonal parte la figura en dos triángulos, y cada uno junta 180°. Entre los dos forman las cuatro esquinas: 180 + 180 = 360.",
        otro: .init(titulo: "Paralelogramo: A mide 70°", pasos: [
            .init("Su opuesto mide lo mismo.", "C = 70°"),
            .init("Su vecino completa 180°.", "180° − 70° = 110°"),
            .init("El otro es opuesto a ese: también mide 110°.", "D = 110°"),
        ]),
        palabras: ["360°", "opuestos", "vecinos"], tambien: ["suma de ángulos", "ángulos interiores", "cuadrilátero", "ángulo que falta"])
}
