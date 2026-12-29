import XCTest

/// Recorre todas las clases, paso por paso. Es lo más tardado, así que no se repite al enviar a TestFlight:
/// corre en la rama de trabajo, antes de pasar a `main`.
final class ClasesTests: PruebaDePantalla {
    private func recorrer(_ tema: String, _ clases: ClosedRange<Int>, desde numero: Int) {
        for clase in clases {
            abrir("-signos-aprobado", "-ir", tema, "\(clase)")
            tocar("Empezar la clase")
            var paso = 1
            while !app.buttons["resolver"].exists, paso < 20 {
                if app.buttons["correcta"].exists { tocar("correcta") }
                captura("\(numero + clase)-\(tema)-\(clase + 1)-paso-\(paso < 10 ? "0" : "")\(paso)")
                let boton = ["Seguir", "¿Tiene razón?", "Explícame", "¿Se vale?", "¿Hay atajo?", "¡Buena idea!", "Buena pregunta", "¡A practicar!"].first { app.buttons[$0].exists }
                XCTAssertNotNil(boton)
                tocar(boton ?? "Seguir")
                paso += 1
            }
            for ejercicio in 1...5 {
                XCTAssertTrue(app.buttons["resolver"].waitForExistence(timeout: 20))
                captura("\(numero + clase)-\(tema)-\(clase + 1)-ejercicio-\(ejercicio)")
                if app.staticTexts["¿En qué se equivocó Estela?"].exists || app.otherElements["¿En qué se equivocó Estela?"].exists {
                    XCTAssertTrue(["Contó mal los pisos", "Llenó partes de más", "Se le olvidó sumar", "Usó mesas largas", "Se le olvidó el 3", "Se le olvidó quitar el 3", "Sumó el descuento", "Se le olvidó el 1", "Se le olvidó el 4", "Se le olvidó quitar el 6", "Se le olvidó el punto"].contains { app.buttons[$0].isHittable })
                    XCTAssertFalse(app.buttons["Seguir"].exists)
                    tocar("correcta")
                    captura("\(numero + clase)-\(tema)-\(clase + 1)-ejercicio-\(ejercicio)-arreglo")
                }
                tocar("resolver")
                captura("\(numero + clase)-\(tema)-\(clase + 1)-ejercicio-\(ejercicio)-listo")
                tocar("Seguir")
            }
            aparece("Tu apunte de hoy")
            captura("\(numero + clase)-\(tema)-\(clase + 1)-z-apunte")
        }
    }

    func testClasesDeSignos() { recorrer("signos", 1...9, desde: 30) }
    func testClasesDeFracciones() { recorrer("fracciones", 0...10, desde: 40) }
    func testClasesDeJerarquia() { recorrer("jerarquia", 0...9, desde: 50) }
    func testClasesDeSucesiones() { recorrer("sucesiones", 0...8, desde: 70) }
    func testClasesDeAlgebra() { recorrer("algebra", 0...8, desde: 80) }
    func testClasesDeEcuaciones() { recorrer("ecuaciones", 0...7, desde: 90) }
    func testClasesDeProporciones() { recorrer("proporciones", 0...8, desde: 100) }
    func testClasesDeGraficas() { recorrer("graficas", 0...8, desde: 110) }
}
