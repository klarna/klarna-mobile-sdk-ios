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
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaCore/2.18.0/KlarnaCore.xcframework.zip",
            checksum: "d4e0c4d5739ce32c8df0451aae30267fcaca9f5b948208a038f745e77447b480"
        ),
        .binaryTarget(
            name: "KlarnaCoreWebView",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaCoreWebView/2.18.0/KlarnaCoreWebView.xcframework.zip",
            checksum: "cba8d59c12e443c2a9cb4acd8c71fe477aee01f8688298f602400dac594085ab"
        ),
        .binaryTarget(
            name: "KlarnaMobileSDK",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaMobileSDK/2.18.0/KlarnaMobileSDK.xcframework.zip",
            checksum: "2b92fa74d388fc13068e69431ac9f48329455e1d80119c8865c2f64cdb048d08"
        ),
        .binaryTarget(
            name: "KlarnaNetworkCore",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkCore/2.18.0/KlarnaNetworkCore.xcframework.zip",
            checksum: "bf4896cd3dcbb3a83a017bf446ea9d75594d1c7786772494b4f483071bc6c52a"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPayment",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPayment/2.18.0/KlarnaNetworkPayment.xcframework.zip",
            checksum: "7e16fca62e099e8a0fb0baf440a0e863aa48cf07c1ce9b727199f45e56719541"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPaymentButton",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPaymentButton/2.18.0/KlarnaNetworkPaymentButton.xcframework.zip",
            checksum: "2af693602b37909b81a34795c6536c1083706609693612982a28f43ea92c61e5"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPaymentButtonSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPaymentButtonSwiftUI/2.18.0/KlarnaNetworkPaymentButtonSwiftUI.xcframework.zip",
            checksum: "0c6db21a3f40915f058309c8f919013cfbbc732901b9377aca5f6882fb47a6c1"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentity",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentity/2.18.0/KlarnaNetworkIdentity.xcframework.zip",
            checksum: "5dcd4f64c384d1337a5b1ab7f28992ab2bff51c99c4b2fd371a313a3fa1a77f2"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentityButton",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentityButton/2.18.0/KlarnaNetworkIdentityButton.xcframework.zip",
            checksum: "752be9c6837e5b9f49b32eb459c83d99b0f61d4e0574ba2d7f15e0cb7c5c2d3b"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentityButtonSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentityButtonSwiftUI/2.18.0/KlarnaNetworkIdentityButtonSwiftUI.xcframework.zip",
            checksum: "05e251e302425d7b42cf559f59ad6326365e08a5447ea98868a67ba5f2832d08"
        ),
        .binaryTarget(
            name: "KlarnaNetworkMessaging",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkMessaging/2.18.0/KlarnaNetworkMessaging.xcframework.zip",
            checksum: "9a3b892f80ba47925a333a63babedbb0d67de35915b3c4848ecf05848d6a8c7d"
        ),
        .binaryTarget(
            name: "KlarnaNetworkMessagingSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkMessagingSwiftUI/2.18.0/KlarnaNetworkMessagingSwiftUI.xcframework.zip",
            checksum: "2455f0588c2b70183576b76cb0097ef55369301bc5a4b90dd2385074c732aa09"
        ),
        .binaryTarget(
            name: "KlarnaPayments",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaPayments/2.18.0/KlarnaPayments.xcframework.zip",
            checksum: "87276c2cb3c6d3b4ff36da8b9e8e1c8a7420ac7fcd60e0b9aac61a952ae5da5d"
        ),
        .binaryTarget(
            name: "KlarnaWebViewHybrid",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaWebViewHybrid/2.18.0/KlarnaWebViewHybrid.xcframework.zip",
            checksum: "53797b38599411833df756da658fb4eae3cc4013748e2b42dd04f746144c3a9f"
        ),
        .binaryTarget(
            name: "KlarnaWebViewStandalone",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaWebViewStandalone/2.18.0/KlarnaWebViewStandalone.xcframework.zip",
            checksum: "cc9e4b9105291cbcf041df6c8e6f060a01a8781a2e3fabc23218f1f32fba8204"
        )
    ]
)
