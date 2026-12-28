import XCTest

/// Recorre la app como lo haría un alumno y guarda capturas de cada pantalla.
final class RecorridoTests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() {
        continueAfterFailure = false
        app = XCUIApplication()
    }

    private func abrir(_ argumentos: String...) {
        app.launchArguments = ["-pruebas"] + argumentos
        app.launch()
    }

    private func captura(_ nombre: String) {
        Thread.sleep(forTimeInterval: 1)
        let c = XCTAttachment(screenshot: app.screenshot())
        c.name = nombre
        c.lifetime = .keepAlways
        add(c)
    }

    private func tocar(_ texto: String, veces: Int = 1) {
        let boton = app.buttons[texto].firstMatch
        XCTAssertTrue(boton.waitForExistence(timeout: 20), "No aparece «\(texto)»")
        for _ in 0..<veces { boton.tap() }
    }

    private func aparece(_ texto: String) {
        XCTAssertTrue(app.staticTexts[texto].firstMatch.waitForExistence(timeout: 20), "No aparece «\(texto)»")
    }

    func testPrimeraMision() {
        abrir()
        captura("01-camino")
        app.buttons["parada-2"].tap()
        XCTAssertTrue(app.alerts.firstMatch.waitForExistence(timeout: 20))
        captura("02-tema-cerrado")
        tocar("Entendido")
        app.buttons["parada-1"].tap()
        captura("03-tema")
        tocar("Empezar")
        captura("04-predice")
        tocar("−5")
        tocar("Comprobar")
        aparece("Todavía falta. Mueve el control y fíjate qué cambia.")
        tocar("Subir Número", veces: 3)
        captura("05-experimenta")
        tocar("Comprobar")
        aparece("¡Sorpresa!")
        captura("06-porque")
        tocar("Siguiente misión")
        tocar("correcta")
        app.navigationBars.buttons.firstMatch.tap()
        app.navigationBars.buttons.firstMatch.tap()
        app.tabBars.buttons["Cuaderno"].tap()
        aparece("El que está más arriba es el mayor.")
        captura("07-cuaderno")
    }

    func testPracticaConResultadoOculto() {
        abrir("-signos-aprobado")
        captura("20-camino-tema-2")
        tocar("Continuar")
        tocar("correcta")
        tocar("Bajar Partes iguales")
        captura("21-fracciones-experimenta")
        tocar("Comprobar")
        aparece("¡Lo predijiste!")
        captura("22-fracciones-porque")
    }

    func testExamenAbreElSiguienteTema() {
        abrir("-misiones-signos")
        tocar("Continuar")
        captura("10-taller")
        tocar("Empezar")

        // Fallar a propósito: el número empieza en 0 y nunca es la respuesta.
        captura("11-arma")
        tocar("Comprobar")
        aparece("Todavía no, y ya sabemos por qué")
        captura("12-todavia-no")
        tocar("Intentar con otros números")

        for ejercicio in 0..<2 {
            let titulo = app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH 'Lleva el elevador'")).firstMatch
            XCTAssertTrue(titulo.waitForExistence(timeout: 20))
            let n = titulo.label.replacingOccurrences(of: "−", with: "-").split(separator: " ").compactMap { Int($0) }
            let falta = ejercicio == 0 ? n[1] - n[0] : n[0] - n[1]
            tocar(falta > 0 ? "Subir Número" : "Bajar Número", veces: abs(falta))
            tocar("Comprobar")
            tocar(ejercicio == 0 ? "Otro ejercicio" : "Siguiente pieza: Detecta")
        }
        captura("13-detecta")
        tocar("correcta")
        tocar("Otro ejercicio")
        tocar("correcta")
        captura("14-pieza-reparada")
        tocar("Siguiente pieza: Explica")
        captura("15-explica")
        tocar("correcta")
        tocar("Otro ejercicio")
        tocar("correcta")
        tocar("Ver el resultado")
        aparece("Elevador reparado")
        Thread.sleep(forTimeInterval: 1) // la barrera termina de levantarse
        captura("16-superado")
        tocar("Abrir Fracciones y decimales")
        aparece("El mismo pedazo, escrito de dos formas.")
        captura("17-fracciones")
        tocar("Jugar libre con el experimento")
        captura("18-libre")
    }
}
