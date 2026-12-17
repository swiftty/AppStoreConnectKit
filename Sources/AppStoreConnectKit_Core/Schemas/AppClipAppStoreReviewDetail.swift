import Foundation

public struct AppClipAppStoreReviewDetail: Hashable, Codable, Sendable {
    public var type: `Type` = .appClipAppStoreReviewDetails

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appClipAppStoreReviewDetails,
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

extension AppClipAppStoreReviewDetail {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipAppStoreReviewDetails
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var invocationUrls: [URL]?

        public init(invocationUrls: [URL]? = nil) {
            self.invocationUrls = invocationUrls
        }

        private enum CodingKeys: String, CodingKey {
            case invocationUrls
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appClipDefaultExperience: AppClipDefaultExperience?

        public init(appClipDefaultExperience: AppClipDefaultExperience? = nil) {
            self.appClipDefaultExperience = appClipDefaultExperience
        }

        private enum CodingKeys: String, CodingKey {
            case appClipDefaultExperience
        }
    }
}

extension AppClipAppStoreReviewDetail.Relationships {
    public struct AppClipDefaultExperience: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppClipAppStoreReviewDetail.Relationships.AppClipDefaultExperience {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipDefaultExperiences

        public var id: String

        public init(
            type: `Type` = .appClipDefaultExperiences,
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

extension AppClipAppStoreReviewDetail.Relationships.AppClipDefaultExperience.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperiences
    }
}
