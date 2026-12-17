import Foundation

public struct DeviceConnectionType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var wifi: Self { Self(rawValue: "WIFI") }
    public static var mobileData: Self { Self(rawValue: "MOBILE_DATA") }
    public static var wire: Self { Self(rawValue: "WIRE") }
    public static var unknown: Self { Self(rawValue: "UNKNOWN") }
    public static var none: Self { Self(rawValue: "NONE") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
