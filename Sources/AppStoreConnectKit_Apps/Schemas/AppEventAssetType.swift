import Foundation

public struct AppEventAssetType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var eventCard: Self { Self(rawValue: "EVENT_CARD") }
    public static var eventDetailsPage: Self { Self(rawValue: "EVENT_DETAILS_PAGE") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
