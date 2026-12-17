import Foundation

public struct ChecksumAlgorithm: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var md5: Self { Self(rawValue: "MD5") }
    public static var sha256: Self { Self(rawValue: "SHA_256") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
