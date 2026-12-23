//
//  Package.swift
//  precice-gui-prototype
//
//  Created by Orlando Ackermann on 23.12.26.
//


// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "precice-gui-prototype",
    platforms: [
        .macOS(.v14)
    ],
    dependencies: [
        .package(url: "https://github.com/codelynx/SwiftOpenUI.git", branch: "main")
    ],
    targets: [
        .executableTarget(
            name: "precice-gui-prototype-app",
            dependencies: [
                .product(
                    name: "SwiftOpenUI",
                    package: "SwiftOpenUI",
                    condition: .when(platforms: [.linux])
                )
            ],
            path: "precice-gui-prototype-app",
            exclude: [
                "Assets.xcassets",
                "PreCICE_logo.svg",
                "precice-logo-v2.icon",
                "precice-logo-v3.icon",
                "Modules/CaseGenerate/Services/CLI"
            ]
        )
    ]
)