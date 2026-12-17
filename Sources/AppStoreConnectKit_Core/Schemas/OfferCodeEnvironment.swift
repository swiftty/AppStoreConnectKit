import Foundation

public struct OfferCodeEnvironment: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var production: Self { Self(rawValue: "PRODUCTION") }
    public static var sandbox: Self { Self(rawValue: "SANDBOX") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
