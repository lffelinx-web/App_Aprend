import XCTest

/// Recorre todas las clases, paso por paso. Es lo más tardado, así que no se repite al enviar a TestFlight:
/// corre en la rama de trabajo, antes de pasar a `main`.
final class ClasesTests: PruebaDePantalla {
    /// Lo que puede decir el botón de cada paso.
    private static let botones = ["Seguir", "Vamos a ver", "Explícame", "¡Buena idea!", "Buena pregunta", "¡A practicar!", "Compáralas", "Hay un truco", "Mira el centro",
                                  "Revísalo", "Se mide", "Se puede, pero…", "Vamos a probar", "¡Bien visto!", "¡Buen ojo!", "¡Sí se puede!", "¡Qué buena!"]

    private func recorrer(_ tema: String, _ clases: ClosedRange<Int>, desde numero: Int) {
        for clase in clases where Self.pedida(tema, clase) {
            abrir("-signos-aprobado", "-ir", tema, "\(clase)")
            tocar("Empezar la clase")
            var paso = 1
            while !app.buttons["resolver"].exists, paso < 30 {
                if app.buttons["correcta"].exists { tocar("correcta") }
                captura("\(numero + clase)-\(tema)-\(clase + 1)-paso-\(paso < 10 ? "0" : "")\(paso)")
                let boton = Self.botones.first { app.buttons[$0].exists }
                XCTAssertNotNil(boton)
                tocar(boton ?? "Seguir")
                paso += 1
            }
            for ejercicio in 1...5 {
                XCTAssertTrue(app.buttons["resolver"].waitForExistence(timeout: 20))
                captura("\(numero + clase)-\(tema)-\(clase + 1)-ejercicio-\(ejercicio)")
                if app.staticTexts["¿En qué se equivocó Estela?"].exists || app.otherElements["¿En qué se equivocó Estela?"].exists {
                    XCTAssertTrue(app.buttons["correcta"].isHittable)
                    XCTAssertFalse(app.buttons["Seguir"].exists)
                    tocar("correcta")
                    captura("\(numero + clase)-\(tema)-\(clase + 1)-ejercicio-\(ejercicio)-arreglo")
                }
                caben("Comprobar", "\(tema) \(clase + 1), ejercicio \(ejercicio)")
                resolver("\(numero + clase)-\(tema)-\(clase + 1)-ejercicio-\(ejercicio)")
                captura("\(numero + clase)-\(tema)-\(clase + 1)-ejercicio-\(ejercicio)-listo")
                caben("Seguir", "\(tema) \(clase + 1), ejercicio \(ejercicio) resuelto")
                tocar("Seguir")
                // Si la Mac va muy lenta, a veces el toque se pierde: se guarda la pantalla y se toca otra vez.
                let sigue = app.staticTexts[ejercicio < 5 ? "Ejercicio \(ejercicio + 1) de 5" : "Tu apunte de hoy"].firstMatch
                if !sigue.waitForExistence(timeout: 10) {
                    captura("00-toque-perdido-\(tema)-\(clase + 1)-\(ejercicio)")
                    tocar("Seguir")
                }
            }
            aparece("Tu apunte de hoy")
            captura("\(numero + clase)-\(tema)-\(clase + 1)-z-apunte")
        }
    }

    /// `plan.py` manda solo las clases que cambiaron: «algebra:0,3;signos:2». Un tema que no viene se recorre completo.
    private static func pedida(_ tema: String, _ clase: Int) -> Bool {
        let temas = (ProcessInfo.processInfo.environment["CLASES"] ?? "").split(separator: ";").map { $0.split(separator: ":") }
        guard let suyas = temas.first(where: { $0.first.map(String.init) == tema }), suyas.count == 2 else { return true }
        return suyas[1].split(separator: ",").contains { Int($0) == clase }
    }

    func testClasesDeSignos() { recorrer("signos", 1...10, desde: 30) }
    func testClasesDeFracciones() { recorrer("fracciones", 0...16, desde: 40) }
    func testClasesDeJerarquia() { recorrer("jerarquia", 0...10, desde: 50) }
    func testClasesDeSucesiones() { recorrer("sucesiones", 0...9, desde: 70) }
    func testClasesDeAlgebra() { recorrer("algebra", 0...8, desde: 80) }
    func testClasesDeEcuaciones() { recorrer("ecuaciones", 0...7, desde: 90) }
    func testClasesDeProporciones() { recorrer("proporciones", 0...8, desde: 100) }
    func testClasesDeGraficas() { recorrer("graficas", 0...8, desde: 110) }

    func testClasesDeAngulos() {
        recorrer("angulos", 0...11, desde: 120)
        conElDedo()
    }

    func testClasesDeCirculo() {
        recorrer("circulo", 0...13, desde: 160)
        // La rueda se jala hasta que da una vuelta.
        abrir("-practicar", "-ir", "circulo", "4")
        let rueda = app.otherElements["Rueda"].firstMatch
        XCTAssertTrue(rueda.waitForExistence(timeout: 20))
        let sale = rueda.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5))
        sale.press(forDuration: 0.1, thenDragTo: sale.withOffset(CGVector(dx: 130, dy: 0)))
        captura("164-circulo-5-dedo-1")
        let sigue = rueda.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5))
        sigue.press(forDuration: 0.1, thenDragTo: sigue.withOffset(CGVector(dx: 300, dy: 0)))
        aparece("3 diámetros y un pedacito. ¡Eso es π!")
        captura("164-circulo-5-dedo-2")
        // La esquina del patio se jala con el dedo.
        abrir("-practicar", "-ir", "circulo", "6")
        let patio = app.otherElements["patio"].firstMatch
        XCTAssertTrue(patio.waitForExistence(timeout: 20))
        captura("166-circulo-7-dedo-1")
        app.otherElements["Esquina: largo"].firstMatch.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).press(forDuration: 0.1, thenDragTo: patio.coordinate(withNormalizedOffset: CGVector(dx: 0.55, dy: 0.45)))
        captura("166-circulo-7-dedo-2")
    }

    func testClasesDeTriangulos() {
        recorrer("triangulos", 0...14, desde: 140)
        // Los palitos se jalan de la punta: el izquierdo a su lugar y luego el derecho hasta tocarlo.
        abrir("-practicar", "-ir", "triangulos", "0")
        let palitos = app.otherElements["palitos"].firstMatch
        XCTAssertTrue(palitos.waitForExistence(timeout: 20))
        captura("140-triangulos-1-dedo-1")
        for (nombre, x, y) in [("Punta izquierda", 0.62, 0.30), ("Punta derecha", 0.62, 0.30)] {
            let punta = app.otherElements[nombre].firstMatch
            punta.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).press(forDuration: 0.1, thenDragTo: palitos.coordinate(withNormalizedOffset: CGVector(dx: x, dy: y)))
        }
        captura("140-triangulos-1-dedo-2")
    }

    func testClasesDeDatos() {
        recorrer("datos", 0...15, desde: 180)
        // Las canicas se sacan con su botón, y se ve la gráfica a medias.
        abrir("-practicar", "-ir", "datos", "15")
        tocar("Sacar 10")
        captura("195-datos-16-dedo-1")
        tocar("Sacar 1")
        captura("195-datos-16-dedo-2")
        resolver()
        tocar("Sacar otras 50")
        captura("195-datos-16-dedo-3")
        // Un cubo pasa de una torre a otra con dos toques.
        abrir("-practicar", "-ir", "datos", "6")
        tocar("Torre 2")
        captura("186-datos-7-dedo-1")
        tocar("Torre 1")
        captura("186-datos-7-dedo-2")
        // La bolsa se arma con los botones de cada color.
        abrir("-practicar", "-ir", "datos", "11")
        tocar("Quitar una amarilla")
        tocar("Comprobar")
        captura("191-datos-12-dedo-1")
        // Las barras se jalan con el dedo.
        abrir("-practicar", "-ir", "datos", "2")
        let grafica = app.otherElements["columnas"].firstMatch
        XCTAssertTrue(grafica.waitForExistence(timeout: 20))
        grafica.coordinate(withNormalizedOffset: CGVector(dx: 0.3, dy: 0.8)).press(forDuration: 0.1, thenDragTo: grafica.coordinate(withNormalizedOffset: CGVector(dx: 0.3, dy: 0.3)))
        captura("182-datos-3-dedo-1")
    }

    /// El acordeón y el compás también se mueven con el dedo, no solo con el botón de las pruebas.
    private func conElDedo() {
        // La mediatriz: abrir desde A, clavar en B y unir los cruces.
        abrir("-practicar", "-ir", "angulos", "7")
        let hoja = app.otherElements.matching(NSPredicate(format: "label BEGINSWITH 'Hoja con'")).firstMatch
        XCTAssertTrue(hoja.waitForExistence(timeout: 20))
        func lugar(_ x: Double, _ y: Double) -> XCUICoordinate { hoja.coordinate(withNormalizedOffset: CGVector(dx: x / 350, dy: y / 300)) }
        lugar(95, 150).press(forDuration: 0.1, thenDragTo: lugar(204, 150))
        captura("127-angulos-8-dedo-1")
        lugar(255, 150).tap()
        captura("127-angulos-8-dedo-2")
        tocar("Regla")
        lugar(175, 76).tap()
        lugar(175, 224).tap()
        captura("127-angulos-8-dedo-3")
        XCTAssertTrue(app.buttons["Seguir"].firstMatch.isEnabled, "La mediatriz debe quedar lista")
        abrir("-practicar", "-ir", "angulos", "0")
        resolver()
        tocar("Seguir")
        let acordeon = app.otherElements["acordeon"].firstMatch
        XCTAssertTrue(acordeon.waitForExistence(timeout: 20))
        XCTAssertFalse(app.buttons["Comprobar"].isEnabled)
        let mango = acordeon.coordinate(withNormalizedOffset: CGVector(dx: 0.9, dy: 0.7))
        mango.press(forDuration: 0.1, thenDragTo: acordeon.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.2)))
        captura("120-angulos-1-arrastrado")
        tocar("Comprobar")
        captura("120-angulos-1-casi")
        XCTAssertFalse(app.buttons["Seguir"].exists)
        XCTAssertTrue(app.buttons["Comprobar"].exists)
    }
}
