// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "loader-vocabulary",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "Loader Vocabulary",
            targets: ["Loader Vocabulary"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/string",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ownership",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ascii",
            branch: "main"
        ),

    ],
    targets: [
        .target(
            name: "Loader Vocabulary",
            dependencies: [
                .product(name: "Standard Library Extensions Span", package: "standard-library-extensions"),
                .product(name: "String", package: "string"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "ASCII", package: "ascii"),

            ],
            path: "Sources/Loader Vocabulary"
        ),
        .testTarget(
            name: "Loader Vocabulary Tests",
            dependencies: [
                .target(name: "Loader Vocabulary")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
