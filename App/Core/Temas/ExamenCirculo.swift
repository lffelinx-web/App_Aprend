import Foundation

/// El examen de Círculo, perímetro y área. Los datos van siempre en la pregunta; solo las figuras en L llevan dibujo.
extension TemaCirculo {
    var evaluacion: Evaluacion { Self.evaluacion }

    private static let evaluacion = Evaluacion(
        logro: "sabes cuándo rodear y cuándo cubrir, y cuánto mide cada cosa.",
        lugares: [
            .init(.resuelve, [orillaPorDiametro, orillaPorRadio, diametroPorOrilla]),
            .init(.resuelve, [areaPorRadio, areaPorDiametro, cuentaDelArea]),
            .init(.resuelve, [romboide, triangulo, trianguloRectangulo, medioRomboide]),
            .init(.resuelve, [trapecio, cuentaDelTrapecio, rombo, papalote]),
            .init(.usalo, [corral, espejo, jardinCuadrado, caminata]),
            .init(.usalo, [fachada, salon, kiosco]),
            .init(.usalo, [pasto, cerca, pared, barandal]),
            .init(.usalo, [llanta, glorieta, tambor, tapa, plato]),
            .init(.ayuda, [piCreceFalso, tresYPicoCierto, dividirCierto, piExactoFalso]),
            .init(.ayuda, [usoElRadio, radioPorDos, dobleCierto, acostadoFalso, mismaOrillaFalso, sinLaMitad]),
        ],
        // El radio y el área del rectángulo se usan en casi todas.
        sinPregunta: [0, 6],
        // Las rectas o trazar; romboide o triángulo; trapecio o rombo.
        seTurnan: [1, 2, 7, 8, 9, 10])

    /// n veces π, sin que se cuelen decimales de más.
    private static func pi(_ n: Int) -> Double { Double(314 * n) / 100 }

    // MARK: Resuelve

    private static func orillaPorDiametro() -> Planteo {
        let d = [4, 6, 7, 8, 9, 20, 30, 40].randomElement()!
        return .escribe("orilla", "Un círculo mide \(d) cm de diámetro.", "¿Cuánto mide su orilla? Usa π = 3.14", Cuenta("Mide", decimal: pi(d), " cm"),
                        porque: "La orilla es π × diámetro: 3.14 × \(d) = \(decimal(pi(d))).", clase: 5)
    }

    private static func orillaPorRadio() -> Planteo {
        let r = [3, 4, 5, 6, 10, 15, 20].randomElement()!
        return .escribe("orilla radio", "Un círculo tiene radio de \(r) cm.", "¿Cuánto mide su orilla? Usa π = 3.14", Cuenta("Mide", decimal: pi(2 * r), " cm"),
                        porque: "Primero el diámetro: 2 × \(r) = \(2 * r). La orilla es π × diámetro: 3.14 × \(2 * r) = \(decimal(pi(2 * r))).", clase: 5)
    }

    private static func diametroPorOrilla() -> Planteo {
        let d = [10, 20, 30, 50, 100, 200].randomElement()!
        return .escribe("diametro", "La orilla de un círculo mide \(decimal(pi(d))) cm.", "¿Cuánto mide su diámetro? Usa π = 3.14", Cuenta("Mide", d, " cm"),
                        porque: "El diámetro cabe π veces en la orilla. Por eso se divide: \(decimal(pi(d))) ÷ 3.14 = \(d).", clase: 5)
    }

    private static func areaPorRadio() -> Planteo {
        let r = [3, 4, 5, 10, 20].randomElement()!
        return .escribe("area", "Un círculo tiene radio de \(r) cm.", "¿Cuál es su área? Usa π = 3.14", Cuenta("Mide", decimal: pi(r * r), " cm²"),
                        porque: "Primero radio por radio: \(r) × \(r) = \(r * r). Después, por π: 3.14 × \(r * r) = \(decimal(pi(r * r))).", clase: 12)
    }

    private static func areaPorDiametro() -> Planteo {
        let r = [3, 4, 5, 10, 20].randomElement()!
        return .escribe("area diametro", "Un círculo mide \(2 * r) cm de diámetro.", "¿Cuál es su área? Usa π = 3.14", Cuenta("Mide", decimal: pi(r * r), " cm²"),
                        porque: "El radio es la mitad: \(2 * r) ÷ 2 = \(r). Radio por radio: \(r) × \(r) = \(r * r). Y por π: 3.14 × \(r * r) = \(decimal(pi(r * r))).", clase: 12)
    }

    private static func cuentaDelArea() -> Planteo {
        let r = Int.random(in: 3...9)
        return .elige("cuenta area", "Un círculo tiene radio de \(r) cm.", "¿Qué cuenta da su área?", ["3.14 × \(r * r)", "3.14 × \(2 * r)", "3.14 × \(r)"],
                      porque: "El área es π × radio × radio, y \(r) × \(r) = \(r * r). Con \(2 * r), que es el diámetro, saldría la orilla.", clase: 12)
    }

    private static func romboide() -> Planteo {
        let h = Int.random(in: 4...8), lado = h + Int.random(in: 1...3)
        // Si la base midiera lo mismo que el lado inclinado, confundirlos daría el resultado correcto.
        let b = (6...12).filter { $0 != lado }.randomElement()!
        return .escribe("romboide", "Un romboide tiene base de \(b) cm, altura de \(h) cm y lado inclinado de \(lado) cm.", "¿Cuál es su área?", Cuenta("Mide", b * h, " cm²"),
                        porque: "Con un corte se vuelve rectángulo: base × altura, \(b) × \(h) = \(b * h). El lado inclinado no se usa.", clase: 7).con(.corte)
    }

    /// Base y altura que dan un área entera.
    private static func medidas() -> (b: Int, h: Int) {
        let h = Int.random(in: 3...9), b = Int.random(in: 6...14)
        return (b, (b * h).isMultiple(of: 2) ? h : h + 1)
    }

    private static func triangulo() -> Planteo {
        let (b, h) = medidas()
        return .escribe("triangulo", "Un triángulo tiene base de \(b) cm y altura de \(h) cm.", "¿Cuál es su área?", Cuenta("Mide", b * h / 2, " cm²"),
                        porque: "Dos iguales hacen un romboide de \(b) × \(h) = \(b * h). Uno solo es la mitad: \(b * h) ÷ 2 = \(b * h / 2).", clase: 8).con(.doble)
    }

    private static func trianguloRectangulo() -> Planteo {
        let (a, b, c) = [(6, 8, 10), (9, 12, 15), (5, 12, 13), (8, 15, 17), (12, 16, 20)].randomElement()!
        return .escribe("rectangulo", "En un triángulo, los lados que hacen el ángulo recto miden \(a) y \(b) cm. El otro mide \(c) cm.", "¿Cuál es su área?", Cuenta("Mide", a * b / 2, " cm²"),
                        porque: "Los lados del ángulo recto son base y altura: \(a) × \(b) = \(a * b). La mitad: \(a * b) ÷ 2 = \(a * b / 2). El \(c) no se usa.", clase: 8)
    }

    private static func medioRomboide() -> Planteo {
        let n = Int.random(in: 13...38)
        return .escribe("medio romboide", "Un romboide cubre \(2 * n) cm². Lo cortas en dos triángulos, de esquina a esquina.", "¿Cuánto cubre cada triángulo?", Cuenta("Cubre", n, " cm²"),
                        porque: "Los dos triángulos son iguales: a cada uno le toca la mitad, \(2 * n) ÷ 2 = \(n).", clase: 8).con(.doble)
    }

    /// Bases y altura que dan un área entera.
    private static func bases() -> (mayor: Int, menor: Int, h: Int) {
        let menor = Int.random(in: 3...7), mayor = menor + Int.random(in: 2...6), h = Int.random(in: 3...8)
        return (mayor, menor, ((mayor + menor) * h).isMultiple(of: 2) ? h : h + 1)
    }

    private static func trapecio() -> Planteo {
        let (b, c, h) = bases(), s = b + c
        return .escribe("trapecio", "Un trapecio tiene bases de \(b) y \(c) cm, y altura de \(h) cm.", "¿Cuál es su área?", Cuenta("Mide", s * h / 2, " cm²"),
                        porque: "Junta las bases: \(b) + \(c) = \(s). Por la altura: \(s) × \(h) = \(s * h). Eso cubren dos; uno, la mitad: \(s * h) ÷ 2 = \(s * h / 2).", clase: 9).con(.dosTrapecios)
    }

    private static func cuentaDelTrapecio() -> Planteo {
        let (b, c, h) = bases()
        return .elige("cuenta trapecio", "Un trapecio tiene bases de \(b) y \(c) cm, y altura de \(h) cm.", "¿Qué cuenta da su área?", ["(\(b) + \(c)) × \(h) ÷ 2", "\(b) + \(c) × \(h) ÷ 2", "\(b) × \(c) × \(h)"],
                      porque: "Primero se juntan las bases; por eso van entre paréntesis. Luego se multiplica por la altura y se saca la mitad.", clase: 9).con(.dosTrapecios)
    }

    private static func rombo() -> Planteo {
        let (p, q) = medidas()
        return .escribe("rombo", "Las diagonales de un rombo miden \(p) y \(q) cm.", "¿Cuál es su área?", Cuenta("Mide", p * q / 2, " cm²"),
                        porque: "El rectángulo que lo encierra cubre \(p) × \(q) = \(p * q). El rombo es la mitad: \(p * q) ÷ 2 = \(p * q / 2).", clase: 10).con(.encerrado)
    }

    private static func papalote() -> Planteo {
        let (p, q) = medidas()
        return .escribe("papalote", "Un papalote lleva dos palitos que se cruzan a 90°. Miden \(p) y \(q) decímetros.", "¿Cuánto papel lleva?", Cuenta("Lleva", p * q / 2, " dm²"),
                        porque: "Es la mitad del rectángulo que lo encierra: \(p) × \(q) = \(p * q), y \(p * q) ÷ 2 = \(p * q / 2).", clase: 10).con(.encerrado)
    }

    // MARK: Úsalo

    private static func corral() -> Planteo {
        let a = Int.random(in: 12...24), b = Int.random(in: 5...11)
        return .escribe("corral", de: "campo", "Don Beto va a cercar un corral rectangular de \(a) metros por \(b).", "¿Cuántos metros de cerca necesita?", Cuenta("", 2 * (a + b), " metros"),
                        porque: "La cerca rodea los cuatro lados: \(a) + \(b) + \(a) + \(b) = \(2 * (a + b)).", clase: 3)
    }

    private static func espejo() -> Planteo {
        let k = [5, 6, 8].randomElement()!, n = Int.random(in: 12...24)
        return .escribe("espejo", de: "arte", "Un espejo tiene \(k) lados iguales, de \(n) cm cada uno. Vas a pegarle listón en toda la orilla.", "¿Cuánto listón lleva?", Cuenta("", k * n, " cm"),
                        porque: "Todos los lados miden igual, así que basta multiplicar: \(k) × \(n) = \(k * n).", clase: 3)
    }

    private static func jardinCuadrado() -> Planteo {
        let n = Int.random(in: 7...19)
        return .escribe("jardin", de: "casa", "Rodeaste un jardín cuadrado con \(4 * n) metros de cerca. No sobró ni faltó.", "¿Cuánto mide cada lado?", Cuenta("", n, " metros"),
                        porque: "Un cuadrado tiene 4 lados iguales. Repartes la orilla entre los 4: \(4 * n) ÷ 4 = \(n).", clase: 3)
    }

    /// Una figura en L: el largo y el alto completos, y lo que miden sus dos puntas.
    private static func ele() -> (largo: Int, alto: Int, arriba: Int, derecha: Int) {
        let arriba = Int.random(in: 3...5), derecha = Int.random(in: 2...4)
        return (arriba + Int.random(in: 4...6), derecha + Int.random(in: 3...4), arriba, derecha)
    }

    private static func caminata() -> Planteo {
        let (w, h, a, d) = ele(), x = w - a, y = h - d
        return Planteo(tipo: "caminata", contexto: "calle", situacion: "Le das una vuelta completa a este terreno. Las medidas están en metros.",
                       ejercicio: Planteo.ejercicio("¿Cuántos metros caminas?", .mira(.ele(w, h, a, d), .escribir([Cuenta("", 2 * (w + h), " metros")]))),
                       porque: "Faltan dos lados: \(w) − \(a) = \(x) y \(h) − \(d) = \(y). Suma los seis: \(w) + \(d) + \(x) + \(y) + \(a) + \(h) = \(2 * (w + h)).", clase: 3)
    }

    private static func fachada() -> Planteo {
        let b = [6, 8, 10].randomElement()!, h = Int.random(in: 3...5), t = Int.random(in: 2...3)
        return .escribe("fachada", de: "casa", "Una fachada es un rectángulo de \(b) por \(h) metros. Arriba lleva un triángulo de base \(b) y altura \(t).", "¿Cuántos metros cuadrados cubre?", Cuenta("", b * h + b * t / 2, " m²"),
                        porque: "Rectángulo: \(b) × \(h) = \(b * h). Triángulo: \(b) × \(t) ÷ 2 = \(b * t / 2). Juntos: \(b * h) + \(b * t / 2) = \(b * h + b * t / 2).", clase: 11)
    }

    private static func salon() -> Planteo {
        let (w, h, a, d) = ele(), y = h - d, uno = w * d, dos = a * y
        return Planteo(tipo: "salon", contexto: "escuela", situacion: "Van a poner alfombra en todo este salón. Las medidas están en metros.",
                       ejercicio: Planteo.ejercicio("¿Cuántos metros cuadrados lleva?", .mira(.ele(w, h, a, d), .escribir([Cuenta("", uno + dos, " m²")]))),
                       porque: "Pártelo en dos. Abajo: \(w) × \(d) = \(uno). Arriba queda \(h) − \(d) = \(y) de alto: \(a) × \(y) = \(dos). Juntos: \(uno) + \(dos) = \(uno + dos).", clase: 11)
    }

    private static func kiosco() -> Planteo {
        let (n, diez) = [(2, 17), (4, 35), (10, 87)].randomElement()!, p = 6 * n, ap = decimal(Double(diez) / 10), area = Double(p * diez) / 20
        return .escribe("kiosco", de: "calle", "El suelo de un kiosco es un hexágono regular. Cada lado mide \(n) metros, y su apotema, \(ap).", "¿Cuál es su área?", Cuenta("", decimal: area, " m²"),
                        porque: "Son 6 lados: 6 × \(n) = \(p) de perímetro. Perímetro × apotema ÷ 2: \(p) × \(ap) ÷ 2 = \(decimal(area)).", clase: 11)
    }

    private static func pasto() -> Planteo {
        let a = Int.random(in: 4...9) * 5, b = Int.random(in: 2...3) * 5
        return .elige("pasto", de: "deporte", "Van a cambiar todo el pasto de una cancha de \(a) metros por \(b).", "¿Cuánto pasto necesitan?", ["\(a * b) metros cuadrados", "\(2 * (a + b)) metros", "\(a + b) metros"],
                      porque: "El pasto cubre, así que va el área: \(a) × \(b) = \(a * b), en metros cuadrados. La orilla sería para una cerca.", clase: 13)
    }

    private static func cerca() -> Planteo {
        let a = Int.random(in: 4...9) * 5, b = Int.random(in: 2...3) * 5
        return .elige("cerca", de: "campo", "Le van a poner cerca a un terreno de \(a) metros por \(b).", "¿Cuánta cerca necesitan?", ["\(2 * (a + b)) metros", "\(a * b) metros cuadrados", "\(a + b) metros"],
                      porque: "La cerca rodea, así que va la orilla completa: \(a) + \(b) + \(a) + \(b) = \(2 * (a + b)) metros.", clase: 13)
    }

    private static func pared() -> Planteo {
        let a = Int.random(in: 5...9), b = Int.random(in: 3...4), v = Int.random(in: 1...2)
        return .escribe("pared", de: "casa", "Vas a pintar una pared de \(a) metros por \(b). Tiene una ventana de 2 metros por \(v), y esa no se pinta.", "¿Cuántos metros cuadrados pintas?", Cuenta("", a * b - 2 * v, " m²"),
                        porque: "Pintar es cubrir. Pared: \(a) × \(b) = \(a * b). Ventana: 2 × \(v) = \(2 * v). Pintas \(a * b) − \(2 * v) = \(a * b - 2 * v).", clase: 13)
    }

    private static func barandal() -> Planteo {
        let r = Int.random(in: 3...9)
        return .elige("barandal", de: "calle", "Una fuente redonda tiene \(r) metros de radio. Le van a poner un barandal en la orilla.", "¿Qué cuenta da su largo, en metros?", ["3.14 × \(2 * r)", "3.14 × \(r * r)", "3.14 × \(r)"],
                      porque: "El barandal rodea: va la orilla, π × diámetro. Y el diámetro es 2 × \(r) = \(2 * r). Con \(r * r) sale el área.", clase: 13)
    }

    private static func llanta() -> Planteo {
        .elige("llanta", de: "viaje", "Una llanta está parada en la calle. Trazas una raya de su centro al punto donde toca la calle.", "¿Qué ángulo hacen la raya y la calle?", ["90°", "45°", "180°"],
               porque: "La calle es tangente: toca la llanta en un solo punto. Ahí, el radio y la tangente siempre hacen 90°.", clase: 1)
    }

    private static func glorieta() -> Planteo {
        let corta = Bool.random()
        return .elige("glorieta", de: "calle", corta ? "En un mapa, una avenida recta corta la orilla de una glorieta en 2 puntos." : "En un mapa, una avenida recta toca la orilla de una glorieta en 1 solo punto.", "¿Qué es la avenida para la glorieta?",
                      corta ? ["Una secante", "Una tangente", "Una exterior"] : ["Una tangente", "Una secante", "Una exterior"],
                      porque: "Cuenta los puntos que toca: con 1 es tangente, con 2 es secante y con 0 es exterior. Aquí \(corta ? "son 2" : "es 1").", clase: 1)
    }

    private static func tambor() -> Planteo {
        let d = Int.random(in: 24...48)
        return .escribe("tambor", de: "arte", "Un tambor mide \(d) cm de diámetro. Estiras un hilo derecho sobre él, de orilla a orilla.", "¿Cuánto mide el hilo más largo que cabe?", Cuenta("", d, " cm"),
                        porque: "El hilo es una cuerda. La más larga pasa por el centro, y esa es el diámetro: \(d) cm.", clase: 1)
    }

    private static func tapa() -> Planteo {
        let r = Int.random(in: 6...14)
        return .escribe("tapa", de: "escuela", "Con el compás vas a trazar una tapa redonda de \(2 * r) cm de diámetro.", "¿Cuánto abres el compás?", Cuenta("", r, " cm"),
                        porque: "El compás va del centro a la orilla: se abre lo que mide el radio. Es la mitad del diámetro: \(2 * r) ÷ 2 = \(r).", clase: 2)
    }

    private static func plato() -> Planteo {
        .elige("plato", de: "arte", "Tienes un plato redondo de madera y quieres marcar justo su centro.", "¿Qué trazas para hallarlo?", ["Las mediatrices de 2 cuerdas", "Una tangente", "La cuerda más corta"],
               porque: "La mediatriz de cualquier cuerda pasa por el centro. Con dos, el centro queda justo donde se cruzan.", clase: 2)
    }

    // MARK: Ayuda a Estela

    private static func piCreceFalso() -> Planteo {
        .razon("pi crece", "Una rueda de la fortuna tiene un π más grande que una moneda.", cierto: false, motivo: "π vale lo mismo en todos.", otros: ["Las monedas no tienen π.", "π es lo que mide el radio."],
               porque: "Si el círculo crece, crecen su orilla y su diámetro. Al dividirlos sale lo mismo: 3.14.", clase: 4)
    }

    private static func tresYPicoCierto() -> Planteo {
        .razon("tres y pico", "La orilla de cualquier círculo mide poco más de 3 diámetros.", cierto: true, motivo: "Eso es lo que dice π.", otros: ["Toda orilla mide 3 cm.", "Solo pasa en los grandes."],
               porque: "π vale 3.14: el diámetro cabe 3 veces en la orilla y sobra un pedacito, en cualquier círculo.", clase: 4)
    }

    private static func dividirCierto() -> Planteo {
        let d = [10, 20, 100].randomElement()!
        return .razon("dividir", "Un aro tiene \(d) de diámetro y \(decimal(pi(d))) de orilla. Si divido, sale π.", cierto: true, motivo: "π es orilla entre diámetro.", otros: ["Dividir siempre da 3.14.", "Es porque el aro es chico."],
                      porque: "\(decimal(pi(d))) ÷ \(d) = 3.14. Eso es π: cuántas veces cabe el diámetro en la orilla.", clase: 4)
    }

    private static func piExactoFalso() -> Planteo {
        .razon("pi exacto", "π es 3.14 exacto: ahí se acaban sus decimales.", cierto: false, motivo: "Sus decimales nunca terminan.", otros: ["π vale 3 exacto.", "Depende del círculo."],
               porque: "π sigue: 3.14159265… sin terminar. Usamos 3.14 porque con dos decimales alcanza para medir bien.", clase: 4)
    }

    private static func usoElRadio() -> Planteo {
        let r = [5, 10, 20, 50].randomElement()!
        return .corrige("uso el radio", "Radio de \(r) m: la orilla mide 3.14 × \(r) = \(decimal(pi(r))) m.", error: "Usó el radio, no el diámetro", otras: ["Debía dividir entre 3.14", "Debía sumar el radio"],
                        arregla: "¿cuánto mide?", Cuenta("Mide", decimal: pi(2 * r), " m"), porque: "La orilla es π × diámetro. El diámetro mide 2 × \(r) = \(2 * r), y 3.14 × \(2 * r) = \(decimal(pi(2 * r))).", clase: 5)
    }

    private static func radioPorDos() -> Planteo {
        let r = [3, 4, 5, 6, 10].randomElement()!
        return .corrige("radio por dos", "Radio \(r): hice \(r) × 2 = \(2 * r). El área es 3.14 × \(2 * r) = \(decimal(pi(2 * r))).", error: "Era \(r) × \(r), no \(r) × 2", otras: ["Le faltó dividir entre 2", "Debía sumar 3.14"],
                        arregla: "¿cuánto es el área?", Cuenta("Mide", decimal: pi(r * r)), porque: "El área es π × radio × radio: \(r) × \(r) = \(r * r), y 3.14 × \(r * r) = \(decimal(pi(r * r))). Lo suyo es la orilla.", clase: 12)
    }

    private static func dobleCierto() -> Planteo {
        .razon("doble", "Una pizza con el doble de radio trae 4 veces más pizza.", cierto: true, motivo: "Crece a lo ancho y a lo alto.", otros: ["El doble siempre es 4 veces.", "Las grandes son más gruesas."],
               porque: "Con radio 10, 10 × 10 = 100. Con radio 20, 20 × 20 = 400: cuatro veces más.", clase: 12)
    }

    private static func acostadoFalso() -> Planteo {
        .razon("acostado", "Si acuesto más un romboide, sin cambiar sus lados, cubre lo mismo.", cierto: false, motivo: "Al acostarlo baja su altura.", otros: ["Sus lados se hacen más cortos.", "Ya no es un romboide."],
               porque: "El área es base × altura. La base no cambia, pero la altura se hace menor: cubre menos.", clase: 7)
    }

    private static func mismaOrillaFalso() -> Planteo {
        .razon("misma orilla", "Dos patios con la misma orilla cubren lo mismo.", cierto: false, motivo: "La orilla no dice cuánto cubre.", otros: ["Dos patios nunca miden igual.", "La orilla va en metros cuadrados."],
               porque: "Uno de 5 por 3 y otro de 7 por 1 tienen 16 metros de orilla. Pero 5 × 3 = 15 y 7 × 1 = 7.", clase: 6)
    }

    private static func sinLaMitad() -> Planteo {
        let (b, h) = medidas()
        return .corrige("sin la mitad", "Un triángulo de base \(b) y altura \(h): su área es \(b * h).", error: "Le faltó dividir entre 2", otras: ["Debía sumar \(b) + \(h)", "Le faltó un lado"],
                        arregla: "¿cuánto es el área?", Cuenta("Mide", b * h / 2), porque: "\(b) × \(h) = \(b * h) es lo que cubren dos triángulos iguales. Uno cubre la mitad: \(b * h) ÷ 2 = \(b * h / 2).", clase: 8)
    }
}

// MARK: Dibujos del examen

private extension Lamina {
    /// Una L con cuatro medidas a la vista. Faltan dos, que se sacan restando.
    static func ele(_ largo: Int, _ alto: Int, _ arriba: Int, _ derecha: Int) -> Lamina {
        let u = min(170 / Double(largo), 94 / Double(alto)), x = 167 - Double(largo) * u / 2, y = 24.0
        let (w, h, a, d) = (Double(largo) * u, Double(alto) * u, Double(arriba) * u, Double(derecha) * u)
        let p = [Lugar(x, y + h), Lugar(x + w, y + h), Lugar(x + w, y + h - d), Lugar(x + a, y + h - d), Lugar(x + a, y), Lugar(x, y)]
        let letras: [Trazo] = [.texto("\(largo)", x + w / 2, y + h + 24, 23, .amarillo), .texto("\(alto)", x - 18, y + h / 2 + 8, 23, .amarillo), .texto("\(arriba)", x + a / 2, y - 6, 23, .amarillo), .texto("\(derecha)", x + w + 16, y + h - d / 2 + 8, 23, .amarillo)]
        return Lamina(Trazo.figura(p) + letras, ve: "Una figura en forma de L. Abajo mide \(largo), a la izquierda \(alto), arriba \(arriba) y a la derecha \(derecha).")
    }

    static let corte: Lamina = {
        let r = [Lugar(66, 112), Lugar(216, 112), Lugar(276, 32), Lugar(126, 32)], corte = Lugar(126, 112), nuevo = Lugar(276, 112)
        let trazos: [Trazo] = [.seg(r[0], corte, .tenue), .seg(r[0], r[3], .tenue), .pinta([r[1], nuevo, r[2]], .amarillo), .seg(corte, r[3], .rosa, grosor: 6), .seg(corte, r[1]), .seg(r[3], r[2]), .seg(r[1], r[2])]
        return Lamina(trazos + [.texto("altura", 166, 80, 20, .rosa), .texto("base", 200, 138, 20)], ve: "El triángulo de un lado del romboide pasa al otro lado, y queda un rectángulo con la misma base y la misma altura.")
    }()

    static let doble: Lamina = {
        let uno = [Lugar(66, 116), Lugar(206, 116), Lugar(136, 26)], dos = [Lugar(136, 26), Lugar(276, 26), Lugar(206, 116)]
        return Lamina(Trazo.figura(dos, .rosa) + Trazo.figura(uno, .amarillo), ve: "Dos triángulos iguales, uno de cabeza, forman un romboide.")
    }()

    static let dosTrapecios: Lamina = {
        let uno = [Lugar(52, 112), Lugar(182, 112), Lugar(142, 36), Lugar(82, 36)], dos = [Lugar(182, 112), Lugar(242, 112), Lugar(272, 36), Lugar(142, 36)]
        return Lamina(Trazo.figura(dos, .rosa) + Trazo.figura(uno, .amarillo) + [.texto("mayor", 117, 138, 20, .amarillo), .texto("menor", 212, 138, 20, .rosa)], ve: "Dos trapecios iguales, uno de cabeza, forman un romboide. Su base es la mayor más la menor.")
    }()

    static let encerrado: Lamina = {
        let c = Lugar(167, 75), r = [Lugar(167, 133), Lugar(257, 75), Lugar(167, 17), Lugar(77, 75)]
        return Lamina(Trazo.figura(Trazo.caja(77, 17, 180, 116), .tenue) + [.pinta(r, .amarillo), .seg(r[3], r[1]), .seg(r[2], r[0]), .bola(c, r: 5)], ve: "Un rombo dentro de un rectángulo. El rombo ocupa la mitad.")
    }()
}
