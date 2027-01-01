/// El capítulo de Datos y azar en el cuaderno. Dice lo mismo que las clases, con los mismos ejemplos.
extension TemaDatos {
    static let cuaderno: [Pagina] = [contar, parte, barras, pastel, escoger, moda, media, mediana, dosEnMedio, rango, cualUso, azar, probable, listas, multiplicar, probar]

    private static let contar = Pagina(
        clase: "Cuenta y anota",
        ejemplo: .init(titulo: "¿Cuántas canicas salieron de cada color?", pasos: [
            .init("Haz una tabla con un renglón para cada color."),
            .init("Por cada canica, pon una rayita y táchala. La quinta va atravesada."),
            .init("Cuenta las rayitas: esa es la frecuencia.", "rosa: 6"),
            .init("Revisa: las frecuencias suman las que sacaste.", "6 + 4 + 2 = 12"),
        ]),
        porque: "Con rayitas recorres los datos una sola vez, aunque sean mil. Si cuentas cada color por separado, los recorres muchas veces y es fácil perderse.",
        otro: .init(titulo: "¿Cuántos hermanos tienen 10 amigos?", pasos: [
            .init("A la izquierda va la respuesta: 0, 1, 2 o 3 hermanos."),
            .init("A la derecha, cuántos amigos la dieron."),
            .init("El dato es 1 hermano, y su frecuencia son 4 amigos.", "1 hermano: 4"),
            .init("Suma para revisar.", "2 + 4 + 3 + 1 = 10"),
        ]),
        palabras: ["frecuencia", "tabla", "rayitas", "dato"], tambien: ["frecuencia absoluta", "conteo", "encuesta", "contar"])

    private static let parte = Pagina(
        clase: "¿Qué parte es?",
        ejemplo: .init(titulo: "6 goles de 20 tiros", pasos: [
            .init("Escríbelo como parte del total.", "6/20"),
            .init("¿Cuántas veces cabe el 20 en 100?", "20 × 5 = 100"),
            .init("Haz lo mismo con el 6.", "6 × 5 = 30"),
            .init("Son 30 de cada 100.", "30 %"),
        ]),
        porque: "Seis goles pueden ser muchos o pocos: depende de cuántos tiros hubo. En porcentaje, todos quedan sobre 100 y ya se pueden comparar.",
        otro: .init(titulo: "¿Quién acertó mejor?", pasos: [
            .init("Leo: 40 de 50. El 50 cabe 2 veces en 100.", "40 × 2 = 80"),
            .init("Luz: 60 de 100. Ya está sobre 100.", "60 %"),
            .init("Le fue mejor a Leo, aunque Luz tiene más aciertos.", "80 > 60"),
        ]),
        palabras: ["frecuencia relativa", "porcentaje", "total", "fracción"], tambien: ["parte", "comparar", "100"])

    private static let barras = Pagina(
        clase: "Gráficas de barras",
        ejemplo: .init(titulo: "Los sabores de 20 personas", pasos: [
            .init("Abajo, en la línea acostada, van los sabores."),
            .init("En la línea parada van los números, desde el 0."),
            .init("Cada barra sube hasta su frecuencia.", "fresa: 8"),
            .init("Si queda entre dos números, está a la mitad.", "entre 4 y 6: 5"),
        ]),
        porque: "Todas las barras son igual de anchas. Así, lo único que cambia es la altura y de un vistazo se ve cuál es mayor.",
        otro: .init(titulo: "¿Te están engañando?", pasos: [
            .init("Mira en qué número empieza la línea parada.", "¡en 80!"),
            .init("De 80 a 95 y de 80 a 85 parece el triple.", "15 ÷ 5 = 3"),
            .init("Desde el 0 son 95 y 85: casi iguales.", "95 − 85 = 10"),
        ]),
        palabras: ["barras", "gráfica", "línea parada"], tambien: ["eje", "altura", "engañosa", "escala", "leer gráficas"])

    private static let pastel = Pagina(
        clase: "Gráficas de pastel",
        ejemplo: .init(titulo: "¿Cuánto abre el 30 %?", pasos: [
            .init("El círculo completo es el 100 % y mide 360°."),
            .init("Saca el 10 %: la décima parte.", "360 ÷ 10 = 36"),
            .init("El 30 % son tres de esas.", "3 × 36 = 108"),
        ]),
        porque: "La mitad de los datos ocupa la mitad del círculo, y la cuarta parte, un cuarto. Los grados reparten la vuelta igual que los porcentajes reparten el total.",
        otro: .init(titulo: "20 alumnos: a pie 10, camión 6, bici 4", pasos: [
            .init("Primero, el porcentaje de cada uno.", "50 + 30 + 20 = 100"),
            .init("La mitad abre media vuelta.", "360 ÷ 2 = 180"),
            .init("El 20 % son dos de 10 %.", "2 × 36 = 72"),
            .init("Revisa: juntos dan la vuelta completa.", "180 + 108 + 72 = 360"),
        ]),
        palabras: ["pastel", "rebanada", "grados", "transportador"], tambien: ["gráfica circular", "360", "círculo", "porcentaje"])

    private static let escoger = Pagina(
        clase: "¿Cuál gráfica conviene?",
        ejemplo: .init(titulo: "Leo gastó $100", pasos: [
            .init("¿Qué parte fue en comida? En el pastel se ve la mitad.", "50 %"),
            .init("¿Cuánto más gastó en camión que lo que ahorró? En barras se lee.", "30 − 20 = 10"),
        ]),
        porque: "El pastel enseña las partes de un todo. Las barras ponen todo lado a lado, desde el mismo piso, y por eso se nota hasta una diferencia chica.",
        otro: .init(titulo: "¿Se puede hacer un pastel?", pasos: [
            .init("Las temperaturas de la semana no forman un todo: van en barras."),
            .init("Las partes deben juntar 100 %. Si pasan, no se puede.", "60 + 30 + 20 = 110"),
            .init("Con muchas partes se vuelve un enredo: mejor barras."),
        ]),
        palabras: ["barras", "pastel", "un todo"], tambien: ["comparar", "cuál conviene", "elegir gráfica"])

    private static let moda = Pagina(
        clase: "La moda",
        ejemplo: .init(titulo: "¿Qué número de zapato se vende más?", pasos: [
            .init("Cuenta cuántas veces sale cada número."),
            .init("El 25 salió 4 veces, más que ningún otro.", "25: 4 veces"),
            .init("La moda es el dato, no cuántas veces salió.", "moda: 25"),
        ]),
        porque: "La moda dice qué es lo más común. Como no hay que sumar nada, es la única que también sirve con palabras: sabores, colores o deportes.",
        otro: .init(titulo: "Empates", pasos: [
            .init("En 3, 3, 5, 7, 7 hay dos que se repiten igual.", "modas: 3 y 7"),
            .init("En 2, 4, 5, 8, 9 ninguno se repite.", "no hay moda"),
        ]),
        palabras: ["moda", "se repite", "empate"], tambien: ["más común", "dos modas", "bimodal"])

    private static let media = Pagina(
        clase: "La media",
        ejemplo: .init(titulo: "La media de 2, 7 y 3 libros", pasos: [
            .init("Junta todo.", "2 + 7 + 3 = 12"),
            .init("Repártelo entre los 3 amigos.", "12 ÷ 3 = 4"),
            .init("Revisa: queda entre el menor y el mayor.", "2 < 4 < 7"),
        ]),
        porque: "Es como emparejar torres: las altas les pasan cubos a las bajas hasta que todas miden igual. Sumar y dividir hace lo mismo, de un jalón.",
        otro: .init(titulo: "Cuando hay un cero", pasos: [
            .init("Tres personas tienen 0, 5 y 4.", "0 + 5 + 4 = 9"),
            .init("Son 3 personas, no 2: el 0 también cuenta.", "9 ÷ 3 = 3"),
            .init("Puede salir con punto.", "7 ÷ 2 = 3.5"),
        ]),
        palabras: ["media", "promedio", "emparejar", "parejo"], tambien: ["media aritmética", "calificación", "suma y divide"])

    private static let mediana = Pagina(
        clase: "La mediana",
        ejemplo: .init(titulo: "La mediana de 7, 2, 9, 4 y 3", pasos: [
            .init("Primero, ordénalos.", "2, 3, 4, 7, 9"),
            .init("Tacha uno de cada lado hasta que quede uno."),
            .init("Quedó el de en medio.", "mediana: 4"),
        ]),
        porque: "La mediana parte al grupo a la mitad: hay tantos antes como después. Si no están en orden, el de en medio no dice nada.",
        otro: .init(titulo: "Con repetidos", pasos: [
            .init("Escríbelos todos: cada uno es una persona distinta.", "3, 3, 3, 5, 8, 9, 9"),
            .init("Tres antes y tres después.", "mediana: 5"),
            .init("De mayor a menor también sirve: en medio queda el mismo."),
        ]),
        palabras: ["mediana", "en medio", "en orden"], tambien: ["ordenar", "centro", "mitad"])

    private static let dosEnMedio = Pagina(
        clase: "Dos en medio",
        ejemplo: .init(titulo: "La mediana de 10, 11, 12, 14, 15 y 18", pasos: [
            .init("Tacha uno de cada lado. Quedan dos.", "12 y 14"),
            .init("Súmalos.", "12 + 14 = 26"),
            .init("Divide entre 2.", "26 ÷ 2 = 13"),
        ]),
        porque: "Si escoges el 12, quedan dos antes y tres después: no es la mitad. Con 13, quedan tres de cada lado. Por eso va justo entre los dos.",
        otro: .init(titulo: "¿Uno o dos en medio?", pasos: [
            .init("Si los datos son impares, queda uno.", "5 datos: uno"),
            .init("Si son pares, quedan dos.", "6 datos: dos"),
            .init("Entre 7 y 8 sale con punto.", "15 ÷ 2 = 7.5"),
        ]),
        palabras: ["par", "impar", "mediana"], tambien: ["dos datos en medio", "entre dos", "mitad"])

    private static let rango = Pagina(
        clase: "El rango",
        ejemplo: .init(titulo: "¿Quién es más parejo?", pasos: [
            .init("Beto sacó 5, 7, 10 y 10. Mayor menos menor.", "10 − 5 = 5"),
            .init("Ana sacó 7, 8, 8 y 9.", "9 − 7 = 2"),
            .init("Los dos promedian 8, pero Ana es más pareja.", "2 < 5"),
        ]),
        porque: "El promedio no dice si los datos están juntos o separados. El rango sí: es lo que hay de punta a punta, del menor al mayor.",
        otro: .init(titulo: "De −3° a 12°", pasos: [
            .init("Del −3 al 0 hay 3; del 0 al 12 hay 12.", "3 + 12 = 15"),
            .init("Con resta sale igual.", "12 − (−3) = 15"),
        ]),
        palabras: ["rango", "mayor", "menor"], tambien: ["dispersión", "diferencia", "temperatura", "separados"])

    private static let cualUso = Pagina(
        clase: "¿Cuál uso?",
        ejemplo: .init(titulo: "Cinco sueldos: 5, 6, 7, 8 y 74 mil", pasos: [
            .init("La media.", "100 ÷ 5 = 20"),
            .init("La mediana: el de en medio.", "7"),
            .init("Nadie gana 20. La mediana se parece más a lo que ganan casi todos."),
        ]),
        porque: "La media usa todos los datos, así que uno muy lejano la jala hacia él. La mediana solo ve quién está en medio: no le importa qué tan lejos esté.",
        otro: .init(titulo: "¿Cuál escojo?", pasos: [
            .init("Sin datos lejanos, la media.", "7, 8, 8, 9: media 8"),
            .init("Con uno muy lejano, la mediana."),
            .init("Para lo más común, o con palabras, la moda."),
            .init("Un dato raro no se borra: se revisa."),
        ]),
        palabras: ["lejano", "media", "mediana", "moda"], tambien: ["dato atípico", "promedio", "cuál conviene", "sueldo"])

    private static let azar = Pagina(
        clase: "¿Seguro o imposible?",
        ejemplo: .init(titulo: "Con un dado", pasos: [
            .init("Un 7: no hay esa cara.", "imposible"),
            .init("Un 5: puede salir o no.", "posible"),
            .init("Menos de 7: todas las caras cumplen.", "seguro"),
        ]),
        porque: "Hay azar cuando sabes qué puede salir, pero no qué va a salir. 3 + 4 siempre da 7: ahí no hay azar. En un volado, sí.",
        otro: .init(titulo: "Ya salieron 5 rosas. ¿Toca amarilla?", pasos: [
            .init("Regresaste cada canica: la bolsa está igual.", "4 rosas, 2 amarillas"),
            .init("Amarilla es posible, pero no segura."),
        ]),
        palabras: ["azar", "imposible", "posible", "seguro"], tambien: ["suerte", "dado", "volado", "evento"])

    private static let probable = Pagina(
        clase: "Más o menos probable",
        ejemplo: .init(titulo: "Con un dado: ¿par o más de 4?", pasos: [
            .init("Par: sirven 2, 4 y 6.", "3 de 6"),
            .init("Más de 4: sirven 5 y 6.", "2 de 6"),
            .init("Par tiene más a favor: es más probable.", "3 > 2"),
        ]),
        porque: "Cada cara sale igual de fácil. Entonces, mientras más caras te sirvan, más fácil es que salga una. Poco probable no es imposible: solo sale menos veces.",
        otro: .init(titulo: "¿De qué bolsa saco una rosa?", pasos: [
            .init("A: 3 rosas de 4.", "75 %"),
            .init("B: 5 rosas de 10.", "50 %"),
            .init("B tiene más rosas, pero también más amarillas. Conviene la A.", "75 > 50"),
        ]),
        palabras: ["más probable", "a favor", "resultado"], tambien: ["probabilidad", "comparar", "dado", "igual de probables"])

    private static let listas = Pagina(
        clase: "Todo lo que puede salir",
        ejemplo: .init(titulo: "Dos volados seguidos", pasos: [
            .init("Deja fija el águila y cambia el segundo.", "AA, AS"),
            .init("Ahora deja fijo el sol.", "SA, SS"),
            .init("Son cuatro. AS y SA son distintos.", "2 + 2 = 4"),
        ]),
        porque: "Si escribes como se te ocurre, repites unos y olvidas otros. En orden, se nota luego luego cuál falta. El árbol hace lo mismo con dibujo.",
        otro: .init(titulo: "Números con 1, 2 y 3, sin repetir cifra", pasos: [
            .init("Primera cifra 1.", "12, 13"),
            .init("Primera cifra 2.", "21, 23"),
            .init("Primera cifra 3.", "31, 32"),
            .init("Dos por cada una.", "2 + 2 + 2 = 6"),
        ]),
        palabras: ["lista", "árbol", "fijo", "volado"], tambien: ["espacio muestral", "diagrama de árbol", "resultados", "combinaciones"])

    private static let multiplicar = Pagina(
        clase: "Cuenta sin hacer la lista",
        ejemplo: .init(titulo: "3 playeras y 2 pantalones", pasos: [
            .init("Cada playera va con los 2 pantalones.", "2 + 2 + 2 = 6"),
            .init("Sumar lo mismo es multiplicar.", "3 × 2 = 6"),
            .init("¿Y con 2 gorras? Se multiplica otra vez.", "6 × 2 = 12"),
        ]),
        porque: "Al sumar, 3 + 2 cuenta prendas sueltas. Tú buscas parejas, y cada playera entra en dos. Por eso se multiplican las opciones de uno por las del otro.",
        otro: .init(titulo: "Un candado de 2 ruedas", pasos: [
            .init("Cada rueda va del 0 al 9.", "10 opciones"),
            .init("Las de una por las de la otra.", "10 × 10 = 100"),
        ]),
        palabras: ["opciones", "multiplicar", "parejas"], tambien: ["combinaciones", "principio multiplicativo", "conteo", "formas", "claves"])

    private static let probar = Pagina(
        clase: "Pruébalo 50 veces",
        ejemplo: .init(titulo: "10 canicas: 5 rosas, 3 amarillas, 2 blancas", pasos: [
            .init("La mitad son rosas. En 50 sacadas esperas la mitad.", "50 ÷ 2 = 25"),
            .init("Amarillas: 3 de cada 10, y en 50 hay 5 grupos de 10.", "3 × 5 = 15"),
            .init("Blancas: 2 de cada 10.", "2 × 5 = 10"),
            .init("Revisa.", "25 + 15 + 10 = 50"),
        ]),
        porque: "Lo esperado dice por dónde va a andar, no qué va a salir exacto. Con pocas sacadas puede cambiar mucho; con muchas, se acerca cada vez más.",
        otro: .init(titulo: "¿Qué tan cerca quedó?", pasos: [
            .init("De 10 sacadas, 8 rosas.", "80 %"),
            .init("De 50, 27 rosas.", "27 × 2 = 54"),
            .init("De 1000, 503 rosas.", "503 ÷ 10 = 50.3"),
            .init("Cada vez más cerca del 50 %."),
        ]),
        palabras: ["esperado", "intentos", "azar"], tambien: ["probabilidad experimental", "frecuencial", "ley de los grandes números", "trucada"])
}
