import Foundation

public struct CiGitRefKind: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var branch: Self { Self(rawValue: "BRANCH") }
    public static var tag: Self { Self(rawValue: "TAG") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
