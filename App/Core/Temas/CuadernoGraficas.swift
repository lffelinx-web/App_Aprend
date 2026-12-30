/// El capítulo de Gráficas en el cuaderno. Dice lo mismo que las clases, con los mismos ejemplos.
extension TemaGraficas {
    static let cuaderno: [Pagina] = [donde, mapa, tabla, letras, leer, rapido, empieza, proporcional, bajan]

    private static let donde = Pagina(
        clase: "¿Dónde está?",
        ejemplo: .init(titulo: "Marca el punto (3, 4)", pasos: [
            .init("Empieza en el origen: ahí se juntan las dos rayas.", "(0, 0)"),
            .init("El primer número es la 𝒙: muévete 3 a la derecha.", "(3, 0)"),
            .init("El segundo es la y: sube 4. Ahí va el punto.", "(3, 4)"),
        ]),
        porque: "Todos cuentan en el mismo orden, así cualquiera encuentra el mismo lugar. Si lo cambias, llegas a otro: (4, 3) está más a la derecha y más abajo que (3, 4).",
        otro: .init(titulo: "¿Y si hay un cero?", pasos: [
            .init("El (0, 3) no se mueve a la derecha. Solo sube 3.", "(0, 3)"),
            .init("El (7, 0) no sube. Queda sobre la raya acostada.", "(7, 0)"),
        ]),
        palabras: ["coordenadas", "origen"], tambien: ["plano cartesiano", "eje", "punto", "ubicar", "par ordenado"])

    private static let mapa = Pagina(
        clase: "El mapa completo",
        ejemplo: .init(titulo: "Marca el punto (−2, 3)", pasos: [
            .init("Empieza en el origen. El −2 es la 𝒙: 2 a la izquierda.", "(−2, 0)"),
            .init("El 3 es para la letra y. Es positivo: sube 3.", "(−2, 3)"),
        ]),
        porque: "Es la misma recta de los negativos, dos veces: una acostada y una parada. Antes del cero queda la izquierda, y debajo del cero, hacia abajo.",
        otro: .init(titulo: "Los signos dicen hacia dónde", pasos: [
            .init("Los dos negativos: izquierda y abajo.", "(−2, −3)"),
            .init("La 𝒙 positiva es a la derecha. La y negativa, hacia abajo.", "(2, −3)"),
            .init("Con un cero, hacia ese lado no te mueves: solo bajas 3.", "(0, −3)"),
        ]),
        palabras: ["izquierda", "hacia abajo"], tambien: ["plano cartesiano", "cuadrantes", "coordenadas", "negativos"])

    private static let tabla = Pagina(
        clase: "De la tabla a la recta",
        ejemplo: .init(titulo: "Caen 2 litros cada minuto", pasos: [
            .init("Haz la tabla. En los minutos 1, 2 y 3 hay…", "2, 4, 6"),
            .init("Cada pareja es un punto: primero minutos, luego litros.", "(1, 2)"),
            .init("Marca los demás.", "(2, 4) y (3, 6)"),
            .init("Quedan en fila. Únelos con la regla: sale una recta."),
        ]),
        porque: "En cada minuto cae lo mismo, así que cada punto sube igual que el anterior. Por eso quedan en fila. Y sale del cero porque sin tiempo no hay agua.",
        otro: .init(titulo: "¿Cuánta agua hay al minuto y medio?", pasos: [
            .init("Busca abajo el 1.5, en medio del 1 y el 2.", "1.5"),
            .init("Sube hasta la recta y lee a la izquierda: 3 litros.", "2 × 1.5 = 3"),
        ]),
        palabras: ["tabla", "recta"], tambien: ["graficar", "proporcionalidad", "puntos", "plano cartesiano"])

    private static let letras = Pagina(
        clase: "Dos letras: 𝒙 y y",
        ejemplo: .init(titulo: "¿Cuántos litros hay en 3 minutos?", pasos: [
            .init("Los minutos son la 𝒙 y los litros, la y. Caen 2 por minuto.", "y = 2𝒙"),
            .init("Escoge la 𝒙: 3 minutos.", "𝒙 = 3"),
            .init("La regla te da la y.", "2 × 3 = 6"),
            .init("Esa pareja es un punto de la recta.", "(3, 6)"),
        ]),
        porque: "Son dos cantidades que cambian juntas. Tú escoges una y la regla te da la otra. Aquí la 𝒙 puede ser cualquiera, y para cada una hay una sola y.",
        otro: .init(titulo: "Cada taco cuesta $15", pasos: [
            .init("La 𝒙 son los tacos. La letra y es lo que pagas.", "y = 15𝒙"),
            .init("Si pides 4 tacos, cambia la 𝒙 por 4.", "15 × 4 = 60"),
            .init("¿Está el (2, 30) en la recta? Con 2 tacos pagas 30. ¡Sí está!", "15 × 2 = 30"),
        ]),
        palabras: ["cantidades que cambian", "regla"], tambien: ["variables", "función", "x", "expresión", "variación"])

    private static let leer = Pagina(
        clase: "Leer una gráfica",
        ejemplo: .init(titulo: "¿Cuántas cuadras llevaba al minuto 2?", pasos: [
            .init("Mira qué dice cada raya: abajo, minutos; a un lado, cuadras."),
            .init("Busca abajo el 2 y sube hasta la línea."),
            .init("De ahí, ve a la izquierda y lee: 4 cuadras.", "(2, 4)"),
        ]),
        porque: "Cada punto de la línea junta dos datos: a qué hora y cuántas cuadras. No es el dibujo del camino. Si sube, es porque cada vez lleva más cuadras.",
        otro: .init(titulo: "Al revés, y las partes acostadas", pasos: [
            .init("¿Cuándo llevaba 8 cuadras? Sal del 8, a un lado, hasta la línea."),
            .init("Baja y lee: en el minuto 5.", "(5, 8)"),
            .init("Del minuto 2 al 3 va acostada: pasó el tiempo, pero no avanzó."),
        ]),
        palabras: ["minutos", "acostada"], tambien: ["gráfica", "interpretar", "tiempo", "distancia", "eje"])

    private static let rapido = Pagina(
        clase: "¿Qué tan rápido sube?",
        ejemplo: .init(titulo: "La pendiente de y = 3𝒙", pasos: [
            .init("Párate en un punto de la recta.", "(1, 3)"),
            .init("Da un paso a la derecha y mira a dónde llegas.", "(2, 6)"),
            .init("¿Cuánto subió? Esa es la pendiente.", "6 − 3 = 3"),
            .init("Es el número que va con la 𝒙.", "y = 3𝒙"),
        ]),
        porque: "La llave echa 3 litros por minuto. Un paso a la derecha es un minuto más, así que la recta sube 3. Mientras más pendiente, más parada va.",
        otro: .init(titulo: "Compara rectas", pasos: [
            .init("Esta sube 5 en cada paso.", "y = 5𝒙"),
            .init("Esta solo sube 2: va más acostada.", "y = 2𝒙"),
            .init("Si no sube nada, va acostada y su pendiente es cero.", "0"),
        ]),
        palabras: ["pendiente"], tambien: ["inclinación", "razón de cambio", "rapidez", "velocidad"])

    private static let empieza = Pagina(
        clase: "¿Dónde empieza?",
        ejemplo: .init(titulo: "Dibuja la recta y = 2𝒙 + 3", pasos: [
            .init("El 3 está solo: ahí empieza, en la raya parada.", "(0, 3)"),
            .init("El 2 va con la 𝒙: en cada paso sube 2.", "(1, 5)"),
            .init("Da otro paso y vuelve a subir 2.", "(2, 7)"),
            .init("Une los puntos con la regla."),
        ]),
        porque: "La cubeta ya tenía 3 litros antes de abrir la llave. Si 𝒙 vale 0, el 2𝒙 da cero y solo queda el 3. Por eso el número solo dice dónde empieza.",
        otro: .init(titulo: "Un taxi cobra $10 más $5 por km", pasos: [
            .init("Lo fijo es donde empieza: 10. Lo de cada km, lo que sube: 5.", "y = 5𝒙 + 10"),
            .init("Un viaje de 4 km.", "5 × 4 + 10 = 30"),
        ]),
        palabras: ["empieza"], tambien: ["ordenada al origen", "función lineal", "ecuación de la recta", "graficar"])

    private static let proporcional = Pagina(
        clase: "¿Es proporcional o no?",
        ejemplo: .init(titulo: "3 pesos fijos más 1 por hora", pasos: [
            .init("Escribe la regla.", "y = 𝒙 + 3"),
            .init("2 horas cuestan 5 pesos.", "2 + 3 = 5"),
            .init("4 horas, el doble, cuestan 7.", "4 + 3 = 7"),
            .init("El doble de 5 sería 10. No es proporcional.", "5 × 2 = 10"),
        ]),
        porque: "Para que el doble cueste el doble, no puede haber nada fijo. Por eso la recta tiene que pasar por el cero: cero horas, cero pesos. Hacen falta las dos cosas.",
        otro: .init(titulo: "¿Y 2 pesos por hora?", pasos: [
            .init("No hay nada suelto.", "y = 2𝒙"),
            .init("Con cero horas, pagas cero: pasa por el cero.", "2 × 0 = 0"),
            .init("2 horas cuestan 4.", "2 × 2 = 4"),
            .init("4 horas cuestan 8, el doble. Sí es proporcional.", "2 × 4 = 8"),
        ]),
        palabras: ["proporcional", "pasa por el cero"], tambien: ["proporcionalidad directa", "función lineal", "costo fijo"])

    private static let bajan = Pagina(
        clase: "Rectas que bajan",
        ejemplo: .init(titulo: "Hay 8 litros y se salen 2 cada minuto", pasos: [
            .init("Empieza en 8 y quita 2 por minuto.", "y = 8 − 2𝒙"),
            .init("En el minuto 1 quedan 6.", "8 − 2 × 1 = 6"),
            .init("Bajó 2 en un paso: su pendiente es −2.", "6 − 8 = −2"),
            .init("Se vacía cuando la y es cero: en el minuto 4.", "8 − 2 × 4 = 0"),
        ]),
        porque: "La pendiente dice cuánto cambia la y en un paso. Si sube, es positiva. Si va acostada, es cero. Y si baja, cambia hacia abajo: es negativa.",
        otro: .init(titulo: "Una vela de 12 cm baja 2 cm por hora", pasos: [
            .init("Empieza en 12. También puedes poner la 𝒙 primero.", "y = −2𝒙 + 12"),
            .init("¿Se acaba en 6 horas? La y debe ser cero. ¡Sí!", "12 − 2 × 6 = 0"),
        ]),
        palabras: ["pendiente", "negativa"], tambien: ["decreciente", "pendiente negativa", "función lineal"])
}
