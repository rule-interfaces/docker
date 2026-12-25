// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "docker",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Docker", targets: ["Docker"]),
        .library(name: "Docker Release", targets: ["Docker Release"]),
    ],
    traits: [
        .trait(name: "Release", description: "Docker Release: the registry and engine contracts of release's server release, answered by Docker on this machine")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/process", branch: "main", traits: ["Interface"]),
        .package(url: "https://github.com/rule-codes/path", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/environment", branch: "main"),
        .package(url: "https://github.com/rule-codes/oci-distribution", branch: "main"),
        .package(url: "https://github.com/rule-codes/oci-image", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/release",
            branch: "main",
            traits: [.trait(name: "Server", condition: .when(traits: ["Release"]))]
        ),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
    ],
    targets: [
        .target(
            name: "Docker",
            dependencies: [
                .product(name: "Interface", package: "interface"),
                .product(name: "Process", package: "process"),
                .product(name: "Process Interface", package: "process"),
                .product(name: "Path", package: "path"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Environment", package: "environment"),
                .product(name: "OCI Distribution", package: "oci-distribution"),
                .product(name: "OCI Image", package: "oci-image"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .target(
            name: "Docker Release",
            dependencies: [
                .target(name: "Docker"),
                .product(name: "Release Server", package: "release", condition: .when(traits: ["Release"])),
            ]
        ),
        .testTarget(
            name: "Docker Tests",
            dependencies: [
                .target(name: "Docker")
            ]
        ),
        .testTarget(
            name: "Docker Release Tests",
            dependencies: [
                .target(name: "Docker"),
                .target(name: "Docker Release"),
                .product(name: "Release Server", package: "release", condition: .when(traits: ["Release"])),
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
