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
        Thread.sleep(forTimeInterval: 0.5)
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

    /// La primera clase, tocando todo como un alumno.
    func testClaseConGis() {
        abrir()
        captura("01-camino")
        app.buttons["parada-2"].tap()
        XCTAssertTrue(app.alerts.firstMatch.waitForExistence(timeout: 20))
        tocar("Entendido")
        app.buttons["parada-1"].tap()
        captura("02-tema")
        tocar("clase-0")
        captura("03-clase-portada")
        tocar("Empezar la clase")
        tocar("Seguir", veces: 7)
        tocar("Lugar vacío 1, de arriba abajo")
        XCTAssertFalse(app.buttons["Seguir"].isEnabled)
        tocar("correcta")
        tocar("Seguir")
        tocar("¿Tiene razón?")
        tocar("Seguir")
        tocar("¡A practicar!")

        captura("04-ejercicio-1")
        XCTAssertTrue(app.buttons["Poner un globo"].isHittable, "El globo debe estar a la vista")
        XCTAssertFalse(app.buttons["Seguir"].isEnabled)
        tocar("Poner un globo", veces: 4)
        aparece("Te pasaste. Toca los globos de arriba para quitar uno.")
        tocar("Quitar un globo")
        tocar("Seguir")
        tocar("Poner una pesa", veces: 4)
        tocar("Seguir")
        tocar("Poner una pesa", veces: 5)
        tocar("Comprobar")
        aparece("Casi. Empieza en el 2 y pon una pesa por cada grado que bajó.")
        tocar("Poner una pesa")
        tocar("Comprobar")
        tocar("Seguir")
        ["−6", "0"].forEach { tocar($0) }
        captura("05-ejercicio-4-casi")
        ["−3", "0", "2"].forEach { tocar($0) }
        tocar("Seguir")
        ["menor que", "mayor que", "menor que", "mayor que"].forEach { tocar($0) }
        tocar("Seguir")
        aparece("Tu apunte de hoy")
        captura("06-apunte")
        tocar("Siguiente clase")
        aparece("¿Y si sumas un negativo?")
        tocar("Volver al tema")
        captura("07-tema-avanzado")
        app.navigationBars.buttons.firstMatch.tap()
        app.tabBars.buttons["Cuaderno"].tap()
        let apunte = app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS '¿Qué hay abajo del cero?'")).firstMatch
        XCTAssertTrue(apunte.waitForExistence(timeout: 20))
        captura("08-cuaderno")
    }

    /// Los ejercicios nuevos, también a mano.
    func testEjerciciosDeFracciones() {
        abrir("-signos-aprobado", "-ir", "fracciones", "0")
        tocar("Empezar la clase")
        tocar("Seguir", veces: 7)
        tocar("correcta")
        tocar("Seguir")
        tocar("¿Tiene razón?")
        tocar("Seguir")
        tocar("¡A practicar!")
        tocar("Parte 2 de 4")
        tocar("Comprobar")
        aparece("Casi. El número de arriba dice cuántas partes llenas.")
        tocar("Parte 3 de 4")
        tocar("Comprobar")
        tocar("Seguir")
        tocar("Más partes", veces: 2)
        tocar("Parte 2 de 5")
        captura("10-jarra-libre")
        tocar("Comprobar")
        tocar("Seguir")
        tocar("8/3")
        captura("11-elegir-casi")
        tocar("3/8")
        tocar("Seguir")
        tocar("Parte 3 de 3")
        tocar("Comprobar")
        tocar("Seguir")
        tocar("5")
        tocar("Comprobar")
        captura("12-escribir-casi")
        tocar("Borrar")
        tocar("7")
        tocar("Comprobar")
        tocar("5")
        captura("13-escribir")
        tocar("Comprobar")
        tocar("9")
        tocar("Comprobar")
        tocar("Seguir")
        aparece("Tu apunte de hoy")
    }

    /// Con el pizarrón a su ritmo: Gis calla mientras se dibuja y habla al terminar.
    func testPrimeroElPizarronYDespuesGis() {
        abrir("-con-pizarron", "-ir", "signos", "0")
        tocar("Empezar la clase")
        let frase = app.staticTexts["En la sierra amaneció a 3 grados."].firstMatch
        captura("09-pizarron-1")
        XCTAssertTrue(frase.waitForExistence(timeout: 20))
        captura("09-pizarron-2-gis")
        tocar("Seguir")
        XCTAssertFalse(frase.exists)
        aparece("Después bajó 5. ¿En cuánto quedó?")
        captura("09-pizarron-3")
        // El ícono y el nombre, como se ven en el teléfono.
        XCUIDevice.shared.press(.home)
        Thread.sleep(forTimeInterval: 3)
        let inicio = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        inicio.name = "00-icono"
        inicio.lifetime = .keepAlways
        add(inicio)
    }

    private func recorrer(_ tema: String, _ clases: ClosedRange<Int>, desde numero: Int) {
        for clase in clases {
            abrir("-signos-aprobado", "-ir", tema, "\(clase)")
            tocar("Empezar la clase")
            var paso = 1
            while !app.buttons["resolver"].exists, paso < 20 {
                if app.buttons["correcta"].exists { tocar("correcta") }
                captura("\(numero + clase)-\(tema)-\(clase + 1)-paso-\(paso < 10 ? "0" : "")\(paso)")
                let boton = ["Seguir", "¿Tiene razón?", "Explícame", "¿Se vale?", "¡A practicar!"].first { app.buttons[$0].exists }
                XCTAssertNotNil(boton)
                tocar(boton ?? "Seguir")
                paso += 1
            }
            for ejercicio in 1...5 {
                XCTAssertTrue(app.buttons["resolver"].waitForExistence(timeout: 20))
                captura("\(numero + clase)-\(tema)-\(clase + 1)-ejercicio-\(ejercicio)")
                if app.staticTexts["¿En qué se equivocó Vale?"].exists || app.otherElements["¿En qué se equivocó Vale?"].exists {
                    XCTAssertTrue(app.buttons["Contó mal los pisos"].isHittable || app.buttons["Llenó partes de más"].isHittable)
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

    func testClasesDeSignos() { recorrer("signos", 1...3, desde: 30) }
    func testClasesDeFracciones() { recorrer("fracciones", 0...3, desde: 40) }

    func testExamenAbreElSiguienteTema() {
        abrir("-clases-signos")
        tocar("Continuar")
        captura("20-taller")
        tocar("Empezar")

        // Fallar a propósito: una sola pieza nunca es la respuesta.
        captura("21-arma")
        let pon = app.buttons["Poner una pesa"].exists ? "Poner una pesa" : "Quitar una pesa"
        tocar(pon)
        tocar("Comprobar")
        aparece("Todavía no, y ya sabemos por qué")
        captura("22-todavia-no")
        tocar("Intentar con otros números")
        tocar("resolver")
        tocar("Otro ejercicio")
        captura("23-arma-sin-dibujo")
        tocar("resolver")
        captura("24-arma-reparada")
        tocar("Siguiente pieza: Corrige")
        captura("25-corrige-1")
        tocar("correcta")
        captura("25-corrige-2-arreglo")
        tocar("resolver")
        tocar("Otro ejercicio")
        captura("26-corrige-3-sin-dibujo")
        tocar("correcta")
        captura("26-corrige-4-escribir")
        tocar("resolver")
        captura("26-corrige-5-reparada")
        tocar("Siguiente pieza: Explica")
        captura("27-explica")
        tocar("correcta")
        tocar("Otro ejercicio")
        tocar("correcta")
        tocar("Ver el resultado")
        aparece("Elevador reparado")
        Thread.sleep(forTimeInterval: 1) // la barrera termina de levantarse
        captura("28-superado")
        tocar("Abrir Fracciones y decimales")
        aparece("El mismo pedazo, escrito de dos formas.")
        captura("29-fracciones")
    }
}
