// swift-tools-version:5.3
// The swift-tools-version declares the minimum version of Swift required to build this package.
import PackageDescription

let package = Package(
    name: "KlarnaMobileSDK",
    products: [
        .library(
            name: "KlarnaMobileSDK",
            targets: ["KlarnaCore", "KlarnaCoreWebView", "KlarnaMobileSDK", "KlarnaPayments", "KlarnaWebViewHybrid", "KlarnaWebViewStandalone"]
        ),
        .library(
            name: "KlarnaNetworkPayment",
            targets: ["KlarnaCore", "KlarnaNetworkCore", "KlarnaNetworkPayment"]
        ),
        .library(
            name: "KlarnaNetworkPaymentButton",
            targets: ["KlarnaCore", "KlarnaNetworkCore", "KlarnaNetworkPaymentButton"]
        ),
        .library(
            name: "KlarnaNetworkPaymentButtonSwiftUI",
            targets: ["KlarnaCore", "KlarnaNetworkCore", "KlarnaNetworkPaymentButton", "KlarnaNetworkPaymentButtonSwiftUI"]
        ),
        .library(
            name: "KlarnaNetworkMessaging",
            targets: ["KlarnaCore", "KlarnaNetworkCore", "KlarnaNetworkMessaging"]
        ),
        .library(
            name: "KlarnaNetworkMessagingSwiftUI",
            targets: ["KlarnaCore", "KlarnaNetworkCore", "KlarnaNetworkMessaging", "KlarnaNetworkMessagingSwiftUI"]
        ),
        .library(
            name: "KlarnaNetworkIdentity",
            targets: ["KlarnaCore", "KlarnaNetworkCore", "KlarnaNetworkIdentity"]
        ),
        .library(
            name: "KlarnaNetworkIdentityButton",
            targets: ["KlarnaCore", "KlarnaNetworkCore", "KlarnaNetworkIdentityButton"]
        ),
        .library(
            name: "KlarnaNetworkIdentityButtonSwiftUI",
            targets: ["KlarnaCore", "KlarnaNetworkCore", "KlarnaNetworkIdentityButton", "KlarnaNetworkIdentityButtonSwiftUI"]
        ),
        .library(
            name: "KlarnaPayments",
            targets: ["KlarnaCore", "KlarnaCoreWebView", "KlarnaPayments"]
        ),
        .library(
            name: "KlarnaWebViewHybrid",
            targets: ["KlarnaCore", "KlarnaCoreWebView", "KlarnaWebViewHybrid"]
        ),
        .library(
            name: "KlarnaWebViewStandalone",
            targets: ["KlarnaCore", "KlarnaCoreWebView", "KlarnaWebViewStandalone"]
        )
    ],
    dependencies: [],
    targets: [
        .binaryTarget(
            name: "KlarnaCore",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaCore/2.19.2/KlarnaCore.xcframework.zip",
            checksum: "9c7bf90409b1ec12c8caa2f6b6490bb413d381eb086e9219a6ead2a9fbe1e763"
        ),
        .binaryTarget(
            name: "KlarnaCoreWebView",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaCoreWebView/2.19.2/KlarnaCoreWebView.xcframework.zip",
            checksum: "528801473da771745d54e82ba38fc7ff0d2636e84082adb9a098e58fd30f15f5"
        ),
        .binaryTarget(
            name: "KlarnaMobileSDK",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaMobileSDK/2.19.2/KlarnaMobileSDK.xcframework.zip",
            checksum: "904b722bdc17a0793092bf97b4a71b0b72f4798efbec4ef7fa70ea6cf77ecb08"
        ),
        .binaryTarget(
            name: "KlarnaNetworkCore",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkCore/2.19.2/KlarnaNetworkCore.xcframework.zip",
            checksum: "36ef7b13143cc43234562d81b05538c714c95c46a3a90b1e2ce939cb775efe60"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPayment",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPayment/2.19.2/KlarnaNetworkPayment.xcframework.zip",
            checksum: "557e52b2570ca97acba948b05df453292231ba4caf193ac6b79dd3db73090c62"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPaymentButton",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPaymentButton/2.19.2/KlarnaNetworkPaymentButton.xcframework.zip",
            checksum: "ef907493a719df613ef510430b96920aa365e940d2508d2b7432de86873c73af"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPaymentButtonSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPaymentButtonSwiftUI/2.19.2/KlarnaNetworkPaymentButtonSwiftUI.xcframework.zip",
            checksum: "44982121afa5e98084ed0a265d18dbc220ee0350ff8eaa30e5ec72971b193e9e"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentity",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentity/2.19.2/KlarnaNetworkIdentity.xcframework.zip",
            checksum: "183f56de9488bdb9a5e8d84feaa3d8d63f226a3215f3c35e196f8ac81c3f631f"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentityButton",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentityButton/2.19.2/KlarnaNetworkIdentityButton.xcframework.zip",
            checksum: "568475c2ddd2b07999521fe8fbea9ef80c5e3df9943ab9ce983985d1d8b65cd3"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentityButtonSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentityButtonSwiftUI/2.19.2/KlarnaNetworkIdentityButtonSwiftUI.xcframework.zip",
            checksum: "9652d704d8f09c828425828fd638d9cb866bd78a0018255d6c61824af8cea2c1"
        ),
        .binaryTarget(
            name: "KlarnaNetworkMessaging",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkMessaging/2.19.2/KlarnaNetworkMessaging.xcframework.zip",
            checksum: "ed147273b18f0d0f1e75e5be6406dc76a9921394e1b91d59d98f70a2a4f80cdb"
        ),
        .binaryTarget(
            name: "KlarnaNetworkMessagingSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkMessagingSwiftUI/2.19.2/KlarnaNetworkMessagingSwiftUI.xcframework.zip",
            checksum: "45f0fa3f2ad80ac9e0c34e746f508e9d1a80a88a71459c196f6eb073efafda73"
        ),
        .binaryTarget(
            name: "KlarnaPayments",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaPayments/2.19.2/KlarnaPayments.xcframework.zip",
            checksum: "39352758fd9401884ecddca09e4f74f8119a5179e19f7e3c9b50c12fbb2f88ce"
        ),
        .binaryTarget(
            name: "KlarnaWebViewHybrid",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaWebViewHybrid/2.19.2/KlarnaWebViewHybrid.xcframework.zip",
            checksum: "19e40f7957a86888929b1fcdf6b5449ac58c1a98c5e9434d32297636a21d8485"
        ),
        .binaryTarget(
            name: "KlarnaWebViewStandalone",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaWebViewStandalone/2.19.2/KlarnaWebViewStandalone.xcframework.zip",
            checksum: "6d7468285b996e71bc9a30b00dcf906ad75ffd33d155333b4cb9e916ab8b9c6e"
        )
    ]
)
