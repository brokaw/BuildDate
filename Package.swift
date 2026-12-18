// swift-tools-version: 5.6
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "BuildDatePluginPackage",
    products: [
        .plugin(
            name: "BuildDatePlugin",
            targets: ["BuildDatePlugin"]
        ),
    ],
    targets: [
        .plugin(
            name: "BuildDatePlugin",
            capability: .buildTool()
        ),
        .testTarget(
            name: "BuildDatePluginTests",
            plugins: [
                .plugin(name: "BuildDatePlugin")
            ]
        ),
    ]
)
