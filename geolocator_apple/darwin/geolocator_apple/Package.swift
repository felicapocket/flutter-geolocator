// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "geolocator_apple",
    platforms: [
        .iOS("11.0"),
        .macOS("10.11")
    ],
    products: [
        .library(name: "geolocator-apple", targets: ["geolocator_apple"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "geolocator_apple",
            dependencies: [],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ],
            publicHeadersPath: "include/geolocator_apple",
            cSettings: [
                .headerSearchPath("include/geolocator_apple"),
                // None of the apps request always-on location: none of them declare
                // NSLocationAlwaysAndWhenInUseUsageDescription or the location background mode.
                // Without this the plugin still compiles in requestAlwaysAuthorization, and App
                // Store Connect reports ITMS-90683 for the missing purpose string. The CocoaPods
                // setup defined the same macro from the Podfile post_install hook, which Swift
                // Package Manager has no equivalent for, hence this fork.
                .define("BYPASS_PERMISSION_LOCATION_ALWAYS", to: "1")
            ]
        )
    ]
)
