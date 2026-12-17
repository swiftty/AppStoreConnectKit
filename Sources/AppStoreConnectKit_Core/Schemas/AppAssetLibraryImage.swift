import Foundation

public struct AppAssetLibraryImage: Hashable, Codable, Sendable {
    public var type: `Type` = .appAssetLibraryImages

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appAssetLibraryImages,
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

extension AppAssetLibraryImage {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryImages
    }

    public enum Attributes: Hashable, Codable, Sendable {
        case appAssetLibraryImageAwaitingUploadAttributes(AppAssetLibraryImageAwaitingUploadAttributes)

        case appAssetLibraryImageUploadCompleteAttributes(AppAssetLibraryImageUploadCompleteAttributes)

        case appAssetLibraryImageFailedAttributes(AppAssetLibraryImageFailedAttributes)

        case appAssetLibraryImageCommonAttributes(AppAssetLibraryImageCommonAttributes)

        case appAssetLibraryImageReadyForReviewAttributes(AppAssetLibraryImageReadyForReviewAttributes)

        case appAssetLibraryImageWaitingForReviewAttributes(AppAssetLibraryImageWaitingForReviewAttributes)

        case appAssetLibraryImageInReviewAttributes(AppAssetLibraryImageInReviewAttributes)

        case appAssetLibraryImageAcceptedAttributes(AppAssetLibraryImageAcceptedAttributes)

        case appAssetLibraryImageApprovedAttributes(AppAssetLibraryImageApprovedAttributes)

        case appAssetLibraryImageRejectedAttributes(AppAssetLibraryImageRejectedAttributes)

        case appAssetLibraryImageArchivedAttributes(AppAssetLibraryImageArchivedAttributes)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appAssetLibraryImageAwaitingUploadAttributes(try AppAssetLibraryImageAwaitingUploadAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryImageUploadCompleteAttributes(try AppAssetLibraryImageUploadCompleteAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryImageFailedAttributes(try AppAssetLibraryImageFailedAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryImageCommonAttributes(try AppAssetLibraryImageCommonAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryImageReadyForReviewAttributes(try AppAssetLibraryImageReadyForReviewAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryImageWaitingForReviewAttributes(try AppAssetLibraryImageWaitingForReviewAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryImageInReviewAttributes(try AppAssetLibraryImageInReviewAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryImageAcceptedAttributes(try AppAssetLibraryImageAcceptedAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryImageApprovedAttributes(try AppAssetLibraryImageApprovedAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryImageRejectedAttributes(try AppAssetLibraryImageRejectedAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryImageArchivedAttributes(try AppAssetLibraryImageArchivedAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appAssetLibraryImageAwaitingUploadAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryImageUploadCompleteAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryImageFailedAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryImageCommonAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryImageReadyForReviewAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryImageWaitingForReviewAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryImageInReviewAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryImageAcceptedAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryImageApprovedAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryImageRejectedAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryImageArchivedAttributes(let value):
                try value.encode(to: encoder)
            }
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var placements: Placements?

        public init(placements: Placements? = nil) {
            self.placements = placements
        }

        private enum CodingKeys: String, CodingKey {
            case placements
        }
    }
}

extension AppAssetLibraryImage.Relationships {
    public struct Placements: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }
}

extension AppAssetLibraryImage.Relationships.Placements {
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

extension AppAssetLibraryImage.Relationships.Placements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
