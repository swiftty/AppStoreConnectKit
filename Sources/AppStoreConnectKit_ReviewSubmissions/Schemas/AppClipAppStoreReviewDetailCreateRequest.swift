import Foundation

public struct AppClipAppStoreReviewDetailCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppClipAppStoreReviewDetailCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipAppStoreReviewDetails

        public var attributes: Attributes?

        public var relationships: Relationships

        public init(
            type: `Type` = .appClipAppStoreReviewDetails,
            attributes: Attributes? = nil,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension AppClipAppStoreReviewDetailCreateRequest.DataValue {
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
        public var appClipDefaultExperience: AppClipDefaultExperience

        public init(appClipDefaultExperience: AppClipDefaultExperience) {
            self.appClipDefaultExperience = appClipDefaultExperience
        }

        private enum CodingKeys: String, CodingKey {
            case appClipDefaultExperience
        }
    }
}

extension AppClipAppStoreReviewDetailCreateRequest.DataValue.Relationships {
    public struct AppClipDefaultExperience: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppClipAppStoreReviewDetailCreateRequest.DataValue.Relationships.AppClipDefaultExperience {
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

extension AppClipAppStoreReviewDetailCreateRequest.DataValue.Relationships.AppClipDefaultExperience.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperiences
    }
}
