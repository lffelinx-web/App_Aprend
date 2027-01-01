import XCTest

/// Lo que comparten las pruebas que tocan la pantalla.
class PruebaDePantalla: XCTestCase {
    var app: XCUIApplication!

    override func setUp() {
        continueAfterFailure = false
        app = XCUIApplication()
    }

    func abrir(_ argumentos: String...) {
        app.launchArguments = ["-pruebas"] + argumentos
        app.launch()
    }

    func captura(_ nombre: String) {
        Thread.sleep(forTimeInterval: 0.5)
        let c = XCTAttachment(screenshot: app.screenshot())
        c.name = nombre
        c.lifetime = .keepAlways
        add(c)
    }

    func tocar(_ texto: String, veces: Int = 1) {
        let boton = app.buttons[texto].firstMatch
        XCTAssertTrue(boton.waitForExistence(timeout: 20), "No aparece «\(texto)»")
        for _ in 0..<veces { boton.tap() }
    }

    /// Resuelve el ejercicio; si trae varias cuentas, cada toque resuelve una. Si la Mac va muy lenta y el toque se pierde, lo intenta otra vez.
    /// Con `nombre`, guarda también las pantallas de en medio.
    func resolver(_ nombre: String? = nil) {
        for vez in 1...8 {
            tocar("resolver")
            for siguiente in ["Seguir", "Siguiente pregunta", "¡Despegar!"] where app.buttons[siguiente].firstMatch.exists && app.buttons[siguiente].firstMatch.isEnabled { return }
            guard let nombre else { continue }
            captura("\(nombre)-va-\(vez)")
            caben("Comprobar", nombre)
        }
    }

    /// Si algo es más ancho o más alto que la pantalla, empuja también a los botones.
    func caben(_ boton: String, _ pantalla: String) {
        let b = app.buttons[boton].firstMatch
        guard b.exists else { return }
        let marco = b.frame, todo = app.windows.firstMatch.frame
        // Se sigue adelante para encontrar todas de una vez.
        continueAfterFailure = true
        defer { continueAfterFailure = false }
        XCTAssertTrue(marco.minX >= 0 && marco.maxX <= todo.maxX && marco.maxY <= todo.maxY, "\(pantalla): se sale de la pantalla, \(marco) en \(todo)")
    }

    func aparece(_ texto: String) {
        let esta = app.staticTexts[texto].firstMatch.waitForExistence(timeout: 20)
        // Así se ve en la rama `capturas` qué había en la pantalla.
        if !esta { captura("00-falla") }
        XCTAssertTrue(esta, "No aparece «\(texto)»")
    }
}

/// Recorre la app como lo haría un alumno y guarda capturas de cada pantalla.
final class RecorridoTests: PruebaDePantalla {
    /// La primera clase, tocando todo como un alumno.
    func testClaseConGis() {
        abrir()
        captura("01-inicio")
        app.tabBars.buttons["Camino"].tap()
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
        tocar("Lugar vacío 3, de arriba abajo")
        XCTAssertFalse(app.buttons["Seguir"].isEnabled)
        tocar("correcta")
        tocar("Seguir")
        tocar("Buena pregunta")
        tocar("Seguir", veces: 2)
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
        tocar("7−")
        captura("05-ejercicio-4-casi")
        tocar("−7")
        tocar("Seguir")
        for teclas in [["Signo menos", "5"], ["8"], ["Signo menos", "3"]] {
            teclas.forEach { tocar($0) }
            tocar("Comprobar")
        }
        tocar("Seguir")
        aparece("Tu apunte de hoy")
        captura("06-apunte")
        // Al terminar se puede descansar: desde el apunte y desde la portada de la siguiente.
        caben("Ir a inicio", "apunte")
        tocar("Ir a inicio")
        captura("06-apunte-descanso")
        tocar("Continuar")
        aparece("¿Cuál es mayor?")
        captura("06-siguiente-portada")
        caben("Ir a inicio", "portada")
        tocar("Ir a inicio")
        tocar("Continuar")
        tocar("Volver al tema")
        captura("07-tema-avanzado")
        app.navigationBars.buttons.firstMatch.tap()
        app.tabBars.buttons["Cuaderno"].tap()
        let apunte = app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS '¿Qué hay abajo del cero?'")).firstMatch
        XCTAssertTrue(apunte.waitForExistence(timeout: 20))
        captura("08-cuaderno")
        // La portada con más texto: el saludo no debe cortarse en la pantalla chica.
        abrir("-ir", "datos", "14")
        aparece("Cuenta sin hacer la lista")
        captura("06-portada-larga")
        caben("Ir a inicio", "portada larga")
    }

    /// Lo primero que ve quien acaba de instalar la app.
    func testBienvenida() {
        abrir("-bienvenida")
        aparece("¡Hola! Soy Gis.")
        captura("04-bienvenida-1")
        caben("¡Hola, Gis!", "bienvenida 1")
        tocar("¡Hola, Gis!")
        captura("04-bienvenida-2")
        caben("Seguir", "bienvenida 2")
        tocar("Seguir")
        captura("04-bienvenida-3")
        caben("Primero quiero ver la app", "bienvenida 3")
        tocar("Empezar mi primera clase")
        XCTAssertTrue(app.buttons["Empezar la clase"].firstMatch.waitForExistence(timeout: 20))
        // Con el dedo, y sin entrar a la clase.
        abrir("-bienvenida")
        aparece("¡Hola! Soy Gis.")
        app.swipeLeft()
        XCTAssertTrue(app.buttons["Seguir"].firstMatch.waitForExistence(timeout: 20))
        app.swipeLeft()
        tocar("Primero quiero ver la app")
        aparece("¡Hola!")
        captura("04-bienvenida-5-inicio")
        // Se puede volver a ver desde Ajustes, y con avance no ofrece la primera clase.
        abrir("-signos-aprobado")
        tocar("Ajustes")
        tocar("Ver la bienvenida")
        tocar("¡Hola, Gis!")
        tocar("Seguir")
        XCTAssertFalse(app.buttons["Empezar mi primera clase"].exists)
        captura("04-bienvenida-4-ajustes")
        tocar("Volver a la app")
        aparece("¡Hola!")
    }

    /// Todas las páginas de los temas que se escribieron en esta versión, una por una.
    func testCuadernoDelTemaNuevo() {
        for (numero, tema, clase, hojas) in [(89, "datos", "Cuenta y anota", 32)] {
            abrir("-cuaderno", tema)
            let primera = app.buttons.matching(NSPredicate(format: "label BEGINSWITH %@", "\(clase), página")).firstMatch
            XCTAssertTrue(primera.waitForExistence(timeout: 20))
            primera.tap()
            for hoja in 1...hojas {
                sleep(1)
                captura("\(numero)-cuaderno-\(tema)-\(hoja < 10 ? "0" : "")\(hoja)")
                guard hoja < hojas else { break }
                let pasar = app.buttons.matching(identifier: "Pasar la página").allElementsBoundByIndex.last { $0.isHittable }
                XCTAssertNotNil(pasar, "la hoja \(hoja) no se puede pasar")
                pasar?.tap()
            }
        }
    }

    /// La libreta: abrir un capítulo, pasar hojas con el dedo y con la esquina, y buscar.
    func testCuaderno() {
        abrir("-avanzado")
        app.tabBars.buttons["Cuaderno"].tap()
        aparece("Índice")
        captura("80-cuaderno-indice")
        app.buttons["Fracciones y decimales, 17 clases"].tap()
        captura("81-cuaderno-fracciones")
        let clase = app.buttons.matching(NSPredicate(format: "label BEGINSWITH 'De mixto a impropia, página'")).firstMatch
        XCTAssertTrue(clase.waitForExistence(timeout: 20))
        clase.tap()
        hay("Pasa 2 1/3 a tercios")
        sleep(1)
        captura("82-cuaderno-metodo")
        let hoja = app.scrollViews.firstMatch
        hoja.coordinate(withNormalizedOffset: CGVector(dx: 0.9, dy: 0.5)).press(forDuration: 0.1, thenDragTo: hoja.coordinate(withNormalizedOffset: CGVector(dx: 0.05, dy: 0.5)))
        aparece("¿Por qué funciona?")
        sleep(1)
        captura("83-cuaderno-porque")
        app.buttons["Pasar la página"].firstMatch.tap()
        hay("Pasa 7/3 a número mixto")
        sleep(1)
        captura("84-cuaderno-siguiente")
        app.buttons["Índice"].firstMatch.tap()
        let campo = app.textFields.firstMatch
        XCTAssertTrue(campo.waitForExistence(timeout: 20))
        sleep(1)
        campo.tap()
        campo.typeText("mixto")
        aparece("Palabras que ya conoces")
        captura("85-cuaderno-buscar")
        app.buttons.matching(NSPredicate(format: "label BEGINSWITH 'De impropia a mixto, página'")).firstMatch.tap()
        hay("Pasa 7/3 a número mixto")
        sleep(1)
        captura("86-cuaderno-encontrado")
    }

    /// Un texto con fracciones: se dibuja por palabras, pero se lee completo.
    private func hay(_ texto: String) {
        XCTAssertTrue(app.descendants(matching: .any).matching(NSPredicate(format: "label == %@", texto)).firstMatch.waitForExistence(timeout: 20), "No aparece «\(texto)»")
    }

    /// Los ejercicios nuevos, también a mano.
    func testEjerciciosDeFracciones() {
        abrir("-signos-aprobado", "-ir", "fracciones", "0")
        tocar("Empezar la clase")
        tocar("Seguir", veces: 7)
        tocar("correcta")
        tocar("Seguir")
        tocar("Vamos a ver")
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

    /// Los ejercicios de la 0.4, equivocándose y corrigiendo.
    func testEjerciciosNuevosAMano() {
        abrir("-practicar", "-ir", "jerarquia", "0")
        tocar("Resolver el signo +")
        aparece("Casi. Primero cuenta lo que hay en las charolas.")
        captura("14-reducir-casi")
        tocar("Resolver el signo ×")
        tocar("Resolver el signo +")
        aparece("¡14 conchas! Primero ×, después +.")
        captura("14-reducir-listo")
        tocar("Seguir")

        abrir("-practicar", "-ir", "sucesiones", "0")
        XCTAssertFalse(app.buttons["Comprobar"].isEnabled)
        tocar("Juntar otra mesa")
        tocar("Comprobar")
        aparece("Casi. Tiene que haber justo una silla por persona.")
        tocar("Juntar otra mesa")
        tocar("Comprobar")
        aparece("Con 3 mesas caben 8 personas.")
        captura("15-mesas-listo")

        abrir("-practicar", "-ir", "sucesiones", "4")
        // El primero va paso por paso; el segundo arma la misma regla.
        for tecla in ["3", "4", "7"] {
            tocar(tecla)
            tocar("Comprobar")
        }
        tocar("Seguir")
        tocar("Subir lo que multiplica")
        captura("16-regla-casi")
        tocar("Subir lo que multiplica")
        tocar("Subir lo que se suma", veces: 4)
        tocar("Comprobar")
        aparece("Va de 3 en 3, y en el lugar 0 iría un 4.")

        // Una regla que resta: el extra baja del cero.
        abrir("-practicar", "-ir", "sucesiones", "6")
        for teclas in [["Signo menos", "1"], ["Signo menos", "3"], ["0"]] {
            teclas.forEach { tocar($0) }
            tocar("Comprobar")
        }
        tocar("Seguir")
        tocar("Subir lo que multiplica", veces: 2)
        tocar("Subir lo que se suma")
        tocar("Comprobar")
        aparece("Casi. Antes del 2 iría un −1.")
        tocar("Bajar lo que se suma", veces: 2)
        captura("16-regla-resta")
        tocar("Comprobar")
        aparece("Lugar × 3 − 1. ¡Sí puede restar!")

        abrir("-practicar", "-ir", "algebra", "0")
        tocar("Subir el número de la caja", veces: 4)
        captura("17-caja")
        tocar("Comprobar")
        tocar("Seguir")

        abrir("-practicar", "-ir", "algebra", "2")
        tocar("𝒙")
        aparece("Casi. Lee otra vez la parte marcada.")
        ["2", "𝒙"].forEach { tocar($0) }
        captura("18-traducir")
        tocar("+ 3")
        captura("18-traducir-listo")
        tocar("Seguir")
    }

    /// La división paso a paso y las barras de más de un entero.
    func testCasitaYBarrasAMano() {
        abrir("-practicar", "-ir", "fracciones", "5")
        tocar("Pedazo 4 de la barra 1")
        tocar("Comprobar")
        aparece("Casi. Cuenta los pedazos: deben ser 7.")
        captura("39-barras-casi")
        tocar("Pedazo 3 de la barra 2")
        tocar("Comprobar")
        aparece("Una barra completa y 3 pedazos más.")

        abrir("-practicar", "-ir", "fracciones", "13")
        tocar("5 ÷ 8")
        tocar("Seguir")
        aparece("¿Cuántas veces cabe el 4 en 30?")
        captura("39-casita-1")
        tocar("8")
        tocar("Comprobar")
        aparece("Casi. Que no se pase, y que ya no quepa otra vez.")
        captura("39-casita-2-casi")
        tocar("Borrar")
        for (tecla, pregunta) in [("7", "30 − 28. ¿Cuánto sobra?"), ("2", "¿Cuántas veces cabe el 4 en 20?"), ("5", "20 − 20. ¿Cuánto sobra?")] {
            tocar(tecla)
            tocar("Comprobar")
            aparece(pregunta)
            captura("39-casita-3-\(tecla)")
        }
        tocar("0")
        tocar("Comprobar")
        aparece("3/4 = 0.75. ¡Paso a paso!")
        captura("39-casita-4-listo")
    }

    /// Los ejercicios de la 0.5, equivocándose y corrigiendo.
    func testBalanzaBarraYPlanoAMano() {
        abrir("-practicar", "-ir", "ecuaciones", "0")
        tocar("Quitar 1 ficha solo de la izquierda")
        aparece("Casi. Si quitas de un lado, quita también del otro.")
        captura("19-balanza-casi")
        tocar("Quitar 1 ficha de los dos lados", veces: 3)
        aparece("𝒙 = 5. Quitaste 3 de cada lado.")
        captura("19-balanza-listo")

        abrir("-practicar", "-ir", "ecuaciones", "1")
        tocar("Repartir entre 2")
        aparece("Casi. ¿Todavía hay fichas sueltas con las cajas?")
        tocar("Quitar 1 ficha de los dos lados", veces: 3)
        captura("19-balanza-dos-pasos")
        tocar("Repartir entre 2")
        aparece("2𝒙 = 8, y 𝒙 = 4.")

        abrir("-practicar", "-ir", "proporciones", "0")
        XCTAssertFalse(app.buttons["Comprobar"].isEnabled)
        tocar("Parte 5 de 5")
        tocar("Comprobar")
        aparece("Casi. Cuenta de 30 en 30.")
        captura("19-barra-casi")
        tocar("Parte 3 de 5")
        tocar("Comprobar")
        aparece("Con $90 compras 6 kilos.")

        abrir("-practicar", "-ir", "graficas", "0")
        tocar("(5, 3)")
        aparece("Casi. Empieza en el cero: derecha y luego arriba.")
        captura("19-plano-casi")
        tocar("(3, 5)")
        aparece("3 a la derecha y 5 arriba.")

        abrir("-practicar", "-ir", "graficas", "4")
        tocar("(2, 6)")
        aparece("Casi. Desde el 2, sube derechito hasta la línea.")
        captura("19-leer-casi")
        tocar("(2, 4)")
        aparece("En el minuto 2 lleva 4 cuadras.")

        abrir("-practicar", "-ir", "graficas", "8")
        tocar("Subir el inicio de la recta", veces: 8)
        tocar("Bajar lo que sube la recta")
        captura("19-recta-baja-casi")
        tocar("Bajar lo que sube la recta")
        tocar("Comprobar")
        aparece("y = −2𝒙 + 8: empieza en 8 y baja 2.")
        captura("19-recta-baja-listo")

        abrir("-practicar", "-ir", "graficas", "6")
        tocar("Subir el inicio de la recta", veces: 3)
        tocar("Subir lo que sube la recta")
        captura("19-recta-casi")
        tocar("Subir lo que sube la recta")
        tocar("Comprobar")
        aparece("y = 2𝒙 + 3: empieza en 3 y sube 2.")
        captura("19-recta-listo")
    }

    /// Una pregunta del examen, bien contestada.
    private func acertar() {
        if app.buttons["razon-correcta"].exists {
            tocar("razon-correcta")
            tocar("correcta")
            tocar("Comprobar")
        } else {
            if app.staticTexts["¿En qué se equivocó Estela?"].exists { tocar("correcta") }
            resolver()
        }
    }

    private func pregunta(_ i: Int) {
        XCTAssertTrue(app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH 'Pregunta \(i) de 10'")).firstMatch.waitForExistence(timeout: 20))
    }

    /// El examen de los demás temas, de principio a fin. `plan.py` manda solo los que cambiaron; vacío son todos.
    func testExamenDeCadaTema() {
        let pedidos = (ProcessInfo.processInfo.environment["EXAMENES"] ?? "").split(separator: ",").map(String.init)
        for (n, tema) in ["fracciones", "jerarquia", "sucesiones", "algebra", "ecuaciones", "proporciones", "graficas", "angulos", "triangulos", "circulo", "datos"].enumerated() where pedidos.isEmpty || pedidos.contains(tema) {
            abrir("-examen", tema)
            tocar("Empezar")
            for i in 1...10 {
                pregunta(i)
                captura("\(60 + n)-examen-\(tema)-\(i < 10 ? "0" : "")\(i)")
                caben("Comprobar", "examen \(tema), pregunta \(i)")
                acertar()
                aparece("¡Luz encendida!")
                captura("\(60 + n)-examen-\(tema)-\(i < 10 ? "0" : "")\(i)-luz")
                tocar(i < 10 ? "Siguiente pregunta" : "¡Despegar!")
            }
            aparece("10 de 10 a la primera")
            captura("\(60 + n)-examen-\(tema)-final")
        }
    }

    /// El grado que se recorre se cambia en el menú del Camino.
    private func elegirGrado(_ grado: Int) {
        tocar("grado")
        app.buttons["\(grado).º de secundaria"].firstMatch.tap()
    }

    /// De la repisa al libro de cada tema: lo que se levanta de la página.
    func testLibroDeCadaTema() {
        let temas = ["signos", "fracciones", "jerarquia", "sucesiones", "algebra", "ecuaciones", "proporciones", "graficas", "angulos", "triangulos", "circulo", "datos"]
        for (n, tema) in temas.enumerated() {
            abrir("-dominados", "\(n)")
            app.tabBars.buttons["Materias"].tap()
            if n < 2 { captura("03-repisa-\(n)") }
            tocar("libro")
            XCTAssertTrue(app.buttons["tema-\(n + 1)"].waitForExistence(timeout: 20))
            captura("03-libro-\(n < 9 ? "0" : "")\(n + 1)-\(tema)")
        }
    }

    /// Con los 12 temas aprobados, todo dice que 1.º ya se terminó.
    func testGradoTerminado() {
        abrir("-dominados", "12")
        aparece("¡Terminaste 1.º!")
        captura("04-terminado-1-inicio")
        app.tabBars.buttons["Materias"].tap()
        tocar("libro")
        aparece("¡Terminaste 1.º!")
        captura("04-terminado-2-libro")
        app.navigationBars.buttons.firstMatch.tap()
        app.tabBars.buttons["Camino"].tap()
        aparece("¡Terminaste 1.º!")
        captura("04-terminado-3-camino")
        // Al aprobar el último examen se festeja el grado, no solo el tema.
        abrir("-dominados", "12", "-examen", "datos")
        tocar("Empezar")
        for i in 1...10 {
            pregunta(i)
            acertar()
            tocar(i < 10 ? "Siguiente pregunta" : "¡Despegar!")
        }
        aparece("10 de 10 a la primera")
        aparece("¡Terminaste 1.º!")
        captura("04-terminado-4-despegue")
    }

    /// Inicio, Materias y el camino de quien ya lleva tres temas dominados.
    func testInicioYSecciones() {
        abrir("-avanzado")
        aparece("3 de 12 temas dominados · 49 clases")
        captura("02-inicio-avanzado")

        app.tabBars.buttons["Materias"].tap()
        aparece("Matemáticas")
        captura("02-materias")
        tocar("libro")
        XCTAssertTrue(app.buttons["tema-4"].waitForExistence(timeout: 20))
        captura("02-libro-1-abierto")
        app.swipeUp()
        captura("02-libro-2-indice")
        app.buttons["tema-6"].tap()
        aparece("Se abre cuando apruebes el examen de «Del español al álgebra».")
        captura("02-libro-3-cerrado")
        tocar("Entendido")
        app.swipeDown()
        for grado in 2...3 {
            tocar("grado-\(grado)")
            aparece("Este grado viene en camino")
            captura("02-libro-grado-\(grado)")
        }
        tocar("grado-1")
        // Del libro se entra a un tema y se regresa al libro.
        tocar("tema-2")
        XCTAssertTrue(app.buttons["Volver al camino"].waitForExistence(timeout: 20))
        app.navigationBars.buttons.firstMatch.tap()
        XCTAssertTrue(app.buttons["grado-3"].waitForExistence(timeout: 20))

        app.tabBars.buttons["Camino"].tap()
        XCTAssertTrue(app.buttons["parada-4"].waitForExistence(timeout: 20))
        captura("02-camino-1-actual")
        app.swipeDown()
        captura("02-camino-2-arriba")
        app.swipeDown()
        captura("02-camino-3-final")
        for grado in 2...3 {
            elegirGrado(grado)
            aparece("Más temas en preparación")
            captura("02-camino-grado-\(grado)-a")
            app.swipeDown()
            captura("02-camino-grado-\(grado)-b")
            app.swipeDown()
            captura("02-camino-grado-\(grado)-c")
        }
        app.tabBars.buttons["Inicio"].tap()
        captura("02-inicio-sin-temas")
        app.tabBars.buttons["Camino"].tap()
        elegirGrado(1)

        // El repaso se abre desde Inicio y al salir se vuelve ahí.
        app.tabBars.buttons["Inicio"].tap()
        tocar("repaso")
        aparece("¿Cuál es más grande?")
        tocar("Volver al tema")
        app.navigationBars.buttons.firstMatch.tap()

        tocar("Experimentar")
        captura("02-experimentos")
        tocar("experimento-jerarquia")
        aparece("Modo libre")
        captura("02-experimento-libre")
        app.navigationBars.buttons.firstMatch.tap()
        app.navigationBars.buttons.firstMatch.tap()

        tocar("Ajustes")
        aparece("Tu avance se guarda solo en este teléfono.")
        captura("02-ajustes")
        tocar("Borrar mi avance")
        captura("02-ajustes-borrar")
        app.buttons.matching(NSPredicate(format: "label == 'Borrar mi avance'")).allElementsBoundByIndex.last?.tap()
        aparece("0 de 12 temas dominados · 0 clases")
        XCTAssertTrue(app.buttons["Empezar"].exists)
    }

    /// Una vuelta de práctica completa, pasando por la clase de uno de los ejercicios.
    func testPracticar() {
        abrir()
        tocar("Practicar")
        aparece("Primero, una clase")
        captura("03-practica-vacia")
        tocar("Volver")

        abrir("-avanzado")
        tocar("Practicar")
        aparece("Práctica 1 de 5")
        tocar("Ver la clase")
        XCTAssertTrue(app.buttons["Empezar la clase"].waitForExistence(timeout: 20))
        tocar("Volver a practicar")
        for i in 1...5 {
            aparece("Práctica \(i) de 5")
            captura("03-practica-\(i)")
            if app.staticTexts["¿En qué se equivocó Estela?"].exists || app.otherElements["¿En qué se equivocó Estela?"].exists { tocar("correcta") }
            resolver()
            tocar("Seguir")
        }
        aparece("¡Buena práctica!")
        captura("03-practica-final")
        tocar("Otros 5 ejercicios")
        aparece("Práctica 1 de 5")
        tocar("Salir de la práctica")
        aparece("Tu progreso")
    }

    /// El examen de 10 preguntas: fallar una, salir a medias, volver y despegar.
    func testExamenAbreElSiguienteTema() {
        abrir("-clases-signos")
        tocar("Continuar")
        aparece("Listo para despegar")
        captura("20-examen-inicio")
        tocar("Empezar")

        aparece("Pregunta 1 de 10 · Resuelve")
        XCTAssertFalse(app.buttons["Comprobar"].isEnabled)
        captura("21-examen-01")
        tocar("9", veces: 3)
        tocar("Comprobar")
        aparece("No era esa")
        for texto in ["Tú contestaste", "La respuesta era", "¿Por qué?"] {
            XCTAssertTrue(app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS %@", texto)).firstMatch.exists, texto)
        }
        captura("21-examen-01-no-era-esa")
        tocar("Siguiente pregunta")

        for i in 2...10 {
            let numero = app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH 'Pregunta \(i) de 10'")).firstMatch
            XCTAssertTrue(numero.waitForExistence(timeout: 20))
            captura("2\(i < 10 ? "2" : "3")-examen-\(i < 10 ? "0" : "")\(i)")
            if app.buttons["razon-correcta"].exists {
                tocar("razon-correcta")
                tocar("correcta")
                captura("24-examen-razon")
                tocar("Comprobar")
            } else {
                if app.buttons["correcta"].exists, app.staticTexts["¿En qué se equivocó Estela?"].exists {
                    tocar("correcta")
                    captura("24-examen-arreglo")
                }
                resolver()
            }
            aparece("¡Luz encendida!")
            if i < 6 { captura("25-examen-0\(i)-luz") }
            // A la mitad se sale, y las luces siguen ahí.
            if i == 6 {
                tocar("Salir del examen")
                tocar("Hacer el examen")
                aparece("Sigue tu despegue")
                captura("26-examen-a-medias")
                tocar("Continuar")
            } else {
                tocar("Siguiente pregunta")
            }
        }
        // La que se falló vuelve al final.
        aparece("Falta 1 luz · Resuelve")
        captura("27-examen-vuelve")
        resolver()
        tocar("¡Despegar!")
        aparece("¡Despegue!")
        aparece("9 de 10 a la primera")
        captura("28-despegue")
        tocar("Ir a Fracciones y decimales")
        aparece("El mismo pedazo, escrito de dos formas.")
        captura("29-fracciones")
        app.navigationBars.buttons.firstMatch.tap()
        aparece("1 de 12 temas dominados · 11 clases")
    }

    /// El dibujo de las clases no sale al contestar, pero sí en el porqué.
    func testExamenDibujaElPorque() {
        abrir("-clases-signos", "-con-dibujo")
        tocar("Continuar")
        tocar("Empezar")
        var vistos = 0
        for i in 1...6 {
            pregunta(i)
            XCTAssertFalse(app.images["dibujo-del-porque"].exists)
            acertar()
            aparece("¡Luz encendida!")
            if app.images["dibujo-del-porque"].exists {
                vistos += 1
                captura("25-examen-dibujo-\(vistos)")
            }
            tocar("Siguiente pregunta")
        }
        XCTAssertGreaterThan(vistos, 0)
    }
}
