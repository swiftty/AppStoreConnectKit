import Foundation

public struct AppAssetLibraryFeature: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var appStoreVersions: Self { Self(rawValue: "APP_STORE_VERSIONS") }
    public static var customProductPages: Self { Self(rawValue: "CUSTOM_PRODUCT_PAGES") }
    public static var productPageOptimizations: Self { Self(rawValue: "PRODUCT_PAGE_OPTIMIZATIONS") }
    public static var inAppEvents: Self { Self(rawValue: "IN_APP_EVENTS") }
    public static var inAppPurchases: Self { Self(rawValue: "IN_APP_PURCHASES") }
    public static var subscriptions: Self { Self(rawValue: "SUBSCRIPTIONS") }
    public static var retentionMessaging: Self { Self(rawValue: "RETENTION_MESSAGING") }
    public static var gameCenter: Self { Self(rawValue: "GAME_CENTER") }
    public static var appClips: Self { Self(rawValue: "APP_CLIPS") }
    public static var appleAds: Self { Self(rawValue: "APPLE_ADS") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
