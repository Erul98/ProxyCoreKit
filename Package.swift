// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "ProxyCoreKit",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "ProxyCoreKit",
            targets: ["ProxyCoreKit"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "ProxyCoreKit",
            path: "ProxyCoreKit.xcframework"
        )
    ]
)
