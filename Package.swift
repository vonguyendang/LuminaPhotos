// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "LuminaPhotos",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "LuminaPhotos", targets: ["LuminaPhotos"])
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-protobuf.git", from: "1.25.0"),
        .package(url: "https://github.com/kishikawakatsumi/KeychainAccess.git", from: "4.2.2"),
    ],
    targets: [
        .executableTarget(
            name: "LuminaPhotos",
            dependencies: [
                .product(name: "SwiftProtobuf", package: "swift-protobuf"),
                .product(name: "KeychainAccess", package: "KeychainAccess"),
            ],
            path: "LuminaPhotos",
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "LuminaPhotosTests",
            dependencies: ["LuminaPhotos"],
            path: "Tests"
        )
    ]
)
