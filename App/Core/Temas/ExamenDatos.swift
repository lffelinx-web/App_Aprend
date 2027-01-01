import Foundation

/// El examen de Datos y azar. Los datos van escritos en la pregunta; solo las gráficas llevan dibujo.
extension TemaDatos {
    var evaluacion: Evaluacion { Self.evaluacion }

    private static let evaluacion = Evaluacion(
        logro: "sabes leer datos, resumirlos y decir qué es más probable.",
        lugares: [
            .init(.resuelve, [media, mediaConCero, mediaPorTotal]),
            .init(.resuelve, [mediana, medianaPar, medianaConPunto]),
            .init(.resuelve, [moda, dosModas, rango, rangoBajoCero]),
            .init(.resuelve, [ropa, menus, volados, cifras]),
            .init(.usalo, [porcentaje, mejorParte, grados, gradosDeDiez]),
            .init(.usalo, [leerBarras, enganosa, paraComparar, paraPartes]),
            .init(.usalo, [sueldos, tallas, minutos, cambiaUno]),
            .init(.usalo, [dado, tombolas, esperadoDado, esperadoRifa]),
            .init(.ayuda, [yaTocaFalso, seguroFalso, imposibleCierto, posibleCierto]),
            .init(.ayuda, [sinOrdenar, olvidoElCero, sumoOpciones, exactoFalso, aguilasCierto, todaLaParte]),
        ],
        // Hacer tablas se usa en casi todas.
        sinPregunta: [0],
        // Cada lugar tiene una o dos ideas; en cada examen salen unas u otras.
        seTurnan: [1, 2, 3, 4, 5, 7, 8, 9, 12, 13, 14, 15])

    /// «3, 8 y 4»
    private static func lista(_ n: [Int]) -> String { n.dropLast().map(num).joined(separator: ", ") + " y " + num(n.last!) }

    /// Los números en desorden, con uno que no es la respuesta justo en medio.
    private static func revueltos(_ n: [Int], noEnMedio x: Int) -> [Int] {
        var r = n
        repeat { r.shuffle() } while r[r.count / 2] == x || r == n.sorted()
        return r
    }

    // MARK: Resuelve

    /// Datos distintos cuya media es entera y no está entre ellos.
    private static func conMedia(_ cuantos: Int, cero: Bool = false) -> (datos: [Int], suma: Int, media: Int) {
        while true {
            var d = Array((2...12).shuffled().prefix(cuantos))
            if cero { d[Int.random(in: 1..<cuantos)] = 0 }
            let s = d.reduce(0, +)
            if s.isMultiple(of: cuantos), !d.contains(s / cuantos) { return (d, s, s / cuantos) }
        }
    }

    private static func media() -> Planteo {
        let (d, s, m) = conMedia([3, 4].randomElement()!)
        return .escribe("media", "Estos son los datos: \(lista(d)).", "¿Cuál es la media?", Cuenta("Media:", m),
                        porque: "Suma todos: \(d.map(num).joined(separator: " + ")) = \(s). Son \(d.count) datos, así que \(s) ÷ \(d.count) = \(m).", clase: 6)
    }

    private static func mediaConCero() -> Planteo {
        let (d, s, m) = conMedia(4, cero: true)
        return .escribe("media con cero", "En 4 juegos, un equipo metió \(lista(d)) goles.", "¿Cuál es la media de goles por juego?", Cuenta("Media:", m),
                        porque: "Suma todos: \(d.map(num).joined(separator: " + ")) = \(s). El juego con 0 también cuenta: \(s) ÷ 4 = \(m).", clase: 6)
    }

    private static func mediaPorTotal() -> Planteo {
        let n = [5, 6, 8].randomElement()!, m = Int.random(in: 7...12)
        return .escribe("media por total", "Entre \(n) amigos juntaron \(n * m) latas.", "¿Cuál es la media por persona?", Cuenta("Media:", m),
                        porque: "Ya está sumado. Falta repartirlo parejo entre los \(n): \(n * m) ÷ \(n) = \(m).", clase: 6)
    }

    private static func mediana() -> Planteo {
        let o = Array((1...20).shuffled().prefix(5)).sorted(), d = revueltos(o, noEnMedio: o[2])
        return .escribe("mediana", "Estos son los datos: \(lista(d)).", "¿Cuál es la mediana?", Cuenta("Mediana:", o[2]),
                        porque: "Primero, en orden: \(lista(o)). El de en medio es el \(o[2]): dos antes y dos después.", clase: 7)
    }

    /// Cuatro datos en orden. Los de en medio suman un número par, o impar si va con punto.
    private static func cuatro(par: Bool) -> [Int] {
        while true {
            let o = Array((1...20).shuffled().prefix(4)).sorted()
            if (o[1] + o[2]).isMultiple(of: 2) == par, o.reduce(0, +) != 2 * (o[1] + o[2]) { return o }
        }
    }

    private static func medianaPar() -> Planteo {
        let o = cuatro(par: true), s = o[1] + o[2]
        return .escribe("mediana par", "Ya en orden, los datos son \(lista(o)).", "¿Cuál es la mediana?", Cuenta("Mediana:", s / 2),
                        porque: "En medio quedan dos: \(o[1]) y \(o[2]). Va justo entre ellos: \(o[1]) + \(o[2]) = \(s), y \(s) ÷ 2 = \(s / 2).", clase: 8)
    }

    private static func medianaConPunto() -> Planteo {
        let o = cuatro(par: false), s = o[1] + o[2], m = Double(s) / 2
        return .escribe("mediana con punto", "Ya en orden, los datos son \(lista(o)).", "¿Cuál es la mediana?", Cuenta("Mediana:", decimal: m),
                        porque: "En medio quedan dos: \(o[1]) y \(o[2]). Su mitad: \(o[1]) + \(o[2]) = \(s), y \(s) ÷ 2 = \(decimal(m)). Puede llevar punto.", clase: 8)
    }

    private static func moda() -> Planteo {
        // El dato que se repite 3 veces, otro que sale 2 y uno solo. Ninguno es 3 ni 2.
        let n = Array((4...15).shuffled().prefix(3)), d = [n[0], n[0], n[0], n[1], n[1], n[2]].shuffled()
        return .escribe("moda", "Estos son los datos: \(lista(d)).", "¿Cuál es la moda?", Cuenta("Moda:", n[0]),
                        porque: "El \(n[0]) sale 3 veces, más que ningún otro. La moda es el dato, \(n[0]), no cuántas veces salió.", clase: 5)
    }

    private static func dosModas() -> Planteo {
        let n = Array((2...15).shuffled().prefix(4)), (a, b) = (min(n[0], n[1]), max(n[0], n[1])), d = [a, a, b, b, n[2], n[3]].shuffled()
        return .elige("dos modas", "Estos son los datos: \(lista(d)).", "¿Cuál es la moda?", ["Hay dos: \(a) y \(b)", "Solo el \(b)", "No hay moda"],
                      porque: "El \(a) y el \(b) salen dos veces cada uno: hay empate, así que los dos son moda.", clase: 5)
    }

    private static func rango() -> Planteo {
        while true {
            let d = Array((3...30).shuffled().prefix(4)), a = d.max()!, b = d.min()!
            // El primero y el último no dan por casualidad el mismo resultado.
            guard abs(d[3] - d[0]) != a - b, a - b != a else { continue }
            return .escribe("rango", "Estos son los datos: \(lista(d)).", "¿Cuál es el rango?", Cuenta("Rango:", a - b),
                            porque: "El mayor es \(a) y el menor, \(b). El rango es la resta: \(a) − \(b) = \(a - b).", clase: 9)
        }
    }

    private static func rangoBajoCero() -> Planteo {
        let b = Int.random(in: 2...6), a = Int.random(in: 7...15)
        return .escribe("rango bajo cero", "En la sierra, la mínima fue de −\(b) °C y la máxima, de \(a) °C.", "¿Cuál es el rango?", Cuenta("Rango:", a + b, " °C"),
                        porque: "Del −\(b) al 0 hay \(b), y del 0 al \(a) hay \(a). Juntos: \(b) + \(a) = \(a + b).", clase: 9)
    }

    private static func ropa() -> Planteo {
        let a = Int.random(in: 4...8), b = Int.random(in: 3...5)
        return .escribe("ropa", "Tienes \(a) blusas y \(b) faldas.", "¿De cuántas formas te puedes vestir?", Cuenta("De", a * b, " formas"),
                        porque: "Cada blusa va con las \(b) faldas. Por eso se multiplica: \(a) × \(b) = \(a * b).", clase: 14)
    }

    private static func menus() -> Planteo {
        let a = Int.random(in: 3...4), b = Int.random(in: 2...5)
        return .escribe("menus", "Una fonda ofrece \(a) sopas, \(b) guisados y 2 postres. Escoges uno de cada uno.", "¿Cuántas comidas distintas hay?", Cuenta("Hay", a * b * 2),
                        porque: "Con cada cosa nueva se multiplica otra vez: \(a) × \(b) × 2 = \(a * b * 2).", clase: 14)
    }

    private static func volados() -> Planteo {
        .elige("volados", "Echas dos volados seguidos. A es águila y S es sol.", "¿Cuál es la lista completa?", ["AA, AS, SA, SS", "AA, AS, SS", "AA, SS"],
               porque: "Con A fija en el primero: AA y AS. Con S fija: SA y SS. AS y SA son distintos, porque cambia cuál cayó primero.", clase: 13)
    }

    private static func cifras() -> Planteo {
        let n = Array((1...9).shuffled().prefix(3)).sorted()
        func dos(_ i: Int) -> String { let o = n.filter { $0 != n[i] }; return "\(n[i])\(o[0]) y \(n[i])\(o[1])" }
        return .escribe("cifras", "Con \(lista(n)) formas números de dos cifras, sin repetir cifra.", "¿Cuántos números salen?", Cuenta("Salen", 6),
                        porque: "Deja fija la primera cifra: \(dos(0)); \(dos(1)); \(dos(2)). Son 6.", clase: 13)
    }

    // MARK: Úsalo

    private static func porcentaje() -> Planteo {
        let t = [20, 25, 50].randomElement()!, k = 100 / t, n = (3...(t / 2 - 1)).randomElement()!
        return .escribe("porcentaje", de: "escuela", "En un grupo de \(t) alumnos, \(n) llegan en bicicleta.", "¿Qué porcentaje llega en bicicleta?", Cuenta("El", n * k, " %"),
                        porque: "El \(t) cabe \(k) veces en 100. Lo mismo arriba: \(n) × \(k) = \(n * k). Son \(n * k) de cada 100.", clase: 1)
    }

    private static func mejorParte() -> Planteo {
        let (a, b, c) = [(8, 11, 14), (7, 12, 16), (9, 13, 20)].randomElement()!
        return .elige("mejor parte", de: "deporte", "Ana metió \(a) de 10 tiros; Beto, \(b) de 20, y Cai, \(c) de 25.", "¿A quién le fue mejor?", a * 10 > c * 4 ? ["A Ana", "A Beto", "A Cai"] : ["A Cai", "A Beto", "A Ana"],
                      porque: "Hay que ver qué parte es, no cuántos. Ana: \(a * 10) %. Beto: \(b * 5) %. Cai: \(c * 4) %.", clase: 1)
    }

    private static func grados() -> Planteo {
        let t = [40, 80, 120, 200].randomElement()!, mitad = Bool.random(), n = mitad ? t / 2 : t / 4
        return .escribe("grados", de: "comida", "De \(t) personas, \(n) prefieren mole. Vas a hacer una gráfica de pastel.", "¿Cuántos grados abre la rebanada de mole?", Cuenta("Abre", mitad ? 180 : 90, "°"),
                        porque: "\(n) de \(t) es la \(mitad ? "mitad" : "cuarta parte"). La vuelta completa mide 360°: 360 ÷ \(mitad ? 2 : 4) = \(mitad ? 180 : 90).", clase: 3)
    }

    private static func gradosDeDiez() -> Planteo {
        let n = [2, 3, 4, 6].randomElement()!
        return .escribe("grados de diez", de: "casa", "En una gráfica de pastel, la renta es el \(n * 10) % del gasto de una familia.", "¿Cuántos grados abre esa rebanada?", Cuenta("Abre", 36 * n, "°"),
                        porque: "El 10 % abre la décima parte: 360 ÷ 10 = 36. El \(n * 10) % son \(n) de esas: \(n) × 36 = \(36 * n).", clase: 3)
    }

    private static func leerBarras() -> Planteo {
        let v = Array([20, 30, 35, 45, 15, 25].shuffled().prefix(3)), i = Int.random(in: 0..<3), dias = ["lunes", "martes", "jueves"]
        return Planteo(tipo: "leer barras", contexto: "dinero", situacion: "La gráfica dice cuántos jugos vendió un puesto cada día.",
                       ejercicio: Planteo.ejercicio("¿Cuántos vendió el \(dias[i])?", .mira(Lamina(Trazo.grafica(zip(dias, v).map { ($0, Double($1), .amarillo) }, x: 56, y: 120, ancho: 256, alto: 100, tope: 50, cada: 10, tam: 17),
                                                                                                  ve: "Una gráfica de 0 a 50, de 10 en 10. " + zip(dias, v).map { "\($0) llega a \($1)" }.joined(separator: "; ") + "."), .escribir([Cuenta("Vendió", v[i], " jugos")]))),
                       porque: "Ve de la punta de la barra al número. La del \(dias[i]) llega a \(v[i])\(v[i].isMultiple(of: 10) ? "" : ": a la mitad entre \(v[i] - 5) y \(v[i] + 5)").", clase: 2)
    }

    private static func enganosa() -> Planteo {
        .elige("enganosa", de: "tele", "En un anuncio, la barra de su jabón se ve el triple de alta: 95 contra 85. Los números empiezan en 80.", "¿Por qué engaña la gráfica?", ["No empieza en 0", "Las barras son anchas", "Solo compara dos"],
               porque: "Si empieza en 80, solo se ven 15 y 5 de alto. Desde el 0, 95 y 85 se ven casi iguales.", clase: 2)
    }

    private static func paraComparar() -> Planteo {
        .elige("para comparar", de: "clima", "Anotaste la temperatura de cada día de la semana y quieres ver qué día hizo más calor.", "¿Qué gráfica conviene?", ["Barras", "Pastel", "No se puede graficar"],
               porque: "Quieres comparar días. Las temperaturas no son partes de un todo, así que en un pastel no quedan.", clase: 4)
    }

    private static func paraPartes() -> Planteo {
        .elige("para partes", de: "dinero", "Quieres mostrar qué parte de tu domingo gastas y qué parte ahorras.", "¿Qué gráfica lo deja ver de un vistazo?", ["Pastel", "Una tabla vacía", "Dos pasteles"],
               porque: "Tu domingo es un todo, y cada uso es una parte. En un pastel, cada rebanada muestra esa parte.", clase: 4)
    }

    private static func sueldos() -> Planteo {
        let d = [[4, 5, 6, 7, 78], [5, 6, 7, 9, 73], [6, 7, 8, 9, 70]].randomElement()!
        return .elige("sueldos", de: "trabajo", "En una oficina ganan \(lista(d)) mil pesos.", "¿Qué describe mejor lo que ganan casi todos?", ["La mediana: \(d[2]) mil", "La media: 20 mil", "El mayor: \(d[4]) mil"],
                      porque: "El \(d[4]) está muy lejos y jala la media hasta 20. La mediana, \(d[2]), se parece más a lo que gana la mayoría.", clase: 10)
    }

    private static func tallas() -> Planteo {
        .elige("tallas", de: "ropa", "Una tienda va a pedir más uniformes y quiere tener muchos de la talla que más se vende.", "¿Qué le sirve?", ["La moda", "La media", "El rango"],
               porque: "La moda es el dato que más se repite: la talla que más se vende.", clase: 10)
    }

    private static func minutos() -> Planteo {
        let n = Int.random(in: 10...20)
        return .elige("minutos", de: "calle", "Cada mañana haces \(n), \(n + 1), \(n + 1) o \(n + 2) minutos a la escuela. No hay días raros.", "¿Qué sirve para decir cuánto tardas?", ["La media", "El rango", "El total"],
                      porque: "No hay ningún dato lejano que jale la media, y ella los usa todos. El rango solo dice qué tan separados están.", clase: 10)
    }

    private static func cambiaUno() -> Planteo {
        let a = Int.random(in: 3...6)
        return .elige("cambia uno", de: "juego", "Hiciste \(a), \(a + 2) y \(a + 4) puntos. Luego viste que el \(a + 4) era en realidad \(a + 94).", "¿Qué pasa con la media y la mediana?", ["Solo crece la media", "Solo crece la mediana", "Crecen las dos"],
                      porque: "El total crece mucho, así que la media sube. Pero en medio sigue el \(a + 2): la mediana no cambia.", clase: 10)
    }

    private static func dado() -> Planteo {
        .elige("dado", de: "juego", "En un juego de tablero tiras un dado de 6 caras.", "¿Qué es más probable que salga?", ["Un número menor que 5", "Un número par", "Un 6"],
               porque: "Menor que 5: sirven 1, 2, 3 y 4, que son 4 de 6. Par: 3 de 6. Un 6: solo 1 de 6.", clase: 12)
    }

    private static func tombolas() -> Planteo {
        let (a, b) = [(3, 4), (4, 6), (4, 7)].randomElement()!
        return .elige("tombolas", de: "feria", "En la tómbola A ganan \(a) de 5 boletos. En la B ganan \(b) de 10.", "¿En cuál es más probable ganar?", ["En la A", "En la B", "Es igual"],
                      porque: "Mira qué parte gana. A: \(a) de 5 es \(a * 20) %. B: \(b) de 10 es \(b * 10) %. B tiene más premios, pero también más boletos.", clase: 12)
    }

    private static func esperadoDado() -> Planteo {
        let n = [5, 8, 15, 20].randomElement()!
        return .escribe("esperado dado", de: "juego", "Vas a tirar \(6 * n) veces un dado de 6 caras.", "¿Más o menos cuántas veces esperas un 2?", Cuenta("Unas", n, " veces"),
                        porque: "El 2 es una de 6 caras. Se reparten los tiros: \(6 * n) ÷ 6 = \(n). Casi nunca sale exacto, pero anda cerca.", clase: 15)
    }

    private static func esperadoRifa() -> Planteo {
        let g = Int.random(in: 2...4), k = [5, 6, 8].randomElement()!
        return .escribe("esperado rifa", de: "feria", "En un juego de la feria ganan \(g) de cada 10. Hoy van a jugar \(10 * k) personas.", "¿Más o menos cuántas esperas que ganen?", Cuenta("Unas", g * k, " personas"),
                        porque: "En \(10 * k) hay \(k) grupos de 10. De cada uno ganan \(g): \(g) × \(k) = \(g * k), más o menos.", clase: 15)
    }

    // MARK: Ayuda a Estela

    private static func yaTocaFalso() -> Planteo {
        .razon("ya toca", "Salieron 4 soles seguidos. El próximo volado será águila.", cierto: false, motivo: "La moneda no se acuerda.", otros: ["Después de sol, siempre sale sol.", "Ya no puede salir águila."],
               porque: "Cada volado empieza de nuevo. Águila es posible, pero no segura: sigue siendo 1 de 2.", clase: 11)
    }

    private static func seguroFalso() -> Planteo {
        .razon("seguro", "En una rifa de 100 boletos compré 90. Es seguro que gano.", cierto: false, motivo: "Puede salir uno de los otros 10.", otros: ["Con 90 boletos es imposible.", "En las rifas no hay azar."],
               porque: "Es muy probable, pero no seguro. Seguro quiere decir que no puede pasar otra cosa, y faltan 10 boletos.", clase: 11)
    }

    private static func imposibleCierto() -> Planteo {
        let n = [7, 8, 9].randomElement()!
        return .razon("imposible", "Con un dado normal es imposible que salga un \(n).", cierto: true, motivo: "Ninguna cara tiene ese número.", otros: ["Es un número impar o par.", "Los números grandes salen poco."],
                      porque: "Un dado normal solo tiene del 1 al 6. Si no hay una cara con \(n), no puede salir: es imposible.", clase: 11)
    }

    private static func posibleCierto() -> Planteo {
        .razon("posible", "Compré 1 boleto de 500. Es posible que yo gane la rifa.", cierto: true, motivo: "Su boleto también participa.", otros: ["Con 1 boleto es seguro.", "Siempre gana quien compra uno."],
               porque: "Es poco probable, 1 de 500, pero no imposible: puede salir el suyo.", clase: 11)
    }

    private static func sinOrdenar() -> Planteo {
        let o = Array((1...15).shuffled().prefix(5)).sorted()
        var d = o
        // En medio quedó la punta más chica o la más grande.
        repeat { d.shuffle() } while d[2] != o[0]
        return .corrige("sin ordenar", "En \(lista(d)) la mediana es \(d[2]).", error: "No los ordenó primero", otras: ["Debía decir el más grande", "Debía sumar los cinco"],
                        arregla: "¿cuál es?", Cuenta("Mediana:", o[2]), porque: "Tomó el de en medio sin ordenar. En orden: \(lista(o)). La mediana es \(o[2]).", clase: 7)
    }

    private static func olvidoElCero() -> Planteo {
        let m = [4, 6, 8].randomElement()!, a = m - 1, b = 2 * m + 1
        return .corrige("olvido el cero", "La media de \(a), 0 y \(b) es \(3 * m) ÷ 2 = \(3 * m / 2).", error: "No contó el 0: son 3 datos", otras: ["Sumó mal los datos", "Debía multiplicar por 2"],
                        arregla: "¿cuál es la media?", Cuenta("Media:", m), porque: "Suman \(3 * m), pero son tres datos: el 0 también cuenta. \(3 * m) ÷ 3 = \(m).", clase: 6)
    }

    private static func sumoOpciones() -> Planteo {
        let a = Int.random(in: 4...7), b = Int.random(in: 3...6)
        return .corrige("sumo opciones", "Con \(a) panes y \(b) rellenos hay \(a + b) tortas distintas.", error: "Sumó en vez de multiplicar", otras: ["Le faltó un pan", "Debía restar los rellenos"],
                        arregla: "¿cuántas son?", Cuenta("Son", a * b), porque: "Cada pan va con los \(b) rellenos: \(a) × \(b) = \(a * b). Sumar solo cuenta ingredientes sueltos.", clase: 14)
    }

    private static func exactoFalso() -> Planteo {
        let n = [20, 40, 60, 80].randomElement()!
        return .razon("exacto", "En \(n) volados van a caer exactamente \(n / 2) águilas.", cierto: false, motivo: "Serán cerca de \(n / 2), no exacto.", otros: ["Deben caer \(n) águilas.", "En un volado no hay azar."],
                      porque: "Lo esperado es la mitad: \(n) ÷ 2 = \(n / 2). Pero hay azar, y casi nunca sale justo.", clase: 15)
    }

    private static func aguilasCierto() -> Planteo {
        .razon("aguilas", "Con 1000 volados me acerco más al 50 % que con 10.", cierto: true, motivo: "Con más intentos te acercas más.", otros: ["Con 1000 sale exacto 50 %.", "Con 10 no salen águilas."],
               porque: "En 10, que caigan 7 es normal: 70 %. En 1000 casi siempre queda muy cerca del 50 %.", clase: 15)
    }

    private static func todaLaParte() -> Planteo {
        .razon("toda la parte", "6 de 10 es mejor marca que 9 de 20, aunque 9 sea más.", cierto: true, motivo: "60 % es más que 45 %.", otros: ["6 es más que 9.", "10 es la mitad de 20."],
               porque: "Hay que ver qué parte es. 6 de 10 son 60 de cada 100. 9 de 20 son 45 de cada 100.", clase: 1)
    }
}
