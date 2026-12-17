import Foundation

public struct AppAssetLibraryAssetCategory: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var creativeAssets: Self { Self(rawValue: "CREATIVE_ASSETS") }
    public static var appScreenshotsAndPreviews: Self { Self(rawValue: "APP_SCREENSHOTS_AND_PREVIEWS") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
