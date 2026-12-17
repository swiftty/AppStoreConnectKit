import Foundation

public struct BetaInviteType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var email: Self { Self(rawValue: "EMAIL") }
    public static var publicLink: Self { Self(rawValue: "PUBLIC_LINK") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
