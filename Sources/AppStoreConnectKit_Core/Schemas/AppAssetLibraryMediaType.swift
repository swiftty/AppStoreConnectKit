import Foundation

public struct AppAssetLibraryMediaType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var image: Self { Self(rawValue: "IMAGE") }
    public static var video: Self { Self(rawValue: "VIDEO") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
