import Foundation

public struct CiTestStatus: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var success: Self { Self(rawValue: "SUCCESS") }
    public static var failure: Self { Self(rawValue: "FAILURE") }
    public static var mixed: Self { Self(rawValue: "MIXED") }
    public static var skipped: Self { Self(rawValue: "SKIPPED") }
    public static var expectedFailure: Self { Self(rawValue: "EXPECTED_FAILURE") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
