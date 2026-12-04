// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ward",
    platforms: [.macOS(.v13)],
    products: [
        .executable(name: "ward", targets: ["ward"]),
        .library(name: "WardCore", targets: ["WardCore"]),
    ],
    dependencies: [
        // Apple-maintained only. Keep swift-syntax pinned to the toolchain's minor version.
        .package(url: "https://github.com/swiftlang/swift-syntax.git", .upToNextMinor(from: "604.0.0")),
        .package(url: "https://github.com/apple/swift-argument-parser.git", .upToNextMinor(from: "1.8.2")),
    ],
    targets: [
        .target(name: "WardCore"),
        .target(
            name: "WardSyntax",
            dependencies: [
                "WardCore",
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftParser", package: "swift-syntax"),
            ]
        ),
        .target(name: "WardRules", dependencies: ["WardCore", "WardSyntax"]),
        .target(name: "WardReport", dependencies: ["WardCore"]),
        .executableTarget(
            name: "ward",
            dependencies: [
                "WardCore", "WardSyntax", "WardRules", "WardReport",
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ]
        ),
        .testTarget(
            name: "WardTests",
            dependencies: ["WardCore", "WardSyntax", "WardRules", "WardReport"]
        ),
    ]
)
