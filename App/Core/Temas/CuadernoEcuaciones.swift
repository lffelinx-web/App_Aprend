/// El capítulo de Ecuaciones en el cuaderno. Dice lo mismo que las clases, con los mismos ejemplos.
extension TemaEcuaciones {
    static let cuaderno: [Pagina] = [balanza, cajas, resta, division, dosPasos, dosLados, historias, inesperadas]

    private static let balanza = Pagina(
        clase: "La balanza",
        ejemplo: .init(titulo: "Una caja y 3 fichas pesan lo mismo que 8", pasos: [
            .init("Escríbelo. Lo de un lado vale lo mismo que lo del otro.", "𝒙 + 3 = 8"),
            .init("Quieres la caja sola: quita las 3 fichas de los dos lados.", "8 − 3 = 5"),
            .init("La caja guarda un 5.", "𝒙 = 5"),
            .init("Comprueba: pon el 5 donde estaba la 𝒙.", "5 + 3 = 8"),
        ]),
        porque: "Los dos lados pesan igual. Si quitas 3 de uno solo, la balanza se va de lado y ya no es verdad. Si quitas lo mismo de los dos, sigue en equilibrio.",
        otro: .init(titulo: "Resuelve 𝒙 + 7 = 12", pasos: [
            .init("Junto a la 𝒙 hay 7 de más: quita 7 de los dos lados.", "12 − 7 = 5"),
            .init("La 𝒙 quedó sola.", "𝒙 = 5"),
            .init("Comprueba.", "5 + 7 = 12"),
        ]),
        palabras: ["ecuación", "equilibrio"], tambien: ["igualdad", "despejar", "resolver", "incógnita", "x", "primer grado"])

    private static let cajas = Pagina(
        clase: "Más de una caja",
        ejemplo: .init(titulo: "Resuelve 2𝒙 + 3 = 11", pasos: [
            .init("Primero lo suelto: quita 3 de los dos lados.", "2𝒙 = 8"),
            .init("Son 2 cajas iguales. Reparte el 8 entre las 2.", "8 ÷ 2 = 4"),
            .init("A cada caja le tocan 4.", "𝒙 = 4"),
            .init("Comprueba en la ecuación del principio.", "2(4) + 3 = 11"),
        ]),
        porque: "2𝒙 son dos cajas, no un 2 suelto. Por eso no se resta: se reparte. Y primero quitas las fichas sueltas, para que solo queden cajas.",
        otro: .init(titulo: "Resuelve 3𝒙 + 2 = 14", pasos: [
            .init("Quita 2 de los dos lados.", "3𝒙 = 12"),
            .init("Divide entre 3.", "𝒙 = 4"),
            .init("Comprueba.", "3(4) + 2 = 14"),
        ]),
        palabras: ["lo suelto"], tambien: ["dos pasos", "despejar", "resolver", "dividir", "x"])

    private static let resta = Pagina(
        clase: "Deshacer una resta",
        ejemplo: .init(titulo: "Gastaste 4 y te quedaron 6. ¿Cuánto tenías?", pasos: [
            .init("Lo que tenías es 𝒙. Le quitaste 4.", "𝒙 − 4 = 6"),
            .init("Para regresar, suma 4 en los dos lados.", "6 + 4 = 10"),
            .init("Tenías 10 pesos.", "𝒙 = 10"),
            .init("Comprueba.", "10 − 4 = 6"),
        ]),
        porque: "Sumar y restar son contrarias: una deshace a la otra. Si a la 𝒙 le quitaron 4, le regresas 4 y vuelve a ser la de antes.",
        otro: .init(titulo: "Fíjate en el signo", pasos: [
            .init("Si dice menos 6, suma 6.", "𝒙 − 6 = 3"),
            .init("Así sale.", "𝒙 = 9"),
            .init("Comprueba. Si hubieras restado otra vez, no daría.", "9 − 6 = 3"),
        ]),
        palabras: ["contrarias", "deshacer"], tambien: ["operación inversa", "despejar", "pasar sumando", "x"])

    private static let division = Pagina(
        clase: "Deshacer una división",
        ejemplo: .init(titulo: "Entre 3 amigos tocan 5. ¿Cuántas eran?", pasos: [
            .init("Las fichas son 𝒙, y se repartieron entre 3.", "𝒙 ÷ 3 = 5"),
            .init("Para regresar, junta los 3 montones: por 3 en los dos lados.", "3(5) = 15"),
            .init("Eran 15 fichas.", "𝒙 = 15"),
            .init("Comprueba.", "15 ÷ 3 = 5"),
        ]),
        porque: "Multiplicar y dividir son contrarias. Si divides otra vez, estás repartiendo más, y tú quieres volver a juntar todo.",
        otro: .init(titulo: "Las cuatro contrarias", pasos: [
            .init("Sumar se deshace restando.", "7 + 2 − 2 = 7"),
            .init("Restar se deshace sumando.", "7 − 2 + 2 = 7"),
            .init("Multiplicar se deshace dividiendo.", "2(7) ÷ 2 = 7"),
            .init("Dividir se deshace multiplicando.", "2(8 ÷ 2) = 8"),
        ]),
        palabras: ["contrarias", "montones"], tambien: ["operación inversa", "despejar", "pasar multiplicando", "x"])

    private static let dosPasos = Pagina(
        clase: "Dos pasos con resta",
        ejemplo: .init(titulo: "2 boletos, menos 3 de descuento, son 11", pasos: [
            .init("Cada boleto cuesta 𝒙. Primero fue por 2 y luego menos 3.", "2𝒙 − 3 = 11"),
            .init("Deshaz lo último: suma 3 en los dos lados.", "2𝒙 = 14"),
            .init("Ahora lo otro: divide entre 2.", "𝒙 = 7"),
            .init("Comprueba: cada boleto cuesta 7.", "2(7) − 3 = 11"),
        ]),
        porque: "Para regresar por un camino empiezas por donde acabaste. Lo último que le pasó a la 𝒙 fue el menos 3, así que eso se deshace primero.",
        otro: .init(titulo: "Resuelve 𝒙 ÷ 2 + 1 = 5", pasos: [
            .init("Lo último fue más 1: quítalo.", "𝒙 ÷ 2 = 4"),
            .init("Ahora multiplica por 2.", "𝒙 = 8"),
            .init("Comprueba.", "8 ÷ 2 + 1 = 5"),
        ]),
        palabras: ["lo último"], tambien: ["dos pasos", "operación inversa", "despejar", "resolver", "x"])

    private static let dosLados = Pagina(
        clase: "Cajas en los dos lados",
        ejemplo: .init(titulo: "Resuelve 3𝒙 + 1 = 𝒙 + 7", pasos: [
            .init("Quita una caja de cada lado.", "2𝒙 + 1 = 7"),
            .init("Ya es como las de antes. Quita 1.", "2𝒙 = 6"),
            .init("Divide entre 2.", "𝒙 = 3"),
            .init("Comprueba un lado…", "3(3) + 1 = 10"),
            .init("…y el otro. Los dos dan 10.", "3 + 7 = 10"),
        ]),
        porque: "No sabes cuánto hay en una caja, pero todas guardan lo mismo. Si quitas una de cada lado, quitas el mismo peso y la balanza sigue en equilibrio.",
        otro: .init(titulo: "Resuelve 5𝒙 = 2𝒙 + 9", pasos: [
            .init("Quita 2𝒙 de los dos lados.", "3𝒙 = 9"),
            .init("Divide entre 3.", "𝒙 = 3"),
            .init("Si la 𝒙 queda a la derecha, voltea la balanza: es lo mismo.", "9 = 3𝒙"),
        ]),
        palabras: ["voltear", "los dos lados"], tambien: ["agrupar", "términos semejantes", "despejar", "resolver", "x"])

    private static let historias = Pagina(
        clase: "Historias con 𝒙",
        ejemplo: .init(titulo: "3 jugos iguales y un pan de 10: son 40", pasos: [
            .init("¿Qué no sabes? Lo que cuesta un jugo. Esa es la 𝒙."),
            .init("Escríbela como la cuentas: jugos, más pan, son 40.", "3𝒙 + 10 = 40"),
            .init("Quita el pan.", "3𝒙 = 30"),
            .init("Reparte entre 3: cada jugo cuesta 10 pesos.", "𝒙 = 10"),
            .init("Regresa a la historia: 3 jugos de 10, más el pan.", "3(10) + 10 = 40"),
        ]),
        porque: "La 𝒙 se guarda para lo que te preguntan. El total no puede ser 𝒙, porque ese ya lo sabes. Y al final compruebas con la historia, no solo con la cuenta.",
        otro: .init(titulo: "En 5 años Ana tendrá 17. ¿Cuántos tiene?", pasos: [
            .init("Su edad de hoy es 𝒙. En 5 años tendrá 5 más.", "𝒙 + 5 = 17"),
            .init("Quita 5 de los dos lados.", "𝒙 = 12"),
            .init("Tiene 12. En 5 años tendrá 17: sí es.", "12 + 5 = 17"),
        ]),
        palabras: ["historia", "lo que te preguntan"], tambien: ["problemas", "plantear", "traducir", "edades", "x"])

    private static let inesperadas = Pagina(
        clase: "Respuestas que no esperas",
        ejemplo: .init(titulo: "Subió 5 grados y quedó en 3", pasos: [
            .init("¿En cuánto estaba? Eso es 𝒙.", "𝒙 + 5 = 3"),
            .init("Quita 5 de los dos lados. Cruzas el cero.", "3 − 5 = −2"),
            .init("Estaba a 2 grados bajo cero.", "𝒙 = −2"),
            .init("Comprueba.", "−2 + 5 = 3"),
        ]),
        porque: "La 𝒙 puede ser cualquier número: negativo o con punto. Que se vea raro no quiere decir que esté mal. Lo que te dice si está bien es comprobar.",
        otro: .init(titulo: "2 personas se reparten 5 panes", pasos: [
            .init("A cada una le toca 𝒙.", "2𝒙 = 5"),
            .init("Divide entre 2. No sale entero.", "5 ÷ 2 = 2.5"),
            .init("Comprueba. ¡Sí da!", "2(2.5) = 5"),
            .init("Piensa en la historia: 2.5 panes sí se puede; 2.5 personas, no."),
        ]),
        palabras: ["negativa", "comprobar"], tambien: ["decimal", "punto", "negativo", "solución", "x"])
}
