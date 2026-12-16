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
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaCore/2.19.0/KlarnaCore.xcframework.zip",
            checksum: "c435169763fa57aa3acb2a3fb87c4dadc30ba64ff885ab326de82b22529ba262"
        ),
        .binaryTarget(
            name: "KlarnaCoreWebView",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaCoreWebView/2.19.0/KlarnaCoreWebView.xcframework.zip",
            checksum: "09fe300381abd30b8e6f8c8ba4dfe4a9ab92669a85fe4573fd27c6fde69c9dfe"
        ),
        .binaryTarget(
            name: "KlarnaMobileSDK",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaMobileSDK/2.19.0/KlarnaMobileSDK.xcframework.zip",
            checksum: "7f96787d9f9db0216975508c7778041bb2d1b51a7c33c64b2dfaa6dbdd5278a8"
        ),
        .binaryTarget(
            name: "KlarnaNetworkCore",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkCore/2.19.0/KlarnaNetworkCore.xcframework.zip",
            checksum: "1ee1a115706ba31b244548d48f29add650a3411e5529fdbb256e1d2fdcb62fca"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPayment",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPayment/2.19.0/KlarnaNetworkPayment.xcframework.zip",
            checksum: "9ffe8920bbb14aa5d4e3f026f62678594470ce062f2f56e08205ba66c151ecae"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPaymentButton",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPaymentButton/2.19.0/KlarnaNetworkPaymentButton.xcframework.zip",
            checksum: "96b1586dcbdb980f5a8481fa5b6584a9f90ca5439959b2317d17049b334bbcb6"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPaymentButtonSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPaymentButtonSwiftUI/2.19.0/KlarnaNetworkPaymentButtonSwiftUI.xcframework.zip",
            checksum: "236f66956270e2c9cd4d6912ff75a04507c7255dce6f1fe4d9ff88eeec982df6"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentity",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentity/2.19.0/KlarnaNetworkIdentity.xcframework.zip",
            checksum: "73b80ff564a28f8bbd327690f0e3bae317095dbfeac3645c2fb0e53976b36c0c"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentityButton",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentityButton/2.19.0/KlarnaNetworkIdentityButton.xcframework.zip",
            checksum: "7212fd01327dc979fbc6b91bdb22d73095aa7e8d6ccc446682e8a89121c50655"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentityButtonSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentityButtonSwiftUI/2.19.0/KlarnaNetworkIdentityButtonSwiftUI.xcframework.zip",
            checksum: "8588ec0337e179a8de06ab9e9cac79f353e5243a6d088fa393d8f7bc010c9f45"
        ),
        .binaryTarget(
            name: "KlarnaNetworkMessaging",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkMessaging/2.19.0/KlarnaNetworkMessaging.xcframework.zip",
            checksum: "971089af83d5792c16a7af8607cf6ff5a1055e68268f5d6b039f265ee4978a5c"
        ),
        .binaryTarget(
            name: "KlarnaNetworkMessagingSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkMessagingSwiftUI/2.19.0/KlarnaNetworkMessagingSwiftUI.xcframework.zip",
            checksum: "8ed6db634b74967531b3641552c80a6ecf372d31b5cd117d0f12e9f5e794e244"
        ),
        .binaryTarget(
            name: "KlarnaPayments",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaPayments/2.19.0/KlarnaPayments.xcframework.zip",
            checksum: "b4b094f12a823ef574b98f20356ffc8d95fc67ce0b32cceb0ed32089cad66a86"
        ),
        .binaryTarget(
            name: "KlarnaWebViewHybrid",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaWebViewHybrid/2.19.0/KlarnaWebViewHybrid.xcframework.zip",
            checksum: "2ef247b3d858e2c16e054403bd38e4f84867c5a7e05876b0fa2d9abeb4982f45"
        ),
        .binaryTarget(
            name: "KlarnaWebViewStandalone",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaWebViewStandalone/2.19.0/KlarnaWebViewStandalone.xcframework.zip",
            checksum: "d22721ba14ea6cde980b2a7a5f73202fd36c7cead22423af5d7d7c8ebe30ef1a"
        )
    ]
)
