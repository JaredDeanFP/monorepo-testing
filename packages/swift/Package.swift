// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SwiftCalculator",
    platforms: [
        .macOS(.v13),
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "SwiftCalculator",
            targets: ["SwiftCalculator"]
        ),
    ],
    targets: [
        .target(
            name: "SwiftCalculator",
            dependencies: [],
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "SwiftCalculatorTests",
            dependencies: ["SwiftCalculator"]
        ),
    ]
)
