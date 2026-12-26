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
        .library(name: "Docker Engine", targets: ["Docker Engine"]),
    ],
    traits: [
        .trait(name: "Release", description: "Docker Release: the registry and engine contracts of release's server release, answered by Docker on this machine"),
        .trait(name: "Generator", description: "Docker Generator: writes Sources/Docker.Engine/Generated from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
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
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON", "Stream"]),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros", "IETF_RFC_3339", "IETF_RFC_3986"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Macros"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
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
        .target(
            name: "Docker Engine Types",
            dependencies: [
                .target(name: "Docker"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Docker Engine",
            dependencies: [
                .target(name: "Docker Engine Types"),
                .target(name: "Docker"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "HTTP Router Stream", package: "http-router"),
            ],
            path: "Sources/Docker.Engine"
        ),
        .executableTarget(
            name: "Docker Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Docker Engine Tests",
            dependencies: [
                .target(name: "Docker Engine"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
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
