import Foundation

public struct BackgroundAssetVersionState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var awaitingUpload: Self { Self(rawValue: "AWAITING_UPLOAD") }
    public static var processing: Self { Self(rawValue: "PROCESSING") }
    public static var failed: Self { Self(rawValue: "FAILED") }
    public static var complete: Self { Self(rawValue: "COMPLETE") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
