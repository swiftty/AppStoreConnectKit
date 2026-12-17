import Foundation

public struct DiagnosticInsightDirection: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var up: Self { Self(rawValue: "UP") }
    public static var down: Self { Self(rawValue: "DOWN") }
    public static var undefined: Self { Self(rawValue: "UNDEFINED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
