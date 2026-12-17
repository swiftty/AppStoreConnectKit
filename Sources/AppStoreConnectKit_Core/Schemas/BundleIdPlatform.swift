import Foundation

public struct BundleIdPlatform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var iOS: Self { Self(rawValue: "IOS") }
    public static var macOS: Self { Self(rawValue: "MAC_OS") }
    public static var universal: Self { Self(rawValue: "UNIVERSAL") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
