/// El capítulo de Sucesiones en el cuaderno. Dice lo mismo que las clases, con los mismos ejemplos.
extension TemaSucesiones {
    static let cuaderno: [Pagina] = [deCuanto, tabla, delMas, cero, regla, figura, restan, bajan, letra, esta]

    private static let deCuanto = Pagina(
        clase: "¿De cuánto en cuánto?",
        ejemplo: .init(titulo: "¿Qué número sigue en 4, 6, 8…?", pasos: [
            .init("Mira cuánto hay del primero al segundo.", "6 − 4 = 2"),
            .init("Revisa si del segundo al tercero hay lo mismo.", "8 − 6 = 2"),
            .init("Sí: va de 2 en 2. Suma 2 al último.", "8 + 2 = 10"),
        ]),
        porque: "En las mesas juntas, cada mesa nueva siempre agrega 2 sillas. Como el aumento no cambia, puedes seguir la lista sin dibujar más mesas.",
        otro: .init(titulo: "¿Qué número falta en 3, 7, __, 15?", pasos: [
            .init("Del 3 al 7 hay 4.", "7 − 3 = 4"),
            .init("Suma 4 para saber cuál falta.", "7 + 4 = 11"),
            .init("Comprueba con el que sigue.", "11 + 4 = 15"),
        ]),
        palabras: ["sucesión"], tambien: ["secuencia", "patrón", "progresión", "qué sigue", "aumento"])

    private static let tabla = Pagina(
        clase: "Una tabla lo dice todo",
        ejemplo: .init(titulo: "¿Cuántas sillas hay con 6 mesas?", pasos: [
            .init("Arriba van las mesas. Es el lugar.", "1, 2, 3, 4"),
            .init("Abajo van las sillas de cada una. Es el número.", "4, 6, 8, 10"),
            .init("Sigue sumando 2: lugar 5.", "10 + 2 = 12"),
            .init("Lugar 6: con 6 mesas hay 14 sillas.", "12 + 2 = 14"),
        ]),
        porque: "El lugar dice en qué posición vas, y el número dice qué hay ahí. Con la tabla ves los dos juntos y no los confundes.",
        otro: .init(titulo: "¿Qué hay en el lugar 3 de 5, 8, 11, 14?", pasos: [
            .init("Escribe el lugar arriba de cada número.", "1, 2, 3, 4"),
            .init("Abajo del 3 está el 11.", "11"),
            .init("Al revés: si te preguntan dónde está el 14, contestas «en el lugar 4»."),
        ]),
        palabras: ["lugar", "tabla"], tambien: ["posición", "término", "secuencia"])

    private static let delMas = Pagina(
        clase: "Del + al ×",
        ejemplo: .init(titulo: "¿Cuántas fichas hay en la figura 20?", pasos: [
            .init("La lista es 3, 6, 9… Va de 3 en 3."),
            .init("En la figura 4 hay 4 columnas de 3. Eso es multiplicar.", "4 × 3 = 12"),
            .init("La regla es lugar × 3: el lugar dice cuántas columnas hay.", "lugar × 3"),
            .init("Úsala con el 20.", "20 × 3 = 60"),
        ]),
        porque: "Sumar muchas veces lo mismo es multiplicar. Con el + tienes que pasar por todos los lugares. Con el × llegas directo al que quieras.",
        otro: .init(titulo: "¿Y si la lista es 5, 8, 11?", pasos: [
            .init("También va de 3 en 3. Prueba con lugar × 3.", "3, 6, 9"),
            .init("Compara: la lista siempre tiene 2 más.", "3 + 2 = 5"),
            .init("Con el siguiente también. Ese 2 es el extra.", "6 + 2 = 8"),
            .init("Ojo: multiplica lo que aumenta, el 3. No el primero, el 5."),
        ]),
        palabras: ["regla", "extra"], tambien: ["patrón", "multiplicar", "secuencia", "regla general"])

    private static let cero = Pagina(
        clase: "El truco del lugar 0",
        ejemplo: .init(titulo: "¿Cuál es el extra de 5, 8, 11?", pasos: [
            .init("Mira cuánto aumenta de un número al que sigue.", "8 − 5 = 3"),
            .init("Da un paso atrás: quítale eso al primero.", "5 − 3 = 2"),
            .init("Lo que queda iría en el lugar 0. Ese es el extra.", "extra: 2"),
        ]),
        porque: "En el lugar 0 multiplicas por cero, y eso da cero. Lo único que queda es el extra. El lugar 0 no está en la lista: solo lo imaginas para hallarlo.",
        otro: .init(titulo: "¿Y el de 4, 8, 12?", pasos: [
            .init("Aumenta de 4 en 4.", "8 − 4 = 4"),
            .init("Un paso atrás desde el primero.", "4 − 4 = 0"),
            .init("El extra es 0: esa lista es puro ×.", "lugar × 4"),
        ]),
        palabras: ["extra", "lugar 0"], tambien: ["término independiente", "antes del primero", "secuencia", "restar"])

    private static let regla = Pagina(
        clase: "Encuentra la regla",
        ejemplo: .init(titulo: "¿Cuántas personas caben con 20 mesas?", pasos: [
            .init("Paso 1: 4, 6, 8, 10 aumenta de 2 en 2. Eso multiplica.", "lugar × 2"),
            .init("Paso 2: en el lugar 0 iría un 2. Es el extra y se suma.", "4 − 2 = 2"),
            .init("Paso 3: junta las dos partes.", "lugar × 2 + 2"),
            .init("Paso 4: compruébala con el lugar 1.", "1 × 2 + 2 = 4"),
            .init("Úsala con el 20: primero el × y luego el +.", "20 × 2 + 2 = 42"),
        ]),
        porque: "Cada mesa pone 2 sillas: por eso multiplicas. Las 2 de las puntas están siempre, con pocas mesas o con muchas: por eso se suman una sola vez.",
        otro: .init(titulo: "La regla de 8, 11, 14", pasos: [
            .init("Aumenta de 3 en 3.", "lugar × 3"),
            .init("En el lugar 0 iría un 5.", "8 − 3 = 5"),
            .init("La regla es lugar × 3 + 5. Comprueba con el lugar 2.", "2 × 3 + 5 = 11"),
            .init("Ya puedes saltar al lugar 100.", "100 × 3 + 5 = 305"),
        ]),
        palabras: ["regla", "extra"], tambien: ["regla general", "fórmula", "patrón", "término general", "enésimo"])

    private static let figura = Pagina(
        clase: "De la figura a la regla",
        ejemplo: .init(titulo: "Cuadrados pegados, hechos con palitos", pasos: [
            .init("Lo que se repite, multiplica. Cada cuadrado pone 3 palitos.", "lugar × 3"),
            .init("Lo que está una sola vez, se suma: el palito de la orilla.", "lugar × 3 + 1"),
            .init("Comprueba contando 3 cuadrados.", "3 × 3 + 1 = 10"),
        ]),
        porque: "Un cuadrado solo tiene 4 palitos. Al pegarle otro comparten uno, así que solo agregas 3. El dibujo te enseña de dónde sale cada número de la regla.",
        otro: .init(titulo: "Lo mismo, contado de otra forma", pasos: [
            .init("El primer cuadrado, completo: 4 palitos."),
            .init("Los otros 2 ponen 3 cada uno.", "4 + 2 × 3 = 10"),
            .init("Con triángulos: cada uno pone 2, y hay 1 en la orilla.", "lugar × 2 + 1"),
            .init("Comprueba con 3 triángulos.", "3 × 2 + 1 = 7"),
        ]),
        palabras: ["palitos", "orilla"], tambien: ["figuras", "patrón", "regla general", "cuadrados", "triángulos"])

    private static let restan = Pagina(
        clase: "Reglas que restan",
        ejemplo: .init(titulo: "La regla de 2, 5, 8, 11", pasos: [
            .init("Va de 3 en 3.", "lugar × 3"),
            .init("¿Qué iría antes del 2? Baja 3 lugares.", "2 − 3 = −1"),
            .init("El extra es −1, y sumar −1 es restar 1.", "lugar × 3 − 1"),
            .init("Comprueba con el lugar 4.", "4 × 3 − 1 = 11"),
        ]),
        porque: "Es la misma pregunta de siempre: ¿qué iría antes? Si queda abajo del cero, el extra es negativo y la regla resta. Si queda justo en 0, no hay extra.",
        otro: .init(titulo: "La regla de 3, 8, 13, 18", pasos: [
            .init("Va de 5 en 5.", "lugar × 5"),
            .init("Antes del 3 iría un −2.", "3 − 5 = −2"),
            .init("La regla es lugar × 5 − 2. Compruébala con el lugar 1.", "1 × 5 − 2 = 3"),
        ]),
        palabras: ["extra", "restar"], tambien: ["regla general", "negativo", "patrón"])

    private static let bajan = Pagina(
        clase: "Listas que bajan",
        ejemplo: .init(titulo: "Tienes 20 pesos y gastas 3 cada día", pasos: [
            .init("La lista baja de 3 en 3.", "20, 17, 14, 11"),
            .init("Un día antes tenías 3 más.", "20 + 3 = 23"),
            .init("Sal del 23 y quita 3 por cada lugar.", "23 − 3 × lugar"),
            .init("Comprueba con el lugar 4. Primero va el ×.", "23 − 3 × 4 = 11"),
        ]),
        porque: "Con lugar × 3 la lista sube: 3, 6, 9. Si baja, cada lugar te quita algo. Por eso el × va después de un signo menos.",
        otro: .init(titulo: "La regla de 25, 20, 15, 10", pasos: [
            .init("Baja de 5 en 5. Antes del 25 iría un 30.", "25 + 5 = 30"),
            .init("Quita 5 por cada lugar.", "30 − 5 × lugar"),
            .init("Comprueba con el lugar 2.", "30 − 5 × 2 = 20"),
            .init("En el lugar 7 la lista ya cruzó el cero.", "30 − 5 × 7 = −5"),
        ]),
        palabras: ["baja", "cruza el cero"], tambien: ["decreciente", "disminuye", "regla general", "sucesión que baja"])

    private static let letra = Pagina(
        clase: "Una letra para el lugar",
        ejemplo: .init(titulo: "¿Qué hay en el lugar 7?", pasos: [
            .init("En vez de la palabra «lugar», pon una letra.", "n × 4 + 1"),
            .init("Quieres el lugar 7: cambia la n por 7.", "7 × 4 + 1"),
            .init("Resuelve. Primero el ×.", "7 × 4 + 1 = 29"),
        ]),
        porque: "La regla sirve para todos los lugares. La n guarda el espacio, y tú pones ahí el que necesites. Solo puede ser 1, 2, 3…, porque no hay lugar 2.5.",
        otro: .init(titulo: "Con n se escribe cualquier regla", pasos: [
            .init("Lugar por 3, menos 1.", "n × 3 − 1"),
            .init("Una que baja: 23 menos 3 por el lugar.", "23 − 3 × n"),
            .init("Si n vale 5, la que baja da 8.", "23 − 3 × 5 = 8"),
        ]),
        palabras: ["letra n"], tambien: ["variable", "enésimo", "término general", "álgebra", "fórmula"])

    private static let esta = Pagina(
        clase: "¿Está en la lista?",
        ejemplo: .init(titulo: "¿Está el 45 en n × 4 + 1?", pasos: [
            .init("De ida es por 4 y luego más 1. Regresa haciendo lo contrario."),
            .init("Lo último fue + 1: quítalo primero.", "45 − 1 = 44"),
            .init("Después, entre 4. Salió exacto: ¡sí está!", "44 ÷ 4 = 11"),
            .init("Está en el lugar 11. Compruébalo de ida.", "11 × 4 + 1 = 45"),
        ]),
        porque: "Es como ponerte calcetines y tenis: para quitártelos empiezas por los tenis, que fue lo último. Por eso primero quitas el 1, y luego divides.",
        otro: .init(titulo: "¿Puede haber 25 sillas con mesas juntas?", pasos: [
            .init("La regla es n × 2 + 2. Quita las 2 de las puntas.", "25 − 2 = 23"),
            .init("Reparte de 2 en 2. No sale exacto: sobra 1.", "23 ÷ 2 = 11.5"),
            .init("No hay lugar 11.5. El 25 no está en la lista."),
        ]),
        palabras: ["contrario", "de regreso"], tambien: ["operación inversa", "despejar", "comprobar", "pertenece"])
}
