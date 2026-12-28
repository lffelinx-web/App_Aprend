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

    /// La clase completa con Gis y la primera misión que sigue.
    func testClaseConGis() {
        abrir()
        captura("01-camino")
        app.buttons["parada-2"].tap()
        XCTAssertTrue(app.alerts.firstMatch.waitForExistence(timeout: 20))
        captura("02-tema-cerrado")
        tocar("Entendido")
        app.buttons["parada-1"].tap()
        captura("03-tema")
        tocar("clase-0")
        captura("30-clase-portada")
        tocar("Empezar la clase")
        captura("31-clase-problema")
        tocar("Seguir")
        captura("32-clase-contar")
        tocar("Seguir")
        captura("33-clase-negativos")
        tocar("Seguir")
        tocar("Lugar vacío 1, de arriba abajo")
        captura("34-clase-casi")
        XCTAssertFalse(app.buttons["Seguir"].isEnabled)
        tocar("correcta")
        captura("35-clase-te-toca")
        tocar("Seguir")
        captura("36-clase-vale")
        tocar("¿Tiene razón?")
        captura("37-clase-aclara")
        tocar("¡A practicar!")

        captura("38-ejercicio-1")
        XCTAssertTrue(app.buttons["Poner un globo"].isHittable, "El globo debe estar a la vista")
        XCTAssertFalse(app.buttons["Seguir"].isEnabled)
        tocar("Poner un globo", veces: 4)
        captura("39-ejercicio-1-pasado")
        tocar("Quitar un globo")
        captura("40-ejercicio-1-listo")
        tocar("Seguir")
        tocar("Poner una pesa", veces: 4)
        captura("41-ejercicio-2")
        tocar("Seguir")
        tocar("Poner una pesa", veces: 5)
        tocar("Comprobar")
        aparece("Casi. Empieza en el 2 y pon una pesa por cada grado que bajó.")
        tocar("Poner una pesa")
        tocar("Comprobar")
        captura("42-ejercicio-3")
        tocar("Seguir")
        tocar("−6")
        tocar("0")
        captura("43-ejercicio-4-casi")
        ["−3", "0", "2"].forEach { tocar($0) }
        tocar("Seguir")
        tocar("menor que")
        tocar("mayor que")
        tocar("menor que")
        captura("44-ejercicio-5")
        tocar("mayor que")
        tocar("Seguir")
        aparece("Tu apunte de hoy")
        captura("45-apunte")

        tocar("Seguir")
        captura("04-predice")
        tocar("Al 7")
        tocar("Comprobar")
        aparece("Todavía falta. Mueve el control y fíjate qué cambia.")
        tocar("Bajar Número", veces: 5)
        captura("05-experimenta")
        tocar("Comprobar")
        aparece("¡Sorpresa!")
        captura("06-porque")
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
