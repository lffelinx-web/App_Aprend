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

extension String {
    var llevaFraccion: Bool { contains(#/\d\/\d/#) }
    /// Un entero y su fracción no se separan: «2 1/4».
    var mixtosUnidos: String { replacing(#/(\d) (\d+\/\d+)/#) { "\($0.1)\u{A0}\($0.2)" } }
}
