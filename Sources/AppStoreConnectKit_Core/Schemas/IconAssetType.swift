import Foundation

public struct IconAssetType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var appStore: Self { Self(rawValue: "APP_STORE") }
    public static var messagesAppStore: Self { Self(rawValue: "MESSAGES_APP_STORE") }
    public static var watchAppStore: Self { Self(rawValue: "WATCH_APP_STORE") }
    public static var tvOSHomeScreen: Self { Self(rawValue: "TV_OS_HOME_SCREEN") }
    public static var tvOSTopShelf: Self { Self(rawValue: "TV_OS_TOP_SHELF") }
    public static var alternateExperiment: Self { Self(rawValue: "ALTERNATE_EXPERIMENT") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
