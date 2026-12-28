// swift-tools-version:5.9
// Solo para probar el núcleo sin Xcode: `swift test`. La app se genera con XcodeGen (project.yml).
import PackageDescription

let package = Package(
    name: "Aprend",
    targets: [
        .target(name: "Aprend", path: "App/Core"),
        .testTarget(name: "AprendTests", dependencies: ["Aprend"], path: "Tests"),
    ]
)
