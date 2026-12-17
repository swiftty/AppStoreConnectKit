import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionPromotion: Hashable, Codable, Sendable {
    public var type: `Type` = .appStoreVersionPromotions

    public var id: String

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appStoreVersionPromotions,
        id: String,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case links
    }
}

extension AppStoreVersionPromotion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionPromotions
    }
}
