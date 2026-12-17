import Foundation

public struct SubscriptionStatusUrlVersion: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var v1: Self { Self(rawValue: "V1") }
    public static var v2: Self { Self(rawValue: "V2") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
