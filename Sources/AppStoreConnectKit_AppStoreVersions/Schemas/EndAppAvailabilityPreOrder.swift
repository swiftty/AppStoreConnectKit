import Foundation
import AppStoreConnectKit_Core

public struct EndAppAvailabilityPreOrder: Hashable, Codable, Sendable {
    public var type: `Type` = .endAppAvailabilityPreOrders

    public var id: String

    public var links: ResourceLinks?

    public init(
        type: `Type` = .endAppAvailabilityPreOrders,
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

extension EndAppAvailabilityPreOrder {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case endAppAvailabilityPreOrders
    }
}
