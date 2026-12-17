import Foundation

public struct BuildBundleType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var app: Self { Self(rawValue: "APP") }
    public static var appClip: Self { Self(rawValue: "APP_CLIP") }
    public static var watchApp: Self { Self(rawValue: "WATCH_APP") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
