import Foundation

public struct BuildAudienceType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var internalOnly: Self { Self(rawValue: "INTERNAL_ONLY") }
    public static var appStoreEligible: Self { Self(rawValue: "APP_STORE_ELIGIBLE") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
