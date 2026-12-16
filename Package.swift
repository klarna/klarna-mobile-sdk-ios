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
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaCore/2.19.1/KlarnaCore.xcframework.zip",
            checksum: "264c1d315721824650256e45b1aee4e8f69a9534f62f078808060ffd15503358"
        ),
        .binaryTarget(
            name: "KlarnaCoreWebView",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaCoreWebView/2.19.1/KlarnaCoreWebView.xcframework.zip",
            checksum: "da5c93a936b8b0a1fb9556c70ef5d6304ef04a411abfb943c068258f8297520e"
        ),
        .binaryTarget(
            name: "KlarnaMobileSDK",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaMobileSDK/2.19.1/KlarnaMobileSDK.xcframework.zip",
            checksum: "e50f5a565cebc8fc87857ff45a46a52fb1755a93f38d8edf9c07aa4c180f0e21"
        ),
        .binaryTarget(
            name: "KlarnaNetworkCore",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkCore/2.19.1/KlarnaNetworkCore.xcframework.zip",
            checksum: "0a34dbfccb915d0b5a6a7e0ae5ab3e48adc0b2564899f6a4aedf7a3928b39e39"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPayment",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPayment/2.19.1/KlarnaNetworkPayment.xcframework.zip",
            checksum: "9f1425107f29ccfb8800d079a1b39a296f8bb1f8f1e32d0889aa179f5717dcbd"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPaymentButton",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPaymentButton/2.19.1/KlarnaNetworkPaymentButton.xcframework.zip",
            checksum: "1593916f5531232591c2f7c5bb010e0eb970e7e0007597bef6cf6fad2358aab0"
        ),
        .binaryTarget(
            name: "KlarnaNetworkPaymentButtonSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkPaymentButtonSwiftUI/2.19.1/KlarnaNetworkPaymentButtonSwiftUI.xcframework.zip",
            checksum: "ef7dbaf5dd418bc1402aa12a3959adda2955483299b6e2dcccb8abffd8ddf69a"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentity",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentity/2.19.1/KlarnaNetworkIdentity.xcframework.zip",
            checksum: "8bcb6a122c9d1d58d6d30dcf22064689b9b12a35caf6d35a01932fb5eb29fc7b"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentityButton",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentityButton/2.19.1/KlarnaNetworkIdentityButton.xcframework.zip",
            checksum: "6ac39773460d0c578fd66627cd3fa3c363308946eeb32941c3823d83435071f6"
        ),
        .binaryTarget(
            name: "KlarnaNetworkIdentityButtonSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkIdentityButtonSwiftUI/2.19.1/KlarnaNetworkIdentityButtonSwiftUI.xcframework.zip",
            checksum: "7295ebcf30b30082acfed3b49fc44ee0ccfa93609cdc1871b978f34d67f4c323"
        ),
        .binaryTarget(
            name: "KlarnaNetworkMessaging",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkMessaging/2.19.1/KlarnaNetworkMessaging.xcframework.zip",
            checksum: "e531a685f3b68dae5ea94b9ddd49f7e1c4b6aa82960e9b923f9b586cd846fc5b"
        ),
        .binaryTarget(
            name: "KlarnaNetworkMessagingSwiftUI",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaNetworkMessagingSwiftUI/2.19.1/KlarnaNetworkMessagingSwiftUI.xcframework.zip",
            checksum: "6827baecc18aa94f1a334c85eb49b2b1d04e6154a3b171a1fb8b60fc2811e9f6"
        ),
        .binaryTarget(
            name: "KlarnaPayments",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaPayments/2.19.1/KlarnaPayments.xcframework.zip",
            checksum: "08caceae630e012bb907d2dacba78b751cf54ae017f10eff28259e7f41e99f47"
        ),
        .binaryTarget(
            name: "KlarnaWebViewHybrid",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaWebViewHybrid/2.19.1/KlarnaWebViewHybrid.xcframework.zip",
            checksum: "3836e64f6ff7f36169f79fe979cadad10297008c605c40d8a42f959faaf23b02"
        ),
        .binaryTarget(
            name: "KlarnaWebViewStandalone",
            url: "https://x.klarnacdn.net/mobile-sdk/ios/frameworks/KlarnaWebViewStandalone/2.19.1/KlarnaWebViewStandalone.xcframework.zip",
            checksum: "524b63b1a4b1b8a49a6ea23ba15dbe37cc8977ff167a733c8fc28374a2bcc83a"
        )
    ]
)
