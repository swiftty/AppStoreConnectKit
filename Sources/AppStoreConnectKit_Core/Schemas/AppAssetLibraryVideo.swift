import Foundation

public struct AppAssetLibraryVideo: Hashable, Codable, Sendable {
    public var type: `Type` = .appAssetLibraryVideos

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appAssetLibraryVideos,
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

extension AppAssetLibraryVideo {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryVideos
    }

    public enum Attributes: Hashable, Codable, Sendable {
        case appAssetLibraryVideoAwaitingUploadAttributes(AppAssetLibraryVideoAwaitingUploadAttributes)

        case appAssetLibraryVideoUploadCompleteAttributes(AppAssetLibraryVideoUploadCompleteAttributes)

        case appAssetLibraryVideoFailedAttributes(AppAssetLibraryVideoFailedAttributes)

        case appAssetLibraryVideoCommonAttributes(AppAssetLibraryVideoCommonAttributes)

        case appAssetLibraryVideoReadyForReviewAttributes(AppAssetLibraryVideoReadyForReviewAttributes)

        case appAssetLibraryVideoWaitingForReviewAttributes(AppAssetLibraryVideoWaitingForReviewAttributes)

        case appAssetLibraryVideoInReviewAttributes(AppAssetLibraryVideoInReviewAttributes)

        case appAssetLibraryVideoAcceptedAttributes(AppAssetLibraryVideoAcceptedAttributes)

        case appAssetLibraryVideoApprovedAttributes(AppAssetLibraryVideoApprovedAttributes)

        case appAssetLibraryVideoRejectedAttributes(AppAssetLibraryVideoRejectedAttributes)

        case appAssetLibraryVideoArchivedAttributes(AppAssetLibraryVideoArchivedAttributes)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appAssetLibraryVideoAwaitingUploadAttributes(try AppAssetLibraryVideoAwaitingUploadAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryVideoUploadCompleteAttributes(try AppAssetLibraryVideoUploadCompleteAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryVideoFailedAttributes(try AppAssetLibraryVideoFailedAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryVideoCommonAttributes(try AppAssetLibraryVideoCommonAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryVideoReadyForReviewAttributes(try AppAssetLibraryVideoReadyForReviewAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryVideoWaitingForReviewAttributes(try AppAssetLibraryVideoWaitingForReviewAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryVideoInReviewAttributes(try AppAssetLibraryVideoInReviewAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryVideoAcceptedAttributes(try AppAssetLibraryVideoAcceptedAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryVideoApprovedAttributes(try AppAssetLibraryVideoApprovedAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryVideoRejectedAttributes(try AppAssetLibraryVideoRejectedAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryVideoArchivedAttributes(try AppAssetLibraryVideoArchivedAttributes(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appAssetLibraryVideoAwaitingUploadAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryVideoUploadCompleteAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryVideoFailedAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryVideoCommonAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryVideoReadyForReviewAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryVideoWaitingForReviewAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryVideoInReviewAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryVideoAcceptedAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryVideoApprovedAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryVideoRejectedAttributes(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryVideoArchivedAttributes(let value):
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

extension AppAssetLibraryVideo.Relationships {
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

extension AppAssetLibraryVideo.Relationships.Placements {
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

extension AppAssetLibraryVideo.Relationships.Placements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
