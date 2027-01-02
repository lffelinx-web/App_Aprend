# Axonauta: para continuar el proyecto

Lee esto antes de empezar. El repositorio es **público**: aquí no van correos, claves ni datos personales.

Para saber qué es la app y cómo se compila, lee `README.md`. Para escribir clases, lee `docs/ficha-de-contenido.md`.

## Trato

- Se habla en español de México, de tú, con palabras sencillas y mensajes cortos.
- En cambios grandes, primero va una idea o un boceto; se programa cuando se aprueba.
- Se dice con claridad qué se comprobó y qué no. Los dibujos se revisan de cerca, en las capturas.
- **Subir a TestFlight necesita permiso para cada versión.** No se crean pull requests si no se piden.

## Dónde va cada cosa

Cada versión tiene su rama: `version-0.11`, `version-0.12`… Trabaja en la que tenga el número más alto, a menos que se pida otra cosa: `main` solo tiene lo último que se envió a TestFlight. Lo que se corrige en una versión se pasa también a la siguiente.

| Versión | Estado |
|---|---|
| 0.10 | En TestFlight |
| 0.11 | En TestFlight (compilación 1041): Círculo, Fracciones y Signos mejor explicados, bienvenida y logo con Gis, iPhone SE |
| 0.12 | En TestFlight (compilación 1281): materias como biblioteca, con un libro que se levanta; el tema 12, *Datos y azar*, con sus 16 clases (`docs/datos-y-azar.md`), que completa 1.º; «Ir a inicio» al terminar una clase |
| Siguiente | Instrucciones que aún no dicen qué se pide: «Una puerta: sus diagonales dan 210 y 214 cm», «Una glorieta mide 100 m de lado a lado», «Helado en cono o vaso…», «Menús con 3 sopas…», «3 bolsas: cada una con 𝒙 dulces…», «Ahora resuélvelas…», «Esta sube más rápido…», «Copia A en B. Ahora es…» y las dos que dicen «Mira bien». Dibujos: en el camino, la palomita toca la primera letra de «Triángulos» y «Operaciones»; en los exámenes, los 47° del isósceles y los 17° de la bisectriz rozan las líneas. Cada versión pide su propio permiso para subirla |

Actualiza esta tabla cuando algo cambie.

## Lo que ya se decidió

- iPhone nativo en SwiftUI, sin cuenta, sin anuncios y sin internet. Cualquiera aprende por su cuenta, sin maestro.
- El examen de 10 preguntas es obligatorio para abrir el siguiente tema.
- Las clases que hagan falta: nada se da por sabido, ningún paso se salta y cada clase lleva una sola idea.
- El logo son las letras con la cabeza de Gis como planeta. La A no se usa sola como marca; el ícono de la app se queda.
- **Después de terminar 1.º, la prueba de Android:** una sola clase completa hecha de dos formas, nativa con el núcleo de Swift compartido y con Skip. Debe ir fluida en un Honor X6a, pesar menos de 40 MB y servir desde Android 13. También se piensa en Galaxy A06 y Redmi A5.
- Privacidad y términos irían en Ajustes. Todavía no se hacen.
- Las voces quedan para después.

## Lo que enseñaron las revisiones

- Si Gis anuncia algo, dice cuándo viene.
- Un ejercicio solo usa lo que enseñó su clase. El dato necesario va arriba; Gis solo da la pista.
- Cada instrucción se entiende sola. Se dice qué se busca y para qué.
- No uses ejemplos donde una regla equivocada también dé el resultado correcto.
- La duda de Estela es de esa clase, y Gis termina con la respuesta correcta.
- No va × junto a la 𝒙: se escribe 2(5) o «por 3».
- Un método o una palabra nueva se explica antes de usarse.

## Pruebas

- **Núcleo, sin Mac:** `swift test` (en Linux sirve la imagen `swift:6.1-noble` de Docker).
- **La interfaz solo se compila en GitHub Actions.** Las capturas quedan en la rama `capturas`.
- **Etiquetas en el título del commit:** `[skip ci]` no corre nada; `[recorrido]`, solo las pantallas generales; `[recorrido] [solo testNombre]`, una prueba; `[ver Fracciones Signos]`, las clases de esos temas; con `[chico]` corre en un iPhone SE.
- Sin etiqueta corre lo que cambió desde la última vuelta completa. Otra subida con pruebas en la misma rama cancela la anterior; para ver algo aparte, usa una rama temporal `revision-…`.
- **Publicar:** la rama de la versión pasa sus pruebas sin etiquetas y se revisan las capturas. Con permiso, se sube a `main` un commit vacío encima de ella, sin `[skip ci]` en el mensaje.
