# Axonauta

App para iPhone que enseña matemáticas de secundaria experimentando. En lugar de empezar por la fórmula, cada clase parte de un problema real, lo dibuja en el pizarrón y deja que quien aprende lo **toque y lo resuelva**.

Está hecha en SwiftUI, sin dependencias externas. Funciona sin conexión, no pide cuenta y guarda el avance solo en el teléfono.

## Cómo funciona

- **Inicio:** seguir donde se quedó, practicar ejercicios mezclados, jugar con los experimentos y repasar lo que costó trabajo.
- **Materias:** Matemáticas de los tres grados. Física y Química vienen después.
- **Camino:** 12 temas por grado (1.º, 2.º y 3.º), basados en el Programa Sintético de la Fase 6 de la SEP (Plan 2022).
- **Tema:** un solo experimento y de 8 a 17 clases con Gis, un ajolote que enseña en un pizarrón animado. Primero se dibuja cada idea y, cuando termina, Gis la explica.
- **Clase:** primero enseña, después vienen 5 ejercicios que se resuelven tocando el dibujo, con cada vez menos ayuda, y al final queda un apunte.
- **Examen obligatorio:** abre el siguiente tema. No tiene reloj ni calificación: son 10 preguntas y cada acierto enciende una luz; lo que se falla vuelve al final con otros números. *Resuelve* (cuentas sin dibujo), *Úsalo* (situaciones reales) y *Ayuda a Estela* (encontrar su error o decir si tiene razón).
- **Cuaderno:** una libreta que se escribe sola con cada clase terminada: índice, páginas que se pasan con el dedo y buscador. También señala qué clases conviene repasar.

| Tema | Experimento | Estado |
|---|---|---|
| 1.º · 1. Números con signo | Un elevador con globos y pesas | Listo |
| 1.º · 2. Fracciones y decimales | Una jarra de 1 litro que se parte y se llena | Listo |
| 1.º · 3. Operaciones y jerarquía | Una panadería con conchas sueltas y charolas | Listo |
| 1.º · 4. Sucesiones | Mesas de fiesta que se juntan en fila | Listo |
| 1.º · 5. Del español al álgebra | Cajas que guardan un número y fichas sueltas | Listo |
| 1.º · 6. Ecuaciones lineales | Una balanza con cajas y fichas | Listo |
| 1.º · 7. Proporciones y porcentajes | Una barra doble para precios y ofertas | Listo |
| 1.º · 8. Gráficas y rectas | Una cubeta que se llena y dibuja su recta | Listo |
| 1.º · 9. Ángulos y trazos | Un acordeón que se abre, y una hoja para trazar con compás y regla | Listo |
| 1.º · 10. Triángulos y cuadriláteros | Palitos unidos por las puntas, y la hoja para trazar | Listo |
| 1.º · 11. Círculo, perímetro y área | Un patio con losetas y listón, y una rueda que se jala | Listo |
| Los otros 25 | | En preparación |

## Estructura

| Carpeta | Contenido |
|---|---|
| `App/Core` | Contenido, exámenes y progreso. Swift puro, sin interfaz |
| `App/Core/Temas` | Los temas y sus clases, como datos |
| `App/Core/Partida.swift` | Las reglas de cada tipo de ejercicio |
| `App/UI` | Pantallas en SwiftUI |
| `App/UI/Escenas` | El dibujo de cada experimento, las rocas del camino y los íconos |
| `Tests` | Revisa que el contenido cumpla la ficha y que todo ejercicio tenga solución |
| `UITests` | Recorre la app y toma capturas |

Para agregar un tema: escribir su archivo y sus clases en `App/Core/Temas` siguiendo la [ficha de contenido](docs/ficha-de-contenido.md), agregarlo a `Temario.construidos`, dibujar su escena y conectarla en `EscenaAnimada`.

## Compilación

El proyecto se genera con XcodeGen y se compila en GitHub Actions sobre macOS, sin necesidad de una Mac propia. Cada subida corre las pruebas y deja un IPA sin firmar. Las ramas de trabajo recorren además, en pantalla, las clases y los exámenes que cambiaron desde la última vuelta completa; si cambia una pieza que usan todas, como el pizarrón, se recorren todas (lo decide `.github/plan.py`). Un cambio pasa a `main` cuando su rama ya terminó bien: si es exactamente la misma app, ahí solo se firma y se envía a TestFlight. Para pedir la vuelta completa: *Actions › Compilar Axonauta › Run workflow*. Las pantallas de la última versión se ven en la [rama `capturas`](../../tree/capturas).

El proyecto, el identificador y el repositorio conservan el nombre interno `Aprend`. En una Mac: `brew install xcodegen && xcodegen generate && open Aprend.xcodeproj`. El núcleo también se prueba sin Xcode con `swift test`.

### TestFlight

Al subir a `main`, la app se firma y se envía a TestFlight si existen estos secrets en *Settings › Secrets and variables › Actions*:

| Secret | Qué es |
|---|---|
| `ASC_KEY_ID` | Id. de la clave de App Store Connect |
| `ASC_ISSUER_ID` | Issuer ID |
| `ASC_KEY_P8` | Contenido completo del archivo `.p8` |
| `APPLE_TEAM_ID` | Id. del equipo de desarrollo |

Antes de la primera subida, la app debe existir en App Store Connect con el identificador `com.lfaz.aprend.ios`. El certificado se guarda cifrado en la rama `certificados`.

## Créditos

El nombre de la app usa letras de Figtree convertidas en trazos (licencia SIL Open Font License).

Tipografías Fredoka, Lexend y Playpen Sans (recortada, con un 5 y un 6 más claros), las tres con los signos ∠ y △ agregados y los puntos del ÷ más separados, con licencia SIL Open Font License (`App/Resources/Fuentes`).
