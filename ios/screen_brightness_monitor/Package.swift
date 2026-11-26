// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "screen_brightness_monitor",
    platforms: [
        .iOS("13.0"),
    ],
    products: [
        .library(
            name: "screen-brightness-monitor",
            targets: ["screen_brightness_monitor", "screen_brightness_monitor_objc"]
        )
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        // The Swift module name is part of the Objective-C runtime names the
        // generated Dart bindings look up, so it must stay "screen_brightness_monitor".
        .target(
            name: "screen_brightness_monitor",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ]
        ),
        // SwiftPM does not mix Swift and Objective-C in one target, so the
        // swiftgen block trampolines build as a separate target.
        .target(
            name: "screen_brightness_monitor_objc",
            dependencies: ["screen_brightness_monitor"]
        ),
    ]
)
