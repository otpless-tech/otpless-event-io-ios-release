// swift-tools-version:5.5
// Public Package.swift for the BINARY OtplessEventIO release. Rendered by release/make-release.sh (which fills in
// the version and checksum) and published to github.com/otpless-tech/otpless-event-io-ios-release.
import PackageDescription

let package = Package(
    name: "OtplessEventIO",
    platforms: [
        .iOS(.v15),
        .tvOS(.v13)
    ],
    products: [
        .library(name: "OtplessEventIO", targets: ["OtplessEventIO"])
    ],
    targets: [
        .binaryTarget(
            name: "OtplessEventIO",
            url: "https://github.com/otpless-tech/otpless-event-io-ios-release/releases/download/2.0.0/OtplessEventIO-2.0.0.xcframework.zip",
            checksum: "65e48de0bf294d85f3a8100a25b3bd2bbe397bead666155d3eccac386c3f979a"
        )
    ]
)
