// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ReusableUI",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "ReusableUI",
            targets: ["ReusableUI"]
        )
    ],
    targets: [
        .target(
            name: "ReusableUI",
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "ReusableUITests",
            dependencies: ["ReusableUI"]
        )
    ]
)
