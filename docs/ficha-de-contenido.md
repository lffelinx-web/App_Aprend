# Ficha de contenido

Todos los temas llenan estos mismos espacios. Si algo no cabe, se simplifica el contenido, no la pantalla. `Tests/ContenidoTests.swift` revisa los límites en cada subida.

## Reglas

1. **Un tema, un experimento.** El mismo objeto acompaña desde la primera misión hasta el examen.
2. **Primero ver, luego la regla.** La fórmula aparece después de haberla visto funcionar.
3. **Cada error tiene su repaso.** Todo ejercicio apunta a la misión de *Descubre* que explica esa idea.

## Espacios

| Pantalla | Qué se escribe | Límite (letras) |
|---|---|---|
| Portada | Nombre y para qué sirve | 28 y 80 |
| Experimento | Un objeto que se mueve | Máximo 3 controles |
| Todas las misiones | Título, tarea y porqué | 25, 100 y 130 |
| Descubre (3) | Pregunta y 3 opciones | 120 y 30 |
| Descubre (3) | Idea para el cuaderno, con un ejemplo | 50 |
| Practica (3) | Pista si se equivoca | 75 |
| Reto (1) | Una situación real como tarea | 160 |
| Examen: Arma | Meta con números al azar | 45 |
| Examen: Detecta | 3 pasos, uno con el primer error. Al menos 3 variantes | 45 por paso |
| Examen: Explica | Una confusión común y 3 respuestas. Al menos 3 variantes | 90 y 85 |

El segundo ejercicio de *Arma* debe ser más difícil que el primero.

## Clases con Gis

Una clase sustituye a una misión de *Descubre*. Se escribe como datos (`Leccion`), incluidos los dibujos del pizarrón, y la revisa `Tests/LeccionTests.swift`.

| Parte | Qué lleva | Límite (letras) |
|---|---|---|
| Portada | Saludo de Gis y qué se va a aprender | 70 y 80 |
| Pizarrón | Un problema real, contarlo juntos, el nombre y la regla, un toque, la confusión de Vale y su aclaración | 90 por subtítulo; dibujo de 6.5 segundos como máximo |
| Ejercicios (5) | De más a menos ayuda: con marca, sin marca y solo con números | Instrucción 45; mensajes de Gis 75 |
| Apunte | Un dibujo, las ideas y el error común | 50 por idea |

Gis habla corto, no dice «mal» sino «casi», y siempre señala qué paso revisar.
