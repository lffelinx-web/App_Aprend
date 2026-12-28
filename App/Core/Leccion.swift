import Foundation

/// Una clase con Gis: primero enseña en el pizarrón, después vienen ejercicios
/// con cada vez menos ayuda, y al final queda un apunte en el cuaderno.
struct Leccion {
    let titulo: String
    /// Lo primero que dice Gis.
    let saludo: String
    let promesa: String
    let pasos: [Paso]
    let ejercicios: [Ejercicio]
    let apunte: Apunte
    /// Adelanto de lo que sigue.
    let sigue: String
}

enum Cara { case feliz, risa, piensa, sorpresa, anima }
enum Pose { case gis, baja, saluda, barbilla, arriba }

/// Un momento de la clase: un dibujo en el pizarrón y un subtítulo.
struct Paso {
    enum Voz { case gis, vale }

    /// Quien aprende toca un lugar del pizarrón.
    struct Toque {
        let lugares: [(x: Double, y: Double)]
        let correcto: Int
        let marca: String
        let bien: String
        let casi: String
    }

    var voz = Voz.gis
    let subtitulo: String
    var cara = Cara.feliz
    var pose = Pose.gis
    let trazos: [Trazo]
    /// Lo que se ve en el pizarrón, para VoiceOver.
    let descripcion: String
    var toque: Toque?
    var boton = "Seguir"
}

/// Algo dibujado con gis. El pizarrón mide 342 × 410 y cada trazo aparece a su tiempo.
struct Trazo {
    enum Tinta { case gis, amarillo, rosa }
    enum Ancla { case inicio, centro, fin }
    enum Forma {
        case linea(String, grosor: Double)
        case puntos(String)
        case relleno(String)
        /// `y` es la línea base del texto.
        case texto(String, x: Double, y: Double, tam: Double, ancla: Ancla)
    }

    let forma: Forma
    var tinta = Tinta.gis
    /// Segundos desde que empieza el paso.
    var inicio = 0.0
    var duracion = 0.4

    var fin: Double { inicio + duracion }

    static func linea(_ svg: String, _ tinta: Tinta = .gis, grosor: Double = 4, en inicio: Double = 0, dura: Double = 0.7) -> Trazo {
        Trazo(forma: .linea(svg, grosor: grosor), tinta: tinta, inicio: inicio, duracion: dura)
    }

    static func texto(_ t: String, _ x: Double, _ y: Double, _ tam: Double = 34, _ tinta: Tinta = .gis, ancla: Ancla = .centro, en inicio: Double = 0) -> Trazo {
        Trazo(forma: .texto(t, x: x, y: y, tam: tam, ancla: ancla), tinta: tinta, inicio: inicio)
    }

    /// Recta vertical con sus números; el cero va en amarillo. `sin` deja marcas sin número.
    static func recta(x: Double, cero: Double, paso: Double, _ numeros: ClosedRange<Int>, sin: Set<Int> = []) -> [Trazo] {
        func y(_ k: Int) -> Double { cero - Double(k) * paso }
        var r = [linea("M\(x) \(y(numeros.upperBound) - 16)V\(y(numeros.lowerBound) + 16)")]
        for (i, k) in numeros.reversed().enumerated() {
            let cuando = 0.2 + Double(i) * 0.12
            r.append(linea("M\(x - 9) \(y(k))h18", grosor: k == 0 ? 6 : 4, en: cuando, dura: 0.15))
            if !sin.contains(k) { r.append(texto("\(k)", x - 20, y(k) + 11, k == 0 ? .amarillo : .gis, en: cuando)) }
        }
        return r
    }

    private static func texto(_ t: String, _ x: Double, _ y: Double, _ tinta: Tinta, en inicio: Double) -> Trazo {
        texto(t, x, y, 34, tinta, ancla: .fin, en: inicio)
    }

    /// Un salto de un número al de abajo, contado.
    static func salto(x: Double, de y1: Double, a y2: Double, _ cuenta: Int, en inicio: Double) -> [Trazo] {
        [linea("M\(x) \(y1)Q\(x + 34) \((y1 + y2) / 2) \(x + 4) \(y2)", .amarillo, en: inicio, dura: 0.4),
         texto("\(cuenta)", x + 36, (y1 + y2) / 2 + 9, 26, .amarillo, en: inicio + 0.2)]
    }

    /// Encierra un número con un óvalo a mano.
    static func encerrar(x: Double, y: Double, _ tinta: Tinta, en inicio: Double) -> Trazo {
        linea("M\(x - 32) \(y)Q\(x - 34) \(y - 28) \(x) \(y - 26)Q\(x + 34) \(y - 24) \(x + 30) \(y + 2)Q\(x + 24) \(y + 28) \(x - 4) \(y + 26)Q\(x - 30) \(y + 24) \(x - 32) \(y)",
              tinta, en: inicio, dura: 0.6)
    }
}

struct Ejercicio {
    enum Tipo {
        /// Tocar globos o pesas para mover el elevador. Sin marca hay que comprobar.
        case elevador(inicio: Int, meta: Int, rango: ClosedRange<Int>, sube: Bool, marca: Bool)
        /// Tocar los números de menor a mayor.
        case ordenar([Int])
        /// Elegir <, > o = entre cada par.
        case comparar([(Int, Int)])
    }

    let instruccion: String
    let tipo: Tipo
    /// Lo que dice Gis al empezar, al equivocarse y al lograrlo.
    let guia: String
    let casi: String
    let bien: String
}

struct Apunte {
    struct Idea {
        let titulo: String
        let detalle: String
    }

    /// Dibujo de 334 × 138.
    let trazos: [Trazo]
    let descripcion: String
    let ideas: [Idea]
    let errorComun: String
}
