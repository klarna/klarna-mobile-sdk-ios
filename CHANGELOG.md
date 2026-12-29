# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.19.3] - 2026-12-28

- Improved the transitions of full-screen views, the in-app browser and the loading indicator.
- Fixed the height of full-screen views in regions that use a decimal comma.
- Klarna Network Identity sign-in now uses the device locale when no `locale` is set.
- Internal improvements to analytics and network requests.

## [2.19.2] - 2026-12-17

- Fixed apps that use a framework prebuilt against SDK 2.18.0 or earlier crashing at launch with 2.19.0 and 2.19.1. The `KlarnaPaymentView` initializers that take a non-optional `category` are available again.

## [2.19.1] - 2026-12-16

- Fixed `KlarnaPaymentView` initialize and `KlarnaExpressCheckoutButton` authorize failing when the return URL can't be used, e.g. when its scheme isn't registered in the app. The SDK now continues without a return URL and reports `InvalidReturnUrlError` as non-fatal.

## [2.19.0] - 2026-12-16

- :warning: **Breaking change**: frameworks prebuilt against 2.18.0 or earlier that use the `KlarnaPaymentView` initializers taking a `category` crash at launch with this version. Rebuild them against 2.19.x. The initializers are restored in 2.19.2.
- The payment category is now optional in `KlarnaPaymentView`, and its `category` property and initializers take `String?`. Load, load payment review, authorize, reauthorize and finalize work when no category is set, and the category can be changed at any time.
- Klarna Express Checkout's `KlarnaExpressCheckoutButtonAuthorizationResponse` now includes the session's payment method categories in the new `paymentMethodCategories` property.
- Klarna Network Messaging placements can now be styled with the new `KlarnaMessagingPlacementStyle`, passed as `style` to `KlarnaMessagingPlacementConfiguration.creditPromotionAutoSize` and `creditPromotionBadge`, in both `KlarnaMessagingPlacementView` and the SwiftUI `KlarnaMessagingPlacement`. It sets the text alignment (`KlarnaMessagingTextAlignment`), the position of the Klarna badge (`KlarnaMessagingBadgeAlignment`), the font, and the text color.
- Internal improvements to analytics.

## [2.18.0] - 2026-12-04

- Added the optional `klarnaStandaloneWebViewWebContentProcessDidTerminate(_:)` method to `KlarnaStandaloneWebViewDelegate`, called when the web view's content process terminates (for example under memory pressure). The web view is left blank, so reload its content to recover.
- `KlarnaStandaloneWebView` no longer overrides the app's `scrollView.bounces` setting.
- Updated the SDK privacy manifests: the SDK no longer declares tracking or tracking domains, and now declares its collected data types (Product Interaction and Other Diagnostic Data in `KlarnaCore`, Purchase History in `KlarnaNetworkPayment`, and Purchase History and Other Financial Info in `KlarnaNetworkMessaging`, all linked and not used for tracking).
- When `accountId` is set in `KlarnaConfiguration`, the `Klarna-Partner-Account` header is now sent on all client API calls.
- :warning: **Behavior change**: event params from Klarna web content in `KlarnaProductEvent` now arrive in the same form for every event: merchant events use `KlarnaEventName.merchantEvent` with parsed `name` and `data` params instead of `KlarnaEventName.klarnaMerchantEvent` with a raw `eventBody` JSON string (the deprecated `KlarnaHybridSDK.registerEventListener(withCallback:)` still receives `eventBody`), nested objects and arrays are preserved (up to 10 levels deep; deeper objects and arrays and `null` values are left out), booleans stay `Bool`, and whole numbers stay `Int64` (before, arrays were dropped and booleans and whole numbers were converted to `Double`). `KlarnaProductEvent.getParams()` is now also available in Swift to read params with nested `[String: Any]` dictionaries and `[Any]` arrays.
- :warning: **Deprecation**: `KlarnaEventName.klarnaMerchantEvent` is deprecated and no longer delivered. Use `KlarnaEventName.merchantEvent`.
- Improved the reliability of SDK configuration loading: values the SDK can't read are now skipped instead of causing the whole configuration to be rejected.
- Fixed configuration override matching for SDK versions, operating system, and integrations.
- Fixed an issue where the SDK could notify callers before its local asset storage setup had finished.
- Internal improvements to analytics.

## [2.17.0] - 2026-11-17

- Added a `redirectUrl` parameter to Sign in with Klarna (`KlarnaSignInSDK.signIn` and `KlarnaSignInButton`) so that apps such as BankID can return to your app without interrupting the sign-in.
- Klarna Network Identity sign-in now uses the `KlarnaConfiguration.appReturnUrl` so that apps such as BankID can return to your app without interrupting the sign-in. It must differ from the `redirectUrl` and not share its custom scheme, otherwise the sign-in fails with `SIGN_IN_INVALID_APP_RETURN_URL`.
- :warning: **Deprecation**: the `KlarnaSignInSDK.signIn` method and the `KlarnaSignInButton` initializers without `redirectUrl` are deprecated. Use the new variants that take `redirectUrl`.
- Added support for opening external apps through universal links only.
- Fixed an issue where adding a web view that was already tracked could cause unexpected behavior.

## [2.16.1] - 2026-10-27

- Fixed an issue where requests made right after initializing Klarna Network products could use incorrect defaults.
- Improved analytics events and the reliability of network request validation.
- Other internal improvements.

## [2.16.0] - 2026-10-08

- Added the `KlarnaWebViewHybrid` and `KlarnaWebViewStandalone` modules, so integrators who only need the Hybrid SDK or `KlarnaStandaloneWebView` can depend on them directly instead of the full SDK.
- `KlarnaMobileSDK` continues to include both modules, so existing integrations need no changes.
- Removed the internal-only `KlarnaHybridSDKDebug` type from the public API.

## [2.15.0] - 2026-09-25

- Added Prequalification support to `KlarnaNetworkMessaging` via `klarna.messaging.prequalification`.

## [2.14.0] - 2026-09-17

- Added support for Universal Link redirect URLs with `https` scheme in Sign-In with Klarna and Klarna Identity with improved URL validation.
- Moved privacy manifest to `KlarnaCore`.
- Fixed unsynchronised mutation in internal logging which was causing a crash in certain scenarios.
- Removed internal-only types from the public API.
- Renamed and fixed incorrect types used in public API.

## [2.13.2] - 2026-08-18

- Fixed an issue in On-site Messaging (OSM) where tapping a link had no effect after cancelling the consent screen.
- Fixed a crash on iPad when presenting the sandbox browser.

## [2.13.1] - 2026-07-24

- Enabled feature flags for securing the SDK features even further, adding more security checks and validations to prevent misuse of the SDK.
- Improved the internal handling of the return URL to prevent inconsistencies and improve reliability.
- Fixed when fullscreen browser reused a web view that was loaded but never shown, now utilizing a new web view each time.

## [2.13.0] - 2026-07-22

- Added `KlarnaPaymentPresentationContent` support to `KlarnaPaymentButton` via new constructor or the `setContent` method.
- Fixed an issue where applying a theme to `KlarnaPaymentView` and `KlarnaStandaloneWebView` had no effect.
- Improved analytics data anonymization.

## [2.12.0] - 2026-06-23

- Added SwiftUI support for Klarna Network Payment Button and Klarna Network Identity Button with new `KlarnaNetworkPaymentButtonSwiftUI` and `KlarnaNetworkIdentityButtonSwiftUI` modules.
- Added SwiftUI support for Klarna Messaging integration with new `KlarnaNetworkMessagingSwiftUI` module.
- Fixed iOS deployment target for Klarna Network frameworks.
- Fixed race condition in asset data loading with a sequential queue.
- Fixed logo alignment in KlarnaIdentityButton.
- Fixed link text attributes in KlarnaMessagingPlacementView.
- Fixed inconsistent internal messages with Klarna components in WebViews.
- Removed deprecated/unused messages with Klarna components in WebViews.
- :warning: **Deprecation**: KCO integrations and support has been officially deprecated and will be removed in future versions of the SDK. Please migrate to [Kustom Mobile SDK](https://docs.kustom.co/contents/checkout/integrate-kco-in-your-mobile/introduction) if you are integrating KCO via `KlarnaCheckoutView`, `KlarnaHybridSDK` or `KlarnaStandaloneWebView`.

## [2.11.7] - 2026-06-01

- Added `KlarnaAcquiringConfig` to initialize `Klarna` instances with payment account reference and acquiring account id.
- Improved internal identification of integration and runtime environment.
- Updated handshake response payload to include SDK package name.

## [2.11.6] - 2026-05-08

- Improved fallback URL allowlist matching for the authentication browser.
- Internal refactor to consolidate access to the SDK configuration asset.

## [2.11.5] - 2026-04-29

- Fixed `KlarnaMobileSDK` podspec to declare `KlarnaPayments` as a subspec dependency instead of a sibling vendored framework, resolving CocoaPods integration failures.

## [2.11.4] - 2026-04-22

- Fix `ASWebAuthenticationSession` crash for apps using Sign in with Klarna integration and Swift 6 strict concurrency.

## [2.11.3] - 2026-04-10

- Separated WebView related implementations to a new `KlarnaCoreWebView` module to reduce app size for integrating apps that do not use WebView features.
- Updated payment presentation intent values.
- Updated payment and identity button configuration type and intent parameters.
- Fixed a network implementation issue for custom content-type headers impacting Sign in with Klarna integrations.

## [2.11.2] - 2026-03-26

- Fixed distribution specs missing `KlarnaNetworkIdentity` module.
- Fixed an issue with ASWebAuthenticationSession usage where a redirect would dismiss other fullscreen windows.
- Refactored the internal implementation for WebView communication to improve isolation of features.
- Added internal module subspecs to allow transitive dependencies from multiple React Native modules.

## [2.11.1] - 2026-03-13

- Fixed an issue in KlarnaOSMView when embedded in React Native apps.
- Improved internal logic for Sign in flows using ASWebAuthenticationSession.

## [2.11.0] - 2026-02-12

- Added Klarna Identity integration as part of Klarna Network with new `KlarnaNetworkIdentity` module.
- Added ondemand services and subscription options to `KlarnaPaymentRequestData`.
- Added `klarnaNetworkSessionToken` property to `KlarnaConfiguration` when initializing `Klarna`.
- Added `klarnaNetworkSessionToken` property to `KlarnaPaymentRequestStateContext` object.
- Added `paymentOptionId` to `KlarnaPaymentRequestData` object.
- Added support for app-to-app handover flow to Klarna Payment integration.
- Added support to fetch Klarna Network Session Token.
- Added support to clear Klarna Network Session login state.
- Added `icon` and `paymentButton` properties to `KlarnaPaymentPresentationPaymentOption` object.
- Internal changes and optimizations to Klarna component messaging within WebView integration types.
- Improved parameters validation in Sign in With Klarna integration.
- Fixed an issue in Klarna Payments integration when an internal component failed to load on a clean install of the integrating app.

## [2.10.2] - 2025-12-04

- Optimized message queues for receivers in WebViews.

## [2.10.1] - 2025-11-18

- Fixed a module compilation error in `KlarnaCore`.

## [2.10.0] - 2025-11-13

- Added Klarna Messaging integration as part of Klarna Network with new `KlarnaNetworkMessaging` module.
- Added Klarna Payment Presentation content fetching to KlarnaPayment integration.
- Added improved support for links inside KlarnaOSMView with System WebViews.
- Fixed an issue where snapshot view for WebView transition was not removed after.

## [2.9.0] - 2025-10-20

- Separated payments integrations `KlarnaPaymentView` and `KlarnaExpressCheckoutButton` to a new `KlarnaPayments` library module.
- Improved error handling and reporting for Sign in with Klarna flows.
- Migrated to new Github repository to fix long fetching times using Swift Package Manager with large git history.
- Fix internal handling of nullable booleans in payments integration.

## [2.8.1] - 2025-09-25

- Renamed `KlarnaPayment` module to `KlarnaNetworkPayment` to address naming conflict errors.
- Internal optimizations and improvements.

## [2.8.0] - 2025-09-23

- Added support for Klarna Payment integration as part of Klarna Network.
- Added Shopping Session integration as part of Klarna Network.
- Added two new modules `KlarnaNetworkCore` and `KlarnaPayment` to support Klarna Network with least size impact to the integrating applications.
- Added more secure persistence support, including supporting expiry time for stored data.
- Added theme property to WebViews to support dark mode in Klarna components.
- Reverted deprecation of `KlarnaWebView`.
- Fixed payment wrapper asset loading issue on first use.
- Internal optimizations and improvements.

## [2.7.3] - 2025-08-29

- Fixed OSM style not being applied to links in placements.
- Added "Referrer" `UIApplication.OpenExternalURLOptionsKey` option when opening external links.

## [2.7.2] - 2025-08-15

- Fixed in-app browser liquid glass UI when built with XCode 26 for iOS 26.
- Fixed SFSafariViewController and ASWebAuthenticationSession issues when running on iOS 26 beta simulators.
- Fixed public ObjC headers from KlarnaCore when used via KlarnaMobileSDK.

## [2.7.1] - 2025-07-30

- Added transparency to KlarnaPaymentView.
- Improved logging for flows using ASWebAuthenticationSession.
- Added internal modularization for future product modules and improved maintenance.
- Internal fixes and improvements.

## [2.7.0] - 2025-06-19

- Added Klarna Express Checkout integration with a native button.

## [2.6.29] - 2025-05-13

- Fixed KlarnaSignInSDK error params always returning an empty value.
- Internal bug fixes and improvements.

## [2.6.28] - 2025-04-04

- Fixed issue where KlarnaSignInButton label was not displayed.

## [2.6.27] - 2025-03-05

- Fixed a critical error, affecting last 2 releases, causing a crash in certain cases with cached old SDK configurations.

## [2.6.26] - 2025-03-04

- Fixed empty value in `KlarnaProductEvent` get params function when executed on Objc apps.
- :warning: **This version has a critical issue**: Please use a newer version of the SDK. Future releases will be cautiously checked to prevent these warnings.

## [2.6.25] - 2025-02-24

- Added a fix for inline camera preview in `KlarnaStandaloneWebView`.
- Added new client ID and endpoint support in On-Site Messaging (OSM).
- Optimized lifecycle for fullscreen webview instance.
- Internal fixes and improvements.
- :warning: **This version has a critical issue**: Please use a newer version of the SDK. Future releases will be cautiously checked to prevent these warnings.

## [2.6.24] - 2025-01-13

- Added support for Single sign-on using ASWebAuthenticationSession.
- Updated UI for Sign in with Klarna button.
- Optimized remote asset loading.

## [2.6.23] - 2024-10-23

- Added SIWK tokenization feature.
- Removed enforced consent prompt in Sign in with Klarna integration.
- Improved OSM text rendering process.
- Bug fixes and security improvements.

## [2.6.22] - 2024-08-13

- Updated fullscreen logic to prevent unhandled errors.

## [2.6.21] - 2024-07-12

- Fixed On-Site Messaging (OSM) background color not changing.
- Internal improvements.

## [2.6.20] - 2024-05-10

- Added support for customizing the appearance of the On-Site Messaging (OSM) view.
- Fixed the "Learn more" text to not start from a new line in OSM view.

## [2.6.19] - 2024-05-02

- Reverted enabling mergeable library due to cocoapods failures.

## [2.6.18] - 2024-04-30

- Added missing key in xcprivacy manifest file.
- Mergeable library feature enabled.
- Minor internal improvements.

## [2.6.17] - 2024-04-04

- Added support for Sign in with Klarna in NA and OC regions.
- Fixed memory leak in Sign in with Klarna integration.

## [2.6.16] - 2024-02-28

- Fixed CheckoutView memory leak.
- Fixed build date/time format.
- Fixed SDK monitoring for SIWK when initializing.

## [2.6.15] - 2024-02-08

- Privacy Manifest file included inside KlarnaMobileSDK framework.
- Environment and region values can be added through new constructor APIs. 
- Internal improvements and optimizations.

## [2.6.14] - 2024-01-10

- Set the default variant of the SDK to basic.
- Implemented minor internal security fixes and improvements.

## [2.6.13] - 2023-12-18

- Fixed javascript code execution vulnerability.
- Added URL validations for SDK WebViews.
- Updated SDK User-Agents.
- Improved SDK monitoring.

## [2.6.12] - 2023-11-03

- Fix duplicated mesage handler on webview.
- Added default value for auto finalize as null.

## [2.6.11] - 2023-10-05

- Fixed navigation bar color when Internal Browser is presented.
- Added @objc flag in KlarnaResourceEndpoint.
- Xcode 15 build.

## [2.6.10] - 2023-08-22

- Added progress indicator in Sign In With Klarna Button.
- Fixed style in Sign In With Klarna Button. 
- Improved performance for Sign In With Klarna.

## [2.6.9] - 2023-08-17

- Fix Logging level.
- Internal optimization and improvements for Sign In With Klarna.

## [2.6.8] - 2023-08-08

- Fix `Pointer is missing a nullability type specifier` warning.

## [2.6.7] - 2023-07-27

- Fix Umbrella header warning message.
- Fix Webview content inside Internal Browser.
- Added webview inspectable variable to `KlarnaStandaloneWebView`.

## [2.6.6] - 2023-06-28

- Fix UIActivityViewController for iPad.

## [2.6.5] - 2023-05-26

- Updated assets.

## [2.6.4] - 2023-05-02

- Fix screen orientation in fullscreen per device size.
- Fix fullscreen dismiss on certain touch events.

## [2.6.3] - 2023-04-26

- Fixed: Fullscreen being dismissed on OPF.

## [2.6.2] - 2023-04-21

- Internal optimization and improvements for Sign In With Klarna.

## [2.6.1] - 2023-04-14

- Fixed Sign In with Klarna POST Request.

## [2.6.0] - 2023-04-11

- Added Sign in with Klarna integration.

## [2.5.1] - 2023-03-30

- Added backgroundColor and isOpaque properties to `KlarnaStandaloneWebView`.
- Fixed error while validating returnURL when there were multiple URLs on info.plist.
- Fixed delegate methods not being called on Post Purchase SDK Delegate.
- Xcode 14.2 build.

## [2.5.0] - 2023-01-20

- Added Klarna Express Button integration.
- Post Purchase API updated to make it consistent with other SDK products.

## [2.4.2] - 2022-12-28

- Updated Checkout keyboard handling behavior.
- Internal improvements for experiments decoding.

## [2.4.1] - 2022-11-29

- Fixed: OSM View stacks elements when the render function is called multiple times.
- Updated SDK assets for Klarna Payments.

## [2.4.0] - 2022-11-22

- Added support for Klarna Checkout in Standalone, Hybrid and WebView integrations.
- Added `KlarnaCheckoutView` extends `KlarnaSingleComponent` and `KlarnaStandaloneComponent`.

## [2.3.3] - 2022-11-11

- Fixed: Fullscreen did not dismiss when the app was in the background.

## [2.3.2] - 2022-10-31

- Fixed: Klarna payment authorization with a non-alphanumeric app name.
- Internal improvements for fullscreens.
- Internal optimizations.

## [2.3.1] - 2022-09-27

- Xcode 14 support.

## [2.3.0] - 2022-09-23

- Added `KlarnaComponent`. General class that envelops any Klarna Component, regardless of integration. 
- Added `KlarnaMultiComponent`. Components conforming to this interface protocol may render multiple products at once.
- Added `KlarnaStandaloneComponent`. For components that host and own their content. 
- Added `KlarnaSingleComponent`. Components conforming to this protocol render a single Klarna product at a time.
- Added `KlarnaEventHandler` interface. Provides methods that will notify events happening to a product in a Klarna component.
- Added `KlarnaSizingDelegate` interface. Provides a size delegate that will notify of sizing changes.
- Added `KlarnaStandaloneWebView` class.
- Added `KlarnaEnvironment` class.
- Added `KlarnaProduct` class.
- Added `KlarnaProductEvent` class.
- Added `KlarnaProductOptions` class.
- Renamed `KlarnaMobileSDKError` to `KlarnaError`.
- Renamed `KlarnaOSMRegion` to `KlarnaRegion`.
- Renamed `KlarnaOSMTheme` to `KlarnaTheme`.

### Deprecations

- `KlarnaWebView` is deprecated as a type. Use `WKWebView` instead.
- `KlarnaEventListener` is deprecated. Use `KlarnaEventHandler` instead.
- `KlarnaEvent` is deprecated. Use `KlarnaProductEvent` through eventHandler instead.
- `KlarnaMobileSDKError` is deprecated. Use `KlarnaError` instead.

### Klarna Payments

- `KlarnaHybridSDK` extends `KlarnaSingleComponent` and `KlarnaStandaloneComponent`.

### Hybrid

- `KlarnaHybridSDK` extends `KlarnaMultiComponent`.
#### Deprecations

- `deviceIdentifier` is deprecated. Should not be used.
- `registerEventListener` is deprecated. Replaced by `KlarnaEventHandler`.
- `KlarnaHybridEventListener` is deprecated. Use `KlarnaEventHandler` and `KlarnaFullscreenEventListener` instead.
- `KlarnaHybridSDKEventListener` was deleted. Was already deprecated since v1.3.0.

### OSM

- `KlarnaOSMView` extends `KlarnaStandaloneComponent` and `KlarnaSingleComponent`.
#### Deprecations

- `KlarnaOSMViewEventListener` is deprecated. Use `KlarnaSizingDelegate`.
- `callback` on `render(callback: @escaping RenderResult)` is no longed needed. Use `func klarnaComponent(_ klarnaComponent: KlarnaComponent, dispatchedEvent event: KlarnaProductEvent)` on the protocol `KlarnaEventHandler`.
- `KlarnaOSMEnvironment` is deprecated. Use `KlarnaEnvironment` instead.
- `KlarnaOSMRegion` is deprecated. Use `KlarnaRegion` instead.
- `KlarnaOSMTheme` is deprecated. Use `KlarnaTheme` instead.

### Post Purchase

- `KlarnaPostPurchaseSDK` extends `KlarnaSingleComponent` and `KlarnaComponent`.
#### Deprecations

- `KlarnaPostPurchaseEnvironment` is deprecated. Use `KlarnaEnvironment` instead.
- `KlarnaPostPurchaseRegion` is deprecated. Use `KlarnaRegion` instead.

## [2.2.3] - 2022-09-20

- Fixed: OSM hostViewController presentation behavior

## [2.2.2] - 2022-08-17

- Removed all references for Card Scan (Camera Usage) in Basic framework.

## [2.2.1] - 2022-07-28

- Fix typo on API.
- Fix crash on OSM for iOS 16 beta2. (rdar://FB10893183)

## [2.2.0] - 2022-07-13

- Added support for Post Purchase

## [2.1.7] - 2022-05-30

- Internal optimizations.

## [2.1.6] - 2022-05-04

- Added support for opening SFSafariViewController.

## [2.1.5] - 2022-03-23

- Improved fullscreen performance for One Klarna.

## [2.1.4] - 2022-02-09

- Internal browser now support universal links.
- Fixed margins when the keyboard appears in Separate Fullscreen.
- Fixed some memory leaks.

## [2.1.3] - 2022-01-17

- Fixed keyboard crash introduced in 2.1.2.

## [2.1.2] - 2022-01-14

- Added support for opening PDF files.
- Fix margin error when the keyboard appears in fullscreen.
- Added listener to open BankID on internal Webview.
- :warning: **This version has a critical issue**: Please use a newer version of the SDK. Future releases will be cautiously checked to prevent these warnings.

## [2.1.1] - 2021-12-13

- Fix Fullscreen timeout animation for iOS 15.

## [2.1.0] - 2021-11-15

- Improved support for 3DSecure flows in new markets.
- Added "returnUrl" to the `KlarnaPaymentView` constructor parameters.
- Deprecated `KlarnaHybridSDKEventListener` and added separate callbacks for events and fullscreen transitions.
- Internal optimization and improvements.

## [2.0.44] - 2021-09-08

- Fixed: OSM delegate available in Objective-c.
- Fixed: Space between lines in OSM.
- Version control for Carthage integration.

## [2.0.43] - 2021-06-11

- Fixed: OSM will create a temp folder where it will store the resources.

## [2.0.42] - 2021-05-27

- Fixed: WKWebView with contet offscreen when keyboard appears in iOS 13.3 or lower versions (https://bugs.webkit.org/show_bug.cgi?id=192564)
- Resources are stored in cache, improving the load times.

## [2.0.41] - 2021-05-06

- Added Objective-C initializers with default value for alternative endpoint.

## [2.0.40] - 2021-05-04

- Fix bug for OSM with alternative resource endpoint .alternative2.

## [2.0.39] - 2021-04-26

- Full framework version is selected as default

## [2.0.38] - 2021-04-22

- Support for alternative resources endpoint

## [2.0.37] - 2021-04-13

- Support M1 chips in XCFramework.

## [2.0.36] - 2021-03-22

- Update analytics events.

## [2.0.35] - 2021-03-11

- Fix bug on card scanning due to ITP restriction introduced on iOS 14.
- WebRTC support.
- Log warning if methods are being called a second time before the call returned.

## [2.0.34] - 2021-03-02

- Performance improvements: Removed a race condition that happens when the user has a slow network connection.

## [2.0.33] - 2021-02-18

- Fix registerEventListener in hybrid integration.

## [2.0.32] - 2021-02-11

- On site marketing available to Objective-C.

## [2.0.31] - 2021-02-09

- Overall performance improvements.

## [2.0.30] - 2020-12-03

- Overall performance improvements.

## [2.0.29] - 2020-11-19

- Fix error: virtual filesystem overlay

## [2.0.28] - 2020-10-28

- Support for Xcode 11.3.1.

## [2.0.27] - 2020-10-26

- Fix redirections in the internal browser.

## [2.0.26] - 2020-10-20

- Framework available using Swift Package Manager.
- Carthage support.
- Remove the word "basic" in subspecs for Cocoapods.
- ABI Stability.

## [2.0.25] - 2020-09-28

- UIWindow for Fullscreens are hidden when it's closed.

## [2.0.24] - 2020-09-23

- Fixed issue that freeze the authorize flow when KPView was being dismissed.

## [2.0.23] - 2020-09-22

- Fixed issue when the fullscreen was dismissed.

## [2.0.22] - 2020-09-16

- Adds support for Xcode 12 and Swift 5.3.

## [2.0.21] - 2020-09-10

- Fix issue with showing fullscreen.

## [2.0.20] - 2020-08-12

- Basic support for static On site marketing - beta version

## [2.0.19] - 2020-07-31

- Overall performance improvements.

## [2.0.18] - 2020-06-24

- Fixed an issue with keyboard for OTP input field.

## [2.0.17] - 2020-06-12

- Fixed an issue related to navigation between two fullscreen views.

## [2.0.16] - 2020-06-11

- Overall performance improvements.

## [2.0.15] - 2020-05-26

- Full framework with card scan.
- Default/basic framework without card scan.

## [2.0.14] - 2020-05-20

- Fix crash related to universal framework.
- Overall performance improvements.

## [2.0.13] - 2020-05-05

- Support Xcode 11.4.1

## [2.0.12] - 2020-04-16

- Overall performance improvements.

## [2.0.11] - 2020-03-26

- Support Swift 5.2.

## [2.0.10] - 2020-02-27

- Fix crash related to the framework when exporting the app.

## [2.0.9] - 2020-02-14

- Support for dark mode.
- Remove _all_ references and any support for UIWebView from the SDK.
- Enhanced 3DSecure card flows.
- Fixed some modal dialog presentation in iOS 13 and for iPads.
