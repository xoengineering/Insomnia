// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "Insomnia",
    platforms: [
        .macOS(.v15)
    ],
    targets: [
        .target(
            name: "InsomniaCore",
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency")
            ],
        ),
        .executableTarget(
            name: "Insomnia",
            dependencies: ["InsomniaCore"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency")
            ],
        ),
        .testTarget(
            name: "InsomniaCoreTests",
            dependencies: ["InsomniaCore"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency")
            ],
        ),
    ]
)
