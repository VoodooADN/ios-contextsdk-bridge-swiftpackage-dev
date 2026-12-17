// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: Constants.bridgeName,
    platforms: [.iOS("14.0")],
    products: [
        .library(
            name: Constants.bridgeName,
            targets: [Constants.bridgeTargetName]
        )
    ],
    targets: [
        // ADNContextSDKBridge links ContextSDKVoodoo, and a binary target cannot
        // declare a dependency: this target brings both into the app.
        .target(
            name: Constants.bridgeTargetName,
            dependencies: [
                .target(name: Constants.bridgeName),
                .target(name: Constants.contextSDKName)
            ],
            path: "Sources/\(Constants.bridgeTargetName)"
        ),
        .binaryTarget(
            name: Constants.bridgeName,
            url: Constants.bridgeURL,
            checksum: Constants.bridgeChecksum
        ),
        .binaryTarget(
            name: Constants.contextSDKName,
            url: Constants.contextSDKURL,
            checksum: Constants.contextSDKChecksum
        )
    ]
)

enum Constants {
    static var bridgeName: String { "ADNContextSDKBridge" }
    static var bridgeTargetName: String { "ADNContextSDKBridgeTarget" }
    static var bridgeURL: String { "https://framework.voodoo-adn-dev.com/adncontextsdkbridge/ios/1.8.0-spm2/ADNContextSDKBridge.zip" }
    static var bridgeChecksum: String { "501c8a92edb8ddf7f28ae616846547877a243eb5f740bfbe4eecdad71d1ee913" }
    static var contextSDKName: String { "ContextSDKVoodoo" }
    static var contextSDKURL: String { "https://framework.voodoo-adn.com/contextsdk/ios/5.17.0/ContextSDKVoodoo.zip" }
    static var contextSDKChecksum: String { "8bbf9c153932dc0eeac5e5917825174a6fff9e657c7afeea152f0e8013520f1e" }
}
