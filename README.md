# Aprend

App para iPhone que enseña matemáticas de secundaria experimentando. En lugar de empezar por la fórmula, quien aprende **predice** qué va a pasar, lo **comprueba** moviendo un experimento y después lee **por qué**.

Está hecha en SwiftUI, sin dependencias externas. Funciona sin conexión, no pide cuenta y guarda el avance solo en el teléfono.

## Cómo funciona

- **Camino:** 12 temas por grado (1.º, 2.º y 3.º), basados en el Programa Sintético de la Fase 6 de la SEP (Plan 2022).
- **Tema:** un solo experimento y 7 misiones: 3 para descubrir, 3 para practicar y 1 reto de la vida real.
- **Clase con Gis:** Gis, un ajolote, enseña en un pizarrón animado con subtítulos antes de pedir nada. Después hay 5 ejercicios con cada vez menos ayuda y un apunte para el cuaderno. Es el nuevo formato para enseñar; por ahora lo tiene la primera misión de Números con signo.
- **Examen obligatorio:** abre el siguiente tema. No tiene reloj ni calificación: se reparan tres piezas con dos aciertos seguidos cada una. *Arma* (lograr un resultado), *Detecta* (encontrar el primer error) y *Explica* (ayudar a alguien confundido).
- **Cuaderno:** guarda las ideas descubiertas y señala cuáles conviene repasar.

| Tema | Experimento | Estado |
|---|---|---|
| 1.º · 1. Números con signo | Un elevador con globos y pesas | Listo |
| 1.º · 2. Fracciones y decimales | Una jarra de 1 litro que se parte y se llena | Listo |
| Los otros 34 | | En preparación |

## Estructura

| Carpeta | Contenido |
|---|---|
| `App/Core` | Contenido, exámenes y progreso. Swift puro, sin interfaz |
| `App/Core/Temas` | Un archivo por tema |
| `App/UI` | Pantallas en SwiftUI |
| `App/UI/Escenas` | El dibujo de cada experimento |
| `Tests` | Revisa que el contenido cumpla la ficha y que todo ejercicio tenga solución |
| `UITests` | Recorre la app y toma capturas |

Para agregar un tema: escribir su archivo en `App/Core/Temas` siguiendo la [ficha de contenido](docs/ficha-de-contenido.md), agregarlo a `Temario.construidos`, dibujar su escena y conectarla en `EscenaAnimada`.

## Compilación

El proyecto se genera con XcodeGen y se compila en GitHub Actions sobre macOS, sin necesidad de una Mac propia. Cada subida corre las pruebas y deja un IPA sin firmar. Las pantallas de la última versión se ven en la [rama `capturas`](../../tree/capturas).

En una Mac: `brew install xcodegen && xcodegen generate && open Aprend.xcodeproj`. El núcleo también se prueba sin Xcode con `swift test`.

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

Tipografías Fredoka, Lexend y Gochi Hand, con licencia SIL Open Font License (`App/Resources/Fuentes`).
