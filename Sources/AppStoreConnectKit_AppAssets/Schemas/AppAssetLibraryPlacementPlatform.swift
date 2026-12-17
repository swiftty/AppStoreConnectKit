import Foundation

public struct AppAssetLibraryPlacementPlatform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var iphoneAppStore: Self { Self(rawValue: "IPHONE_APP_STORE") }
    public static var ipadAppStore: Self { Self(rawValue: "IPAD_APP_STORE") }
    public static var watchAppStore: Self { Self(rawValue: "WATCH_APP_STORE") }
    public static var imessageAppStore: Self { Self(rawValue: "IMESSAGE_APP_STORE") }
    public static var visionProAppStore: Self { Self(rawValue: "VISION_PRO_APP_STORE") }
    public static var macAppStore: Self { Self(rawValue: "MAC_APP_STORE") }
    public static var tvAppStore: Self { Self(rawValue: "TV_APP_STORE") }
    public static var `any`: Self { Self(rawValue: "ANY") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
