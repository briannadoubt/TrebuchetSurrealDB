// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "TrebuchetSurrealDB",
    platforms: [
        .macOS(.v15),
        .iOS(.v17),
        .tvOS(.v17),
        .watchOS(.v10),
    ],
    products: [
        .library(
            name: "TrebuchetSurrealDB",
            targets: ["TrebuchetSurrealDB"]
        ),
    ],
    dependencies: [
        .package(path: "../Trebuchet"),
        .package(url: "https://github.com/briannadoubt/surrealdb-swift.git", from: "0.2.0"),
    ],
    targets: [
        .target(
            name: "TrebuchetSurrealDB",
            dependencies: [
                .product(name: "Trebuchet", package: "Trebuchet"),
                .product(name: "TrebuchetCloud", package: "Trebuchet"),
                .product(name: "SurrealDB", package: "surrealdb-swift"),
            ]
        ),
        .testTarget(
            name: "TrebuchetSurrealDBTests",
            dependencies: ["TrebuchetSurrealDB"]
        ),
    ]
)
