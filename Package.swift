// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "KhaledSL",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "KhaledSL",
            targets: ["KhaledSL"]
        )
    ],
    targets: [
        .target(
            name: "KhaledSL"
        )
    ]
)
