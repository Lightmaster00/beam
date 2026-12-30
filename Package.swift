// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "Beam",
    platforms: [.macOS("14.4")],
    targets: [
        .executableTarget(
            name: "Beam",
            path: "Sources/Beam",
            linkerSettings: [
                .linkedFramework("CoreAudio"),
                .linkedFramework("AudioToolbox"),
                .linkedFramework("ServiceManagement"),
            ]
        ),
        .testTarget(
            name: "BeamTests",
            dependencies: ["Beam"],
            path: "Tests/BeamTests"
        ),
    ]
)
