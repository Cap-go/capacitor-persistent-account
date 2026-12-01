// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorPersistentAccount",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorPersistentAccount",
            targets: ["CapacitorPersistentAccountPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorPersistentAccountPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorPersistentAccountPlugin"),
        .testTarget(
            name: "CapacitorPersistentAccountPluginTests",
            dependencies: ["CapacitorPersistentAccountPlugin"],
            path: "ios/Tests/CapacitorPersistentAccountPluginTests")
    ]
)
