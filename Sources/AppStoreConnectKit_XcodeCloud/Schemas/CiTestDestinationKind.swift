import Foundation

public struct CiTestDestinationKind: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var simulator: Self { Self(rawValue: "SIMULATOR") }
    public static var mac: Self { Self(rawValue: "MAC") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
