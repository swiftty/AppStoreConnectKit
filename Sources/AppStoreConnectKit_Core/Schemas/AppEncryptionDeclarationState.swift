import Foundation

public struct AppEncryptionDeclarationState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var created: Self { Self(rawValue: "CREATED") }
    public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
    public static var approved: Self { Self(rawValue: "APPROVED") }
    public static var rejected: Self { Self(rawValue: "REJECTED") }
    public static var invalid: Self { Self(rawValue: "INVALID") }
    public static var expired: Self { Self(rawValue: "EXPIRED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
