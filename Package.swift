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
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaCore/2.19.3/KlarnaCore.xcframework.zip",
            checksum: "1db1912879030b4831cddaa7efd134c59948a5b6a66f2a5bd19f5a7b3736d475"
        ),
        .binaryTarget(
            name: "KlarnaCoreWebView",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaCoreWebView/2.19.3/KlarnaCoreWebView.xcframework.zip",
            checksum: "1c2f1412b93449f346b6ab961ac17fe8619143d41e79d52e64dbacc83f8216fc"
        ),
        .binaryTarget(
            name: "KlarnaMobileSDK",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaMobileSDK/2.19.3/KlarnaMobileSDK.xcframework.zip",
            checksum: "b638c1b3a25e7487436d230a555fcb7ce9a521e283c9ee6218cf443260d6d43d"
        ),
        .binaryTarget(
            name: "KlarnaNetworkCore",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkCore/2.19.3/KlarnaNetworkCore.xcframework.zip",
            checksum: "15bd2df99224b8344dec1e2c7841ea4bdedd65829b3d6aaa9f13e3267b1d8053"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPayment",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPayment/2.19.3/KlarnaNetworkPayment.xcframework.zip",
            checksum: "5d0c3ce00c31c69bab9fdd03c537f7466fc519a58baf754bfc393f8ad42471f8"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPaymentButton",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPaymentButton/2.19.3/KlarnaNetworkPaymentButton.xcframework.zip",
            checksum: "600ff4c030310043f716eaf68b5ff6e847c7ae6aa987ee541411a574353c4dbf"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPaymentButtonSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPaymentButtonSwiftUI/2.19.3/KlarnaNetworkPaymentButtonSwiftUI.xcframework.zip",
            checksum: "3ee98af0ef58d52d88ebfdfffdfb6b26af835bb444c8ca7e46db80e2c832f71e"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentity",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentity/2.19.3/KlarnaNetworkIdentity.xcframework.zip",
            checksum: "f018e2aa7d6a839285e68df672af20005a0f74e90c06e9f0fbaee279cafa40e0"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentityButton",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentityButton/2.19.3/KlarnaNetworkIdentityButton.xcframework.zip",
            checksum: "abacf42958b5fae145d90d67b1e765168532c666ae39e327fd09b4c243bf1e17"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentityButtonSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentityButtonSwiftUI/2.19.3/KlarnaNetworkIdentityButtonSwiftUI.xcframework.zip",
            checksum: "49e175fa411f33b4689c5ab5d81e20a99b1cdb36a3169a3991e1824c0bbe6f95"
        ),
        .binaryTarget(
            name: "KlarnaNetworkMessaging",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkMessaging/2.19.3/KlarnaNetworkMessaging.xcframework.zip",
            checksum: "9e5ad4bb7816c6793bb13af6f774483e40a81f8a7e80d1312c957902b309aed1"
        ),
        .binaryTarget(
            name: "KlarnaNetworkMessagingSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkMessagingSwiftUI/2.19.3/KlarnaNetworkMessagingSwiftUI.xcframework.zip",
            checksum: "b4567cbbced949fa5214fc4bb7555d7d0b72eaf0d7faebcd7dbc1b710a5abedf"
        ),
        .binaryTarget(
            name: "KlarnaPayments",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaPayments/2.19.3/KlarnaPayments.xcframework.zip",
            checksum: "4d567e06a81e4ec030fe9b51adc154f6689b079ab6bdbbad6883ad252e3407bc"
        ),
        .binaryTarget(
            name: "KlarnaWebViewHybrid",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaWebViewHybrid/2.19.3/KlarnaWebViewHybrid.xcframework.zip",
            checksum: "96f7d3a23617472d10f93be367043b0d619f06b7992b357aad6aac462be6ba67"
        ),
        .binaryTarget(
            name: "KlarnaWebViewStandalone",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaWebViewStandalone/2.19.3/KlarnaWebViewStandalone.xcframework.zip",
            checksum: "9fcf7b9c9f6851dc27e680a3f73510ac24fe50566e7595ca93add6adb014cf8a"
        )
    ]
)
