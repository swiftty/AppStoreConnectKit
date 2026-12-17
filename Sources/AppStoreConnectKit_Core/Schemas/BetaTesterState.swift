import Foundation

public struct BetaTesterState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var notInvited: Self { Self(rawValue: "NOT_INVITED") }
    public static var invited: Self { Self(rawValue: "INVITED") }
    public static var accepted: Self { Self(rawValue: "ACCEPTED") }
    public static var installed: Self { Self(rawValue: "INSTALLED") }
    public static var revoked: Self { Self(rawValue: "REVOKED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
