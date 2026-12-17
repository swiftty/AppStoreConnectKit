import Foundation

public struct KidsAgeBand: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var fiveAndUnder: Self { Self(rawValue: "FIVE_AND_UNDER") }
    public static var sixToEight: Self { Self(rawValue: "SIX_TO_EIGHT") }
    public static var nineToEleven: Self { Self(rawValue: "NINE_TO_ELEVEN") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
