/// El capítulo de Proporciones y porcentajes en el cuaderno. Dice lo mismo que las clases, con los mismos ejemplos.
extension TemaProporciones {
    static let cuaderno: [Pagina] = [juntas, multiplicar, uno, cien, cinco, formas, porcentaje, descuentos, aumentos]

    private static let juntas = Pagina(
        clase: "Crecen juntas",
        ejemplo: .init(titulo: "2 kilos cuestan $30. ¿Y 8 kilos?", pasos: [
            .init("¿Cuántas veces caben 2 kilos en 8?", "8 ÷ 2 = 4"),
            .init("Son 4 veces los kilos: también son 4 veces el precio.", "30 × 4 = 120"),
            .init("8 kilos cuestan 120 pesos."),
        ]),
        porque: "Cada 2 kilos cuestan 30, siempre. Si llevas 4 veces 2 kilos, pagas 4 veces 30. Por eso se multiplica, y no se suma.",
        otro: .init(titulo: "¿Es proporcional?", pasos: [
            .init("Tortillas: el doble de kilos cuesta el doble. Sí es.", "30 × 2 = 60"),
            .init("Tu estatura: a los 10 años mides 140."),
            .init("El doble serían 280. ¡A los 20 años nadie mide eso! No es proporcional.", "140 × 2 = 280"),
        ]),
        palabras: ["proporcionales", "doble", "triple"], tambien: ["proporcionalidad directa", "regla de tres", "razón"])

    private static let multiplicar = Pagina(
        clase: "Multiplicar o dividir",
        ejemplo: .init(titulo: "6 kilos cuestan $90. ¿Y 2 kilos?", pasos: [
            .init("Quieres menos: divide. ¿Entre cuánto?", "6 ÷ 2 = 3"),
            .init("De 6 a 2 kilos se divide entre 3.", "6 ÷ 3 = 2"),
            .init("Haz lo mismo con el precio.", "90 ÷ 3 = 30"),
            .init("2 kilos cuestan 30 pesos."),
        ]),
        porque: "Los kilos y el precio crecen y bajan juntos. Lo que le hagas a uno se lo haces al otro. Si restas 4 a los dos, 2 kilos saldrían en 86: casi lo mismo que 6.",
        otro: .init(titulo: "4 kilos cuestan $60. ¿Y 12 kilos?", pasos: [
            .init("Quieres más: multiplica. ¿Por cuánto?", "12 ÷ 4 = 3"),
            .init("El precio también va por 3.", "60 × 3 = 180"),
            .init("12 kilos cuestan 180 pesos."),
        ]),
        palabras: ["multiplicar", "dividir"], tambien: ["proporcionalidad directa", "regla de tres", "factor"])

    private static let uno = Pagina(
        clase: "El valor de uno",
        ejemplo: .init(titulo: "5 conchas cuestan $40. ¿Y 3 conchas?", pasos: [
            .init("Busca cuánto cuesta una: reparte el dinero entre las 5.", "40 ÷ 5 = 8"),
            .init("Ahora multiplica por las que quieres.", "3 × 8 = 24"),
            .init("3 conchas cuestan 24 pesos."),
        ]),
        porque: "De 5 a 3 no hay un número fácil para dividir. Pero si pasas por una, ya puedes llegar a cualquier cantidad. Ese precio de una es el valor unitario.",
        otro: .init(titulo: "¿Qué conviene: 6 por $48 u 8 por $56?", pasos: [
            .init("En el paquete de 6, cada jugo sale a 8.", "48 ÷ 6 = 8"),
            .init("En el de 8, cada uno sale a 7.", "56 ÷ 8 = 7"),
            .init("Conviene el de 8. Cuesta más, pero trae más y cada uno sale más barato."),
        ]),
        palabras: ["valor unitario"], tambien: ["regla de tres", "precio por pieza", "comparar precios", "proporcionalidad"])

    private static let cien = Pagina(
        clase: "De cada cien",
        ejemplo: .init(titulo: "¿Cuánto es el 30 % de $200?", pasos: [
            .init("Los 200 pesos completos son el 100 %."),
            .init("El 10 % es una de 10 partes iguales.", "200 ÷ 10 = 20"),
            .init("El 30 % son 3 de esas partes.", "20 × 3 = 60"),
        ]),
        porque: "«Por ciento» quiere decir «de cada cien». Si partes el 100 % en 10 pedazos, cada uno es el 10 %. Por eso sacar el 10 % es dividir entre 10.",
        otro: .init(titulo: "Los atajos, con $80", pasos: [
            .init("El 50 % es la mitad.", "80 ÷ 2 = 40"),
            .init("El 25 % es la cuarta parte.", "80 ÷ 4 = 20"),
            .init("El 10 % es entre 10.", "80 ÷ 10 = 8"),
            .init("Ojo: el 20 % de 100 son 20, pero el de 50 son 10. Depende del total."),
        ]),
        palabras: ["por ciento", "total"], tambien: ["porcentaje", "tanto por ciento", "mitad", "cuarta parte"])

    private static let cinco = Pagina(
        clase: "5 %, 15 % y los demás",
        ejemplo: .init(titulo: "¿Cuánto es el 15 % de $200?", pasos: [
            .init("Saca el 10 %.", "200 ÷ 10 = 20"),
            .init("El 5 % es la mitad de eso.", "20 ÷ 2 = 10"),
            .init("El 15 % son los dos juntos.", "20 + 10 = 30"),
        ]),
        porque: "Con 10 % y 5 % armas muchos: 35 % es 3 veces el 10 % y una vez el 5 %. No tienes que aprenderte cada porcentaje, solo juntar piezas.",
        otro: .init(titulo: "¿Y uno raro? El 12 % de $200", pasos: [
            .init("Saca el 1 %: divide entre 100.", "200 ÷ 100 = 2"),
            .init("El 12 % son 12 veces eso.", "12 × 2 = 24"),
            .init("Con el 1 % sacas cualquiera, aunque salga con punto: el 1 % de 50.", "50 ÷ 100 = 0.5"),
        ]),
        palabras: ["mitad", "1 %"], tambien: ["porcentaje", "propina", "calcular", "de memoria"])

    private static let formas = Pagina(
        clase: "Tres formas de decirlo",
        ejemplo: .init(titulo: "Escribe el 30 % de tres formas", pasos: [
            .init("Con el signo: 30 de cada cien.", "30 %"),
            .init("Como fracción de 100. Más simple, 3/10.", "30/100 = 3/10"),
            .init("Con punto: 30 centésimos. El último cero sobra.", "0.30 = 0.3"),
        ]),
        porque: "Las tres dicen lo mismo: 30 de cada 100. La raya de la fracción divide, y 30 entre 100 son 0.30. Usa la que te sirva mejor para la cuenta.",
        otro: .init(titulo: "¿Para qué sirve el punto?", pasos: [
            .init("Con el decimal calculas de un jalón: el 30 % de 200.", "0.3 × 200 = 60"),
            .init("El 7 % lleva un cero: son 7 centésimos.", "7/100 = 0.07"),
            .init("0.7 sería el 70 %.", "70/100 = 0.7"),
            .init("Conviene saberse la mitad, 50 %, y la cuarta parte, 25 %.", "1/4 = 0.25"),
        ]),
        palabras: ["fracción", "decimal", "centésimos"], tambien: ["porcentaje", "convertir", "equivalencias", "calculadora"])

    private static let porcentaje = Pagina(
        clase: "¿Qué porcentaje es?",
        ejemplo: .init(titulo: "12 de 40 alumnos usan lentes", pasos: [
            .init("La parte es 12 y el total es 40.", "12/40"),
            .init("Divide la parte entre el total.", "12 ÷ 40 = 0.3"),
            .init("0.3 es lo mismo que 0.30: 30 centésimos.", "0.30 = 30 %"),
        ]),
        porque: "El porcentaje dice cuántos serían si el total fuera 100. 12 de 40 es lo mismo que 30 de 100. Por eso no puedes decir que es el 12 %.",
        otro: .init(titulo: "Lo mismo, con la barra", pasos: [
            .init("El total, 40, es el 100 %. Saca el 10 %.", "40 ÷ 10 = 4"),
            .init("¿Cuántas veces cabe ese 4 en 12?", "12 ÷ 4 = 3"),
            .init("Son 3 partes de 10 %.", "3 × 10 % = 30 %"),
        ]),
        palabras: ["parte", "total"], tambien: ["porcentaje", "calificación", "sacar el porcentaje", "aciertos"])

    private static let descuentos = Pagina(
        clase: "Los descuentos",
        ejemplo: .init(titulo: "Tenis de $500 con 20 % de descuento", pasos: [
            .init("Saca el 10 %.", "500 ÷ 10 = 50"),
            .init("El 20 % son 2 partes: es lo que te quitan.", "50 × 2 = 100"),
            .init("Pagas lo que queda.", "500 − 100 = 400"),
        ]),
        porque: "El precio completo es el 100 %. Si te quitan el 20 %, queda el 80 %, y eso es lo que pagas. Los 100 pesos son lo que te ahorras, no lo que pagas.",
        otro: .init(titulo: "El atajo: paga lo que queda", pasos: [
            .init("Si quitan 20 %, pagas el 80 %.", "100 % − 20 % = 80 %"),
            .init("El 80 % son 8 partes de 50.", "50 × 8 = 400"),
            .init("Con 15 % en algo de $200: te quitan 30.", "200 − 30 = 170"),
        ]),
        palabras: ["descuento", "lo que queda"], tambien: ["rebaja", "oferta", "porcentaje", "ahorro", "precio final"])

    private static let aumentos = Pagina(
        clase: "Los aumentos",
        ejemplo: .init(titulo: "Un boleto de $80 sube 25 %", pasos: [
            .init("Primero, cuánto sube. El 25 % es la cuarta parte.", "80 ÷ 4 = 20"),
            .init("Luego, se lo sumas al precio.", "80 + 20 = 100"),
            .init("Ahora cuesta 100 pesos."),
        ]),
        porque: "Pagas lo de antes, que es el 100 %, y además el aumento. Con 25 % más pagas el 125 %. El IVA funciona igual: es un 16 % que se suma.",
        otro: .init(titulo: "¿Sube 10 % y baja 10 %? No regresa", pasos: [
            .init("Algo de $100 sube 10 %.", "100 + 10 = 110"),
            .init("Ahora el 10 % se saca de 110.", "110 ÷ 10 = 11"),
            .init("Baja 11, no 10. Queda más barato que al principio.", "110 − 11 = 99"),
        ]),
        palabras: ["aumento", "IVA"], tambien: ["incremento", "impuesto", "porcentaje", "subir de precio"])
}
