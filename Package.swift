// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "AppStoreConnectKit",
    platforms: [
        .macOS(.v12), .iOS(.v16), .tvOS(.v16), .visionOS(.v26)
    ],
    products: [
        .library(
            name: "AppStoreConnectKit",
            targets: ["AppStoreConnectKit"]
        ),
        .library(
            name: "AppStoreConnectKit_Core",
            targets: ["AppStoreConnectKit_Core"]
        ),
        .library(
            name: "AppStoreConnectKitRuntime",
            targets: ["AppStoreConnectKitRuntime"]
        ),
        .library(
            name: "AppStoreConnectKit_AlternativeDistribution",
            targets: ["AppStoreConnectKit_AlternativeDistribution"]
        ),
        .library(
            name: "AppStoreConnectKit_AppAssets",
            targets: ["AppStoreConnectKit_AppAssets"]
        ),
        .library(
            name: "AppStoreConnectKit_AppClips",
            targets: ["AppStoreConnectKit_AppClips"]
        ),
        .library(
            name: "AppStoreConnectKit_AppStoreVersions",
            targets: ["AppStoreConnectKit_AppStoreVersions"]
        ),
        .library(
            name: "AppStoreConnectKit_Apps",
            targets: ["AppStoreConnectKit_Apps"]
        ),
        .library(
            name: "AppStoreConnectKit_Builds",
            targets: ["AppStoreConnectKit_Builds"]
        ),
        .library(
            name: "AppStoreConnectKit_CustomerReviews",
            targets: ["AppStoreConnectKit_CustomerReviews"]
        ),
        .library(
            name: "AppStoreConnectKit_GameCenter",
            targets: ["AppStoreConnectKit_GameCenter"]
        ),
        .library(
            name: "AppStoreConnectKit_InAppPurchases",
            targets: ["AppStoreConnectKit_InAppPurchases"]
        ),
        .library(
            name: "AppStoreConnectKit_Provisioning",
            targets: ["AppStoreConnectKit_Provisioning"]
        ),
        .library(
            name: "AppStoreConnectKit_Reporting",
            targets: ["AppStoreConnectKit_Reporting"]
        ),
        .library(
            name: "AppStoreConnectKit_ReviewSubmissions",
            targets: ["AppStoreConnectKit_ReviewSubmissions"]
        ),
        .library(
            name: "AppStoreConnectKit_Subscriptions",
            targets: ["AppStoreConnectKit_Subscriptions"]
        ),
        .library(
            name: "AppStoreConnectKit_TestFlight",
            targets: ["AppStoreConnectKit_TestFlight"]
        ),
        .library(
            name: "AppStoreConnectKit_UsersAndAccess",
            targets: ["AppStoreConnectKit_UsersAndAccess"]
        ),
        .library(
            name: "AppStoreConnectKit_Webhooks",
            targets: ["AppStoreConnectKit_Webhooks"]
        ),
        .library(
            name: "AppStoreConnectKit_XcodeCloud",
            targets: ["AppStoreConnectKit_XcodeCloud"]
        ),
    ],
    targets: [
        .target(
            name: "AppStoreConnectKit",
            dependencies: [
                "AppStoreConnectKit_Core",
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_AlternativeDistribution",
                "AppStoreConnectKit_AppAssets",
                "AppStoreConnectKit_AppClips",
                "AppStoreConnectKit_AppStoreVersions",
                "AppStoreConnectKit_Apps",
                "AppStoreConnectKit_Builds",
                "AppStoreConnectKit_CustomerReviews",
                "AppStoreConnectKit_GameCenter",
                "AppStoreConnectKit_InAppPurchases",
                "AppStoreConnectKit_Provisioning",
                "AppStoreConnectKit_Reporting",
                "AppStoreConnectKit_ReviewSubmissions",
                "AppStoreConnectKit_Subscriptions",
                "AppStoreConnectKit_TestFlight",
                "AppStoreConnectKit_UsersAndAccess",
                "AppStoreConnectKit_Webhooks",
                "AppStoreConnectKit_XcodeCloud",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_Core"
        ),
        .target(
            name: "AppStoreConnectKitRuntime",
            dependencies: [
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_AlternativeDistribution",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_AppAssets",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_AppClips",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_AppStoreVersions",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_Apps",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_Builds",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_CustomerReviews",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_GameCenter",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_InAppPurchases",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_Provisioning",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_Reporting",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_ReviewSubmissions",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_Subscriptions",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_TestFlight",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_UsersAndAccess",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_Webhooks",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
        .target(
            name: "AppStoreConnectKit_XcodeCloud",
            dependencies: [
                "AppStoreConnectKitRuntime",
                "AppStoreConnectKit_Core",
            ]
        ),
    ]
)

package.products += [
    .library(
        name: "AppStoreConnectToken",
        targets: ["AppStoreConnectToken"],
    )
]

var dependencies: [Package.Dependency] = []
var cryptoProducts: [Target.Dependency] = []

#if canImport(CryptoKit)
#else
dependencies = [
    .package(name: "swift-crypto", url: "https://github.com/apple/swift-crypto.git", from: "5.3.0")
]
cryptoProducts = [
    .product(name: "Crypto", package: "swift-crypto", condition: .when(platforms: [.linux, .windows]))
]
#endif

package.dependencies += dependencies

package.targets += [
    .testTarget(
        name: "AppStoreConnectKitTests",
        dependencies: ["AppStoreConnectKit"],
    ),
    .target(
        name: "AppStoreConnectToken",
        dependencies: cryptoProducts,
    ),
    .testTarget(
        name: "AppStoreConnectTokenTests",
        dependencies: ["AppStoreConnectToken"],
    )
]
