import Foundation

public struct PhasedReleaseState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var inactive: Self { Self(rawValue: "INACTIVE") }
    public static var active: Self { Self(rawValue: "ACTIVE") }
    public static var paused: Self { Self(rawValue: "PAUSED") }
    public static var complete: Self { Self(rawValue: "COMPLETE") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
