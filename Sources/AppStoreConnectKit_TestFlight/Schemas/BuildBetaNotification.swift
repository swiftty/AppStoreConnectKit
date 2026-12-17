import Foundation
import AppStoreConnectKit_Core

public struct BuildBetaNotification: Hashable, Codable, Sendable {
    public var type: `Type` = .buildBetaNotifications

    public var id: String

    public var links: ResourceLinks?

    public init(
        type: `Type` = .buildBetaNotifications,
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

extension BuildBetaNotification {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildBetaNotifications
    }
}
