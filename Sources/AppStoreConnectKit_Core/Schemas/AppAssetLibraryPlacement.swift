import Foundation

public struct AppAssetLibraryPlacement: Hashable, Codable, Sendable {
    public var type: `Type` = .appAssetLibraryPlacements

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appAssetLibraryPlacements,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension AppAssetLibraryPlacement {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var mediaType: AppAssetLibraryMediaType?

        public var placementType: AppAssetLibraryPlacementType?

        public var placementGroup: String?

        public var createdDate: String?

        public var lastModifiedDate: String?

        public var state: AppAssetLibraryPlacementState?

        public var stateDetails: [StateDetail]?

        public init(
            mediaType: AppAssetLibraryMediaType? = nil,
            placementType: AppAssetLibraryPlacementType? = nil,
            placementGroup: String? = nil,
            createdDate: String? = nil,
            lastModifiedDate: String? = nil,
            state: AppAssetLibraryPlacementState? = nil,
            stateDetails: [StateDetail]? = nil
        ) {
            self.mediaType = mediaType
            self.placementType = placementType
            self.placementGroup = placementGroup
            self.createdDate = createdDate
            self.lastModifiedDate = lastModifiedDate
            self.state = state
            self.stateDetails = stateDetails
        }

        private enum CodingKeys: String, CodingKey {
            case mediaType
            case placementType
            case placementGroup
            case createdDate
            case lastModifiedDate
            case state
            case stateDetails
        }
    }

    public enum Relationships: Hashable, Codable, Sendable {
        case appAssetLibraryPlacementImageRelationships(AppAssetLibraryPlacementImageRelationships)

        case appAssetLibraryPlacementVideoRelationships(AppAssetLibraryPlacementVideoRelationships)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appAssetLibraryPlacementImageRelationships(try AppAssetLibraryPlacementImageRelationships(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryPlacementVideoRelationships(try AppAssetLibraryPlacementVideoRelationships(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appAssetLibraryPlacementImageRelationships(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryPlacementVideoRelationships(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
