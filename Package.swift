// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "AoCUtilities",
    products: [
        .library(
            name: "AoCUtilities",
            targets: ["AoCUtilities"],
        ),
    ],
    targets: [
        .target(
            name: "AoCUtilities",
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
        .testTarget(
            name: "AoCUtilitiesTests",
            dependencies: ["AoCUtilities"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ],
)
