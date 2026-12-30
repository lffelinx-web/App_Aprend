import Foundation

/// Lo que una clase deja escrito en el cuaderno, además de su apunte: el método con un ejemplo resuelto,
/// por qué funciona y otro ejemplo. Llena dos hojas.
struct Pagina {
    struct Renglon {
        let texto: String
        /// La cuenta de ese paso, marcada como con plumón.
        let cuenta: String?

        init(_ texto: String, _ cuenta: String? = nil) {
            self.texto = texto
            self.cuenta = cuenta
        }
    }

    struct Ejemplo {
        let titulo: String
        let pasos: [Renglon]
    }

    /// El título de su clase.
    let clase: String
    let ejemplo: Ejemplo
    let porque: String
    let otro: Ejemplo
    /// Palabras que enseña la clase. Salen en el buscador como «Palabras que ya conoces».
    let palabras: [String]
    /// Otras formas de buscarla, como se dice en la escuela. No se muestran.
    var tambien: [String] = []
}

/// Una hoja del cuaderno. La número 1 es el índice.
struct Hoja {
    enum Parte { case metodo, porque, apunte }

    let numero: Int
    let tema: any Tema
    let clase: Int
    /// `apunte` es la de las clases que todavía no tienen su página escrita.
    let parte: Parte

    var leccion: Leccion { tema.clases[clase] }
    var pagina: Pagina? { tema.pagina(clase) }
}

extension Tema {
    func pagina(_ clase: Int) -> Pagina? { paginas.first { $0.clase == clases[clase].titulo } }
}

/// El libro que se va escribiendo solo: una clase entra cuando se termina.
struct Cuaderno {
    struct Capitulo {
        let tema: any Tema
        /// La primera hoja de cada clase.
        let clases: [Hoja]
    }

    struct Hallazgo {
        let hoja: Hoja
        /// El texto donde aparece lo que se buscó.
        let fragmento: String
    }

    let hojas: [Hoja]
    let capitulos: [Capitulo]

    init(_ progreso: Progreso, temas: [any Tema] = Temario.construidos) {
        var hojas: [Hoja] = [], capitulos: [Capitulo] = []
        for tema in temas {
            var primeras: [Hoja] = []
            for i in tema.clases.indices where progreso[tema.id].hechas.contains(i) {
                let partes: [Hoja.Parte] = tema.pagina(i) == nil ? [.apunte] : [.metodo, .porque]
                for (k, parte) in partes.enumerated() {
                    let hoja = Hoja(numero: hojas.count + 2, tema: tema, clase: i, parte: parte)
                    hojas.append(hoja)
                    if k == 0 { primeras.append(hoja) }
                }
            }
            if !primeras.isEmpty { capitulos.append(Capitulo(tema: tema, clases: primeras)) }
        }
        self.hojas = hojas
        self.capitulos = capitulos
    }

    func numero(de clase: Int, _ tema: String) -> Int? { hojas.first { $0.tema.id == tema && $0.clase == clase }?.numero }

    /// Las palabras de las clases terminadas, sin repetir y en orden alfabético.
    var palabras: [String] {
        Set(hojas.flatMap { $0.pagina?.palabras ?? [] }).sorted { $0.llano < $1.llano }
    }

    // MARK: Buscar

    /// Las clases donde aparece todo lo que se escribió. Primero las que lo llevan en el título.
    func buscar(_ texto: String) -> [Hallazgo] {
        let consulta = texto.fichas
        guard !consulta.isEmpty, texto.llano.count > 1 || consulta[0].first!.isNumber else { return [] }
        var hallados: [(hallazgo: Hallazgo, puntos: Int)] = []
        for primera in capitulos.flatMap(\.clases) {
            let segunda = hojas.first { $0.numero == primera.numero + 1 && $0.parte == .porque }
            let campos = Self.campos(primera, segunda)
            var puntos = 0
            for ficha in consulta {
                puntos += campos.filter { $0.texto.fichas.contains { $0.coincide(con: ficha) } }.map(\.peso).max() ?? -1000
            }
            guard puntos > 0 else { continue }
            // Se enseña el renglón que más se parece a lo que se buscó; si solo está en el título, la idea de la clase.
            let visibles = campos.filter(\.seLee)
            let parecido = visibles.map { campo in consulta.filter { ficha in campo.texto.fichas.contains { $0.coincide(con: ficha) } }.count }
            let mejor = parecido.max() ?? 0
            let campo = mejor > 0 ? visibles[parecido.firstIndex(of: mejor)!] : nil
            let enTitulo = consulta.allSatisfy { ficha in primera.leccion.titulo.fichas.contains { $0.coincide(con: ficha) } }
            hallados.append((Hallazgo(hoja: enTitulo ? primera : campo?.hoja ?? primera, fragmento: campo?.texto ?? primera.leccion.idea), puntos))
        }
        return hallados.sorted { ($1.puntos, $0.hallazgo.hoja.numero) < ($0.puntos, $1.hallazgo.hoja.numero) }.map(\.hallazgo)
    }

    private struct Campo {
        let texto: String
        let peso: Int
        let hoja: Hoja
        /// Falso si no se muestra como fragmento: el título ya se ve aparte y las palabras van sueltas.
        var seLee = true
    }

    private static func campos(_ primera: Hoja, _ segunda: Hoja?) -> [Campo] {
        let l = primera.leccion
        var campos = [Campo(texto: l.titulo, peso: 8, hoja: primera, seLee: false), Campo(texto: l.idea, peso: 4, hoja: primera)]
        if let p = primera.pagina {
            campos += (p.palabras + p.tambien).map { Campo(texto: $0, peso: 6, hoja: primera, seLee: false) }
            campos.append(Campo(texto: p.ejemplo.titulo, peso: 2, hoja: primera))
            campos += p.ejemplo.pasos.map { Campo(texto: $0.completo, peso: 1, hoja: primera) }
            campos.append(Campo(texto: l.apunte.errorComun, peso: 1, hoja: primera))
            let hoja = segunda ?? primera
            campos.append(Campo(texto: p.porque, peso: 1, hoja: hoja))
            campos.append(Campo(texto: p.otro.titulo, peso: 2, hoja: hoja))
            campos += p.otro.pasos.map { Campo(texto: $0.completo, peso: 1, hoja: hoja) }
        } else {
            for idea in l.apunte.ideas {
                campos.append(Campo(texto: idea.titulo, peso: 2, hoja: primera))
                campos.append(Campo(texto: idea.detalle, peso: 1, hoja: primera))
            }
            campos.append(Campo(texto: l.apunte.errorComun, peso: 1, hoja: primera))
        }
        return campos
    }
}

extension Pagina.Renglon {
    var completo: String { cuenta.map { "\(texto) \($0)" } ?? texto }
}

extension String {
    /// Sin acentos ni mayúsculas, para comparar.
    var llano: String { folding(options: [.diacriticInsensitive, .caseInsensitive], locale: Locale(identifier: "es_MX")) }

    /// Las palabras y los números sueltos, sin signos alrededor: «¿Y 1/3?» → y, 1/3
    var fichas: [String] {
        llano.split(whereSeparator: \.isWhitespace).map { $0.trimmingCharacters(in: CharacterSet.alphanumerics.union(["−", "-"]).inverted) }.filter { !$0.isEmpty }
    }

    /// Si esta palabra empieza como lo que se busca, en singular o en plural: «fracción» coincide con «fracciones».
    func coincide(con busqueda: String) -> Bool {
        if hasPrefix(busqueda) { return true }
        return ["es", "s"].contains { busqueda.count > $0.count + 2 && busqueda.hasSuffix($0) && hasPrefix(busqueda.dropLast($0.count)) }
    }
}
