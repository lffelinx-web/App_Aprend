/// El capítulo de Operaciones y jerarquía en el cuaderno. Dice lo mismo que las clases, con los mismos ejemplos.
extension TemaJerarquia {
    static let cuaderno: [Pagina] = [charolas, reparto, primero, dosPaquetes, parentesis, masYMenos, porYEntre, largas, elOrden, porPartes, repartir]

    private static let charolas = Pagina(
        clase: "Charolas y sueltas",
        ejemplo: .init(titulo: "3 charolas de 4 conchas y 2 sueltas", pasos: [
            .init("Las charolas son un paquete: 3 veces 4."),
            .init("Escribe la cuenta: las sueltas, más el paquete.", "2 + 3 × 4"),
            .init("Primero cuenta el paquete.", "3 × 4 = 12"),
            .init("Después suma las sueltas.", "2 + 12 = 14"),
        ]),
        porque: "Las conchas sueltas no vienen en charola. Si sumas primero 2 + 3, estás contando 5 charolas, y solo hay 3.",
        otro: .init(titulo: "¿Cuánto es 1 + 2 × 3?", pasos: [
            .init("El paquete es 2 × 3.", "2 × 3 = 6"),
            .init("Lo suelto es el 1.", "1 + 6 = 7"),
        ]),
        palabras: ["paquete", "sueltas"], tambien: ["multiplicación", "sumar", "jerarquía"])

    private static let reparto = Pagina(
        clase: "Repartir también va antes",
        ejemplo: .init(titulo: "Tenías 2 conchas y te toca un reparto", pasos: [
            .init("Reparten 12 conchas en 3 charolas y te llevas una.", "2 + 12 ÷ 3"),
            .init("Primero el reparto.", "12 ÷ 3 = 4"),
            .init("Después, las 2 que ya tenías.", "2 + 4 = 6"),
        ]),
        porque: "Tus 2 conchas no se reparten: ya eran tuyas. Si sumas primero, las metes al reparto y la cuenta ya cuenta otra historia.",
        otro: .init(titulo: "¿Cuánto es 10 − 8 ÷ 2?", pasos: [
            .init("Primero el reparto.", "8 ÷ 2 = 4"),
            .init("Después la resta.", "10 − 4 = 6"),
        ]),
        palabras: ["dividir", "reparto"], tambien: ["división", "jerarquía"])

    private static let primero = Pagina(
        clase: "¿Qué va primero?",
        ejemplo: .init(titulo: "Pagas 3 jugos de $8 con un billete de $50", pasos: [
            .init("Escribe la cuenta completa.", "50 − 3 × 8"),
            .init("Primero × y ÷: lo que cuestan los jugos.", "3 × 8 = 24"),
            .init("Después + y −: lo que te queda.", "50 − 24 = 26"),
        ]),
        porque: "Es un acuerdo que usa todo el mundo, para que una misma cuenta siempre dé lo mismo. Y va con la historia: primero sabes cuánto pagas, y luego cuánto te queda.",
        otro: .init(titulo: "¿Cuánto es 10 + 12 ÷ 3?", pasos: [
            .init("Busca si hay × o ÷. Sí: el ÷ va primero.", "12 ÷ 3 = 4"),
            .init("Ya solo queda la suma.", "10 + 4 = 14"),
        ]),
        palabras: ["regla"], tambien: ["jerarquía", "orden de las operaciones"])

    private static let dosPaquetes = Pagina(
        clase: "Dos paquetes juntos",
        ejemplo: .init(titulo: "Una mesa con 2 × 5 y otra con 3 × 4", pasos: [
            .init("2 charolas de 5 y 3 charolas de 4. Se juntan con un +.", "2 × 5 + 3 × 4"),
            .init("Termina el primer paquete.", "2 × 5 = 10"),
            .init("Termina el segundo.", "3 × 4 = 12"),
            .init("Ahora sí, júntalos.", "10 + 12 = 22"),
        ]),
        porque: "El 3 va con el 4: son 3 charolas de 4. Si lo sumas antes con el 10, rompes ese paquete. Puedes empezar por el paquete que quieras, pero termina los dos.",
        otro: .init(titulo: "¿Cuánto es 4 × 2 + 6 ÷ 3?", pasos: [
            .init("Un paquete.", "4 × 2 = 8"),
            .init("El otro, que es un reparto.", "6 ÷ 3 = 2"),
            .init("El + va al final.", "8 + 2 = 10"),
        ]),
        palabras: ["paquete"], tambien: ["jerarquía", "dos multiplicaciones"])

    private static let parentesis = Pagina(
        clase: "Los paréntesis mandan",
        ejemplo: .init(titulo: "4 bolsas con 2 conchas y 3 donas", pasos: [
            .init("Lo de cada bolsa va junto: enciérralo.", "(2 + 3) × 4"),
            .init("Primero lo de adentro.", "2 + 3 = 5"),
            .init("Después, por las bolsas.", "5 × 4 = 20"),
        ]),
        porque: "El paréntesis avisa que algo va junto. Sin él, la cuenta sería 2 + 3 × 4 = 14: 2 conchas sueltas y 3 paquetes de 4. Es otra historia.",
        otro: .init(titulo: "¿Cuánto es 3 × (8 − 2)?", pasos: [
            .init("Primero lo de adentro, aunque sea una resta.", "8 − 2 = 6"),
            .init("Después lo de afuera.", "3 × 6 = 18"),
            .init("Si el × ya iba primero, el paréntesis no cambia nada.", "2 + (3 × 4) = 14"),
        ]),
        palabras: ["paréntesis"], tambien: ["jerarquía", "agrupar"])

    private static let masYMenos = Pagina(
        clase: "Cuando empatan + y −",
        ejemplo: .init(titulo: "Tienes $10, gastas $4 y te regalan $3", pasos: [
            .init("Escríbelo en el orden en que pasó.", "10 − 4 + 3"),
            .init("Empatan: empieza por la izquierda.", "10 − 4 = 6"),
            .init("Y sigue.", "6 + 3 = 9"),
        ]),
        porque: "El menos solo le toca al 4, que es lo que gastaste. Si sumas primero 4 + 3, estarías gastando también los 3 pesos que te regalaron.",
        otro: .init(titulo: "¿Cuánto es 12 − 5 − 2?", pasos: [
            .init("Con dos restas es igual: de izquierda a derecha.", "12 − 5 = 7"),
            .init("Luego la otra.", "7 − 2 = 5"),
        ]),
        palabras: ["empatan", "de izquierda a derecha"], tambien: ["empate", "suma y resta", "jerarquía"])

    private static let porYEntre = Pagina(
        clase: "Cuando empatan × y ÷",
        ejemplo: .init(titulo: "Reparten 12 en 3 charolas y te llevas 2", pasos: [
            .init("Escríbelo en el orden en que pasó.", "12 ÷ 3 × 2"),
            .init("Empatan: empieza por la izquierda.", "12 ÷ 3 = 4"),
            .init("Y sigue.", "4 × 2 = 8"),
        ]),
        porque: "El × y el ÷ son del mismo equipo, aunque siempre digan primero «por». Si multiplicas antes, 12 ÷ 6 da 2, y tú te llevaste 2 charolas de 4 conchas.",
        otro: .init(titulo: "¿Cuánto es 20 ÷ 2 ÷ 5?", pasos: [
            .init("De izquierda a derecha.", "20 ÷ 2 = 10"),
            .init("Luego el otro reparto.", "10 ÷ 5 = 2"),
        ]),
        palabras: ["empatan", "mismo equipo"], tambien: ["empate", "multiplicación y división", "jerarquía"])

    private static let largas = Pagina(
        clase: "Cuentas largas",
        ejemplo: .init(titulo: "¿Cuánto es 8 + 2 × (5 − 1)?", pasos: [
            .init("Uno: lo que tiene paréntesis.", "5 − 1 = 4"),
            .init("Vuelve a escribir la cuenta, ya más corta.", "8 + 2 × 4"),
            .init("Dos: los paquetes, × y ÷.", "2 × 4 = 8"),
            .init("Tres: juntar o quitar, + y −.", "8 + 8 = 16"),
        ]),
        porque: "En cada renglón haces una sola operación y copias lo demás igual. Así no te pierdes, y si algo sale mal, encuentras rápido en qué renglón fue.",
        otro: .init(titulo: "El orden, siempre", pasos: [
            .init("Primero, lo de adentro de los paréntesis.", "( )"),
            .init("Después, los paquetes.", "× ÷"),
            .init("Al final, juntar o quitar.", "+ −"),
            .init("Si empatan, de izquierda a derecha."),
        ]),
        palabras: ["renglón"], tambien: ["jerarquía", "orden de las operaciones", "pasos"])

    private static let elOrden = Pagina(
        clase: "¿Importa el orden?",
        ejemplo: .init(titulo: "¿Cuándo puedo cambiar el orden?", pasos: [
            .init("Al multiplicar, sí. Son las mismas conchas, vistas de lado.", "3 × 4 = 4 × 3"),
            .init("Al sumar, también. Se llama propiedad conmutativa.", "2 + 5 = 5 + 2"),
            .init("Al restar, no: uno da 3 y el otro, −3.", "5 − 2 > 2 − 5"),
            .init("Al dividir, tampoco: uno da 3 y el otro, un pedazo.", "6 ÷ 2 > 2 ÷ 6"),
        ]),
        porque: "3 renglones de 4 conchas, si giras la hoja, son 4 renglones de 3. No quitaste ni pusiste ninguna. En la resta no pasa igual: tener 5 y gastar 2 no es tener 2 y gastar 5.",
        otro: .init(titulo: "Elige cuáles juntar primero", pasos: [
            .init("En puras sumas, busca las que dan 10.", "17 + (8 + 2) = 27"),
            .init("En puras multiplicaciones, busca las que dan 100.", "25 × 4 = 100"),
            .init("Así 25 × 7 × 4 sale rápido. Se llama propiedad asociativa.", "100 × 7 = 700"),
        ]),
        palabras: ["conmutativa", "asociativa"], tambien: ["propiedades", "voltear"])

    private static let porPartes = Pagina(
        clase: "Multiplicar por partes",
        ejemplo: .init(titulo: "6 charolas de 14 conchas", pasos: [
            .init("Parte el 14 en 10 y lo que falta.", "14 = 10 + 4"),
            .init("Multiplica la parte del 10.", "6 × 10 = 60"),
            .init("Multiplica la otra parte.", "6 × 4 = 24"),
            .init("Junta las dos.", "60 + 24 = 84"),
        ]),
        porque: "Son las mismas conchas, contadas en dos montones: ninguna se queda fuera. Y sirve porque por 10 es fácil: solo agregas un 0. Así puedes con números grandes sin escribir.",
        otro: .init(titulo: "5 boletos de $23", pasos: [
            .init("23 es 20 y 3. Para 5 × 20: 5 por 2 son 10, y agregas un 0.", "5 × 20 = 100"),
            .init("La otra parte.", "5 × 3 = 15"),
            .init("Júntalas: pagas 115 pesos.", "100 + 15 = 115"),
        ]),
        palabras: ["partir"], tambien: ["de memoria", "cálculo mental", "números grandes", "distributiva"])

    private static let repartir = Pagina(
        clase: "Repartir el ×",
        ejemplo: .init(titulo: "Reparte 6 × (10 + 4)", pasos: [
            .init("El 6 le toca al 10.", "6 × 10 = 60"),
            .init("Y también le toca al 4.", "6 × 4 = 24"),
            .init("Junta los dos. Se llama propiedad distributiva.", "6 × (10 + 4) = 60 + 24"),
        ]),
        porque: "Son 6 charolas, y cada una trae 10 conchas y 4 más. Si el 6 solo va con el 10, cuentas las 4 de una sola charola y te faltan 20.",
        otro: .init(titulo: "¿Cuándo conviene repartir?", pasos: [
            .init("Si es fácil sumar lo de adentro, suma primero.", "3 × (2 + 4) = 3 × 6"),
            .init("Si te queda un número difícil, reparte.", "6 × 14 = 60 + 24"),
            .init("También sirve con una resta: 19 es 20 menos 1.", "5 × (20 − 1) = 100 − 5"),
            .init("Si adentro hay un número escondido, no hay de otra: repartes."),
        ]),
        palabras: ["distributiva", "repartir"], tambien: ["propiedades", "paréntesis", "álgebra"])
}
