import Foundation

public struct Platform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var iOS: Self { Self(rawValue: "IOS") }
    public static var macOS: Self { Self(rawValue: "MAC_OS") }
    public static var tvOS: Self { Self(rawValue: "TV_OS") }
    public static var visionOS: Self { Self(rawValue: "VISION_OS") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
