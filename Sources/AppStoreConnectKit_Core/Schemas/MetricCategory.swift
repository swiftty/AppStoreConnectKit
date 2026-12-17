import Foundation

public struct MetricCategory: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var hang: Self { Self(rawValue: "HANG") }
    public static var launch: Self { Self(rawValue: "LAUNCH") }
    public static var memory: Self { Self(rawValue: "MEMORY") }
    public static var disk: Self { Self(rawValue: "DISK") }
    public static var battery: Self { Self(rawValue: "BATTERY") }
    public static var termination: Self { Self(rawValue: "TERMINATION") }
    public static var animation: Self { Self(rawValue: "ANIMATION") }
    public static var storage: Self { Self(rawValue: "STORAGE") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
