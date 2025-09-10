// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "swiftgraphqlx-starter",
    platforms: [.macOS(.v12)],
    products: [
        .executable(name: "Server", targets: ["Server"]),
        .executable(name: "Client", targets: ["Client"]),
        .executable(name: "Codegen", targets: ["Codegen"]),
    ],
    dependencies: [
        .package(url: "https://github.com/vapor/vapor.git", from: "4.76.0"),
        .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.2.3")
    ],
    targets: [
        .executableTarget(name: "Server", dependencies: [
            .product(name: "Vapor", package: "vapor"),
            "Runtime", "Parser", "Codegen"
        ], path: "Sources/Server"),
        .executableTarget(name: "Client", dependencies: ["Runtime"], path: "Sources/Client"),
        .executableTarget(name: "Codegen", dependencies: [
            .product(name: "ArgumentParser", package: "swift-argument-parser"),
            "Parser", "Runtime"
        ], path: "Sources/Codegen"),
        .target(name: "Parser", dependencies: [], path: "Sources/Parser"),
        .target(name: "Runtime", dependencies: [], path: "Sources/Runtime"),
        .testTarget(name: "ServerTests", dependencies: ["Server", "Parser", "Runtime"], path: "Tests/ServerTests"),
        .testTarget(name: "ClientTests", dependencies: ["Client", "Runtime"], path: "Tests/ClientTests"),
        .testTarget(name: "CodegenTests", dependencies: ["Codegen", "Parser"], path: "Tests/CodegenTests"),
    ]
)
