// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "LongfellowZkp",
    platforms: [.macOS(.v15), .iOS(.v17), .watchOS(.v10)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "LongfellowZkp",
            targets: ["LongfellowZkp"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-collections.git", from: "1.7.3"),
        .package(url: "https://github.com/apple/swift-certificates.git", from: "1.19.0"),
        .package(url: "https://github.com/eu-digital-identity-wallet/SwiftCBOR.git", from: "0.7.0"),
		.package(url: "https://github.com/eu-digital-identity-wallet/eudi-lib-ios-iso18013-data-model.git", from: "1.0.0"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .binaryTarget(name: "MdocZK", path: "./MdocZK.xcframework"),
		.target(
			name: "CMdocZK",
			path: "Sources/CMdocZK",
			publicHeadersPath: "include"
		),
        .target(
            name: "LongfellowZkp",
            dependencies: [
                .target(name: "MdocZK"),
				.target(name: "CMdocZK"),
                .product(name: "X509", package: "swift-certificates"),
                "SwiftCBOR",
                .product(name: "OrderedCollections", package: "swift-collections"),
                .product(name: "MdocDataModel18013", package: "eudi-lib-ios-iso18013-data-model"),
            ],
            resources: [.process("Circuits")]
        ),
        .testTarget(
            name: "LongfellowZkpTests",
            dependencies: ["LongfellowZkp"],
            resources: [.process("Circuits")]
        ),
    ]
)
