import Foundation
import AppStoreConnectKit_Core

public struct AppAssetLibraryPlacementOrderingRequest: Hashable, Codable, Sendable {
    public var type: `Type` = .appAssetLibraryPlacementOrderingRequests

    public var id: String

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appAssetLibraryPlacementOrderingRequests,
        id: String,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case relationships
        case links
    }
}

extension AppAssetLibraryPlacementOrderingRequest {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacementOrderingRequests
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var orderedPlacements: OrderedPlacements?

        public init(orderedPlacements: OrderedPlacements? = nil) {
            self.orderedPlacements = orderedPlacements
        }

        private enum CodingKeys: String, CodingKey {
            case orderedPlacements
        }
    }
}

extension AppAssetLibraryPlacementOrderingRequest.Relationships {
    public struct OrderedPlacements: Hashable, Codable, Sendable {
        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case meta
            case data
        }
    }
}

extension AppAssetLibraryPlacementOrderingRequest.Relationships.OrderedPlacements {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryPlacements

        public var id: String

        public init(
            type: `Type` = .appAssetLibraryPlacements,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension AppAssetLibraryPlacementOrderingRequest.Relationships.OrderedPlacements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
