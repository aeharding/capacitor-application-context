// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorApplicationContext",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorApplicationContext",
            targets: ["ApplicationContextPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "ApplicationContextPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/ApplicationContextPlugin"),
        .testTarget(
            name: "ApplicationContextPluginTests",
            dependencies: ["ApplicationContextPlugin"],
            path: "ios/Tests/ApplicationContextPluginTests")
    ]
)