import Foundation

public struct CiCompletionStatus: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var succeeded: Self { Self(rawValue: "SUCCEEDED") }
    public static var failed: Self { Self(rawValue: "FAILED") }
    public static var errored: Self { Self(rawValue: "ERRORED") }
    public static var canceled: Self { Self(rawValue: "CANCELED") }
    public static var skipped: Self { Self(rawValue: "SKIPPED") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
