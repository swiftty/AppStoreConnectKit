import Foundation

public struct CiActionType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var build: Self { Self(rawValue: "BUILD") }
    public static var analyze: Self { Self(rawValue: "ANALYZE") }
    public static var test: Self { Self(rawValue: "TEST") }
    public static var archive: Self { Self(rawValue: "ARCHIVE") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
