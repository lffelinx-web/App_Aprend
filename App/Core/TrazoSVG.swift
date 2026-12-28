import Foundation

/// Lee trazos SVG sencillos (M L H V Q C Z, absolutos o relativos) para dibujar las escenas.
enum TrazoSVG {
    enum Paso: Equatable {
        case mover(Double, Double)
        case linea(Double, Double)
        case cuadratica(Double, Double, Double, Double)
        case cubica(Double, Double, Double, Double, Double, Double)
        case cerrar
    }

    static func leer(_ trazo: String) -> [Paso] {
        var pasos: [Paso] = [], x = 0.0, y = 0.0, inicioX = 0.0, inicioY = 0.0
        for (letra, n) in comandos(trazo) {
            let relativo = letra.isLowercase
            let porVuelta = ["m": 2, "l": 2, "h": 1, "v": 1, "q": 4, "c": 6][letra.lowercased()] ?? 0
            if porVuelta == 0 {
                pasos.append(.cerrar)
                (x, y) = (inicioX, inicioY)
                continue
            }
            for i in stride(from: 0, to: n.count - porVuelta + 1, by: porVuelta) {
                let ox = relativo ? x : 0, oy = relativo ? y : 0
                let p = Array(n[i..<(i + porVuelta)])
                switch letra.lowercased() {
                case "m":
                    (x, y) = (ox + p[0], oy + p[1])
                    if i == 0 {
                        (inicioX, inicioY) = (x, y)
                        pasos.append(.mover(x, y))
                    } else {
                        pasos.append(.linea(x, y))
                    }
                case "l":
                    (x, y) = (ox + p[0], oy + p[1])
                    pasos.append(.linea(x, y))
                case "h":
                    x = ox + p[0]
                    pasos.append(.linea(x, y))
                case "v":
                    y = oy + p[0]
                    pasos.append(.linea(x, y))
                case "q":
                    pasos.append(.cuadratica(ox + p[0], oy + p[1], ox + p[2], oy + p[3]))
                    (x, y) = (ox + p[2], oy + p[3])
                default:
                    pasos.append(.cubica(ox + p[0], oy + p[1], ox + p[2], oy + p[3], ox + p[4], oy + p[5]))
                    (x, y) = (ox + p[4], oy + p[5])
                }
            }
        }
        return pasos
    }

    private static func comandos(_ trazo: String) -> [(Character, [Double])] {
        var salida: [(Character, [Double])] = [], numero = ""
        func soltar() {
            if let valor = Double(numero), !salida.isEmpty { salida[salida.count - 1].1.append(valor) }
            numero = ""
        }
        for c in trazo {
            if c.isLetter {
                soltar()
                salida.append((c, []))
            } else if c == "-" || (c == "." && numero.contains(".")) {
                soltar()
                numero = String(c)
            } else if c.isNumber || c == "." {
                numero.append(c)
            } else {
                soltar()
            }
        }
        soltar()
        return salida
    }
}
