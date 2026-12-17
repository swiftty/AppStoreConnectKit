import Foundation

public struct CiExecutionProgress: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var pending: Self { Self(rawValue: "PENDING") }
    public static var running: Self { Self(rawValue: "RUNNING") }
    public static var complete: Self { Self(rawValue: "COMPLETE") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
