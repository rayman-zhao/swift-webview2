// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "swift-webview2",
    products: [
        .library(name: "WebView2Core", type: .static, targets: ["WebView2Core"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rayman-zhao/swift-cwinrt", branch: "main"),
        .package(url: "https://github.com/rayman-zhao/swift-windowsfoundation", branch: "main"),
        .package(url: "https://github.com/rayman-zhao/swift-uwp", branch: "main"),
    ],
    targets: [
        .target(
            name: "WebView2Core",
            dependencies: [
                .product(name: "CWinRT", package: "swift-cwinrt"),
                .product(name: "WindowsFoundation", package: "swift-windowsfoundation"),
                .product(name: "UWP", package: "swift-uwp"),
            ],
            resources: [
                // One folder per architecture: both DLLs have the same name.
                .copy("nuget/bin/x64"),
                .copy("nuget/bin/arm64"),
            ]
        ),
    ]
)
