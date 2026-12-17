import Foundation

public struct DeviceFamily: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var iphone: Self { Self(rawValue: "IPHONE") }
    public static var ipad: Self { Self(rawValue: "IPAD") }
    public static var appleTv: Self { Self(rawValue: "APPLE_TV") }
    public static var appleWatch: Self { Self(rawValue: "APPLE_WATCH") }
    public static var mac: Self { Self(rawValue: "MAC") }
    public static var vision: Self { Self(rawValue: "VISION") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
