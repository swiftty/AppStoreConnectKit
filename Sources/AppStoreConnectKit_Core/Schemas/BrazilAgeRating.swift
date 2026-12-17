import Foundation

public struct BrazilAgeRating: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var l: Self { Self(rawValue: "L") }
    public static var ten: Self { Self(rawValue: "TEN") }
    public static var twelve: Self { Self(rawValue: "TWELVE") }
    public static var fourteen: Self { Self(rawValue: "FOURTEEN") }
    public static var sixteen: Self { Self(rawValue: "SIXTEEN") }
    public static var eighteen: Self { Self(rawValue: "EIGHTEEN") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
