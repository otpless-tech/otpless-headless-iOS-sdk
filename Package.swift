// swift-tools-version: 5.9
// Public Package.swift for the BINARY OtplessBM release. Rendered by release/make-release.sh
// (the version, checksum and repo name are filled in) and published to the public repo(s).
import PackageDescription

let package = Package(
    name: "OtplessBM",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        // Core: the prebuilt binary + its privacy manifest
        .library(name: "OtplessBM", targets: ["OtplessBM", "OtplessBMResources"]),
        // Optional add-ons: only apps that add them get the Facebook / Google SDKs
        .library(name: "OtplessBMFacebook", targets: ["OtplessBMFacebook"]),
        .library(name: "OtplessBMGoogle", targets: ["OtplessBMGoogle"]),
    ],
    dependencies: [
        .package(url: "https://github.com/facebook/facebook-ios-sdk.git", "17.0.0"..<"20.0.0"),
        .package(url: "https://github.com/google/GoogleSignIn-iOS.git", "9.0.0"..<"11.0.0"),
    ],
    targets: [
        .binaryTarget(
            name: "OtplessBM",
            url: "https://github.com/otpless-tech/otpless-headless-iOS-sdk/releases/download/4.0.1/OtplessBM-4.0.1.xcframework.zip",
            checksum: "86212ad43a7f2e8b674537d823130438b94637e0951d85534c3221349b5071e8"
        ),
        // Carries Apple's privacy manifest for the binary (a static binary target can't carry resources)
        .target(
            name: "OtplessBMResources",
            path: "Sources/OtplessBMResources",
            resources: [.copy("PrivacyInfo.xcprivacy")]
        ),
        .target(
            name: "OtplessBMFacebook",
            dependencies: [
                "OtplessBM",
                .product(name: "FacebookCore", package: "facebook-ios-sdk"),
                .product(name: "FacebookLogin", package: "facebook-ios-sdk"),
            ],
            path: "Addons/OtplessBMFacebook"
        ),
        .target(
            name: "OtplessBMGoogle",
            dependencies: [
                "OtplessBM",
                .product(name: "GoogleSignIn", package: "GoogleSignIn-iOS"),
            ],
            path: "Addons/OtplessBMGoogle"
        ),
    ]
)
