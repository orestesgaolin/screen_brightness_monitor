// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "screen_brightness_monitor",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(
            name: "screen-brightness-monitor",
            type: .dynamic,
            targets: [
                "screen_brightness_monitor",
                "screen_brightness_monitor_objc",
            ]
        )
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "screen_brightness_monitor",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ]
        ),
        .target(
            name: "screen_brightness_monitor_objc",
            dependencies: [
                "screen_brightness_monitor"
            ],
            publicHeadersPath: "include"
        ),
    ]
)
