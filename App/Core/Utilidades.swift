import Foundation

/// Número con signo menos tipográfico: -3 → −3
func num(_ x: Int) -> String { x < 0 ? "−\(-x)" : "\(x)" }

/// 1 pesa, 2 pesas
func plural(_ cantidad: Int, _ palabra: String) -> String {
    "\(cantidad) \(palabra)\(cantidad == 1 ? "" : "s")"
}

/// Decimal exacto si termina en 3 cifras o menos; si no, lo corta y pone puntos: 1/3 → 0.333…
func decimal(_ x: Double) -> String {
    if x < 0 { return "−" + decimal(-x) }
    let miles = Int((x * 1000).rounded())
    let exacto = abs(x * 1000 - Double(miles)) < 1e-9
    let cortado = exacto ? miles : Int((x * 1000).rounded(.down))
    let entero = cortado / 1000
    var cifras = String(cortado % 1000 + 1000).dropFirst()
    guard exacto else { return "\(entero).\(cifras)…" }
    while cifras.last == "0" { cifras = cifras.dropLast() }
    return cifras.isEmpty ? "\(entero)" : "\(entero).\(cifras)"
}

func igual(_ a: Double, _ b: Double) -> Bool { abs(a - b) < 1e-9 }

/// Crea un ejercicio al azar que no sea de la misma clase que el anterior.
func otroDistinto<T>(_ creadores: [() -> T], de anterior: String?, clase: (T) -> String) -> T {
    var ejercicio: T
    repeat { ejercicio = creadores.randomElement()!() } while clase(ejercicio) == anterior
    return ejercicio
}
