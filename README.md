# OtplessEventIO for iOS

OtplessEventIO is the event and security layer used by the OTPless iOS SDKs. It provides:
- event tracking;
- an App Attest device key;
- SSL pinning;
- secure (Keychain) storage;
- device identifiers.

It is distributed as a prebuilt binary XCFramework through Swift Package Manager.

## Requirements

- iOS 15.0+ (tvOS 13.0+ for events, storage and SSL pinning)
- Xcode 15 or later
- The App Attest device key works only on physical iOS devices; on the Simulator, `register()` reports `UNSUPPORTED`.

## Installation

**Xcode:** File → Add Package Dependencies…, enter

```
https://github.com/otpless-tech/otpless-event-io-ios-release.git
```

and add the **OtplessEventIO** library to your target.

**Package.swift:**

```swift
dependencies: [
    .package(url: "https://github.com/otpless-tech/otpless-event-io-ios-release.git", from: "2.0.0")
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: [.product(name: "OtplessEventIO", package: "otpless-event-io-ios-release")]
    )
]
```

## Usage

```swift
import OtplessEventIO

OtplessEventIO.initialize(appId: "YOUR_APP_ID")
```

The App Attest device key needs the **App Attest** capability (`com.apple.developer.devicecheck.appattest-environment`) in your app's entitlements.

## Privacy

The framework includes its own privacy manifest (`PrivacyInfo.xcprivacy`), which Xcode includes in your app's privacy report.
