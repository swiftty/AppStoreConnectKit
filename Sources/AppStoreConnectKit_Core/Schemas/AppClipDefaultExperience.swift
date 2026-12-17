import Foundation

public struct AppClipDefaultExperience: Hashable, Codable, Sendable {
    public var type: `Type` = .appClipDefaultExperiences

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appClipDefaultExperiences,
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

extension AppClipDefaultExperience {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperiences
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var action: AppClipAction?

        public init(action: AppClipAction? = nil) {
            self.action = action
        }

        private enum CodingKeys: String, CodingKey {
            case action
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appClip: AppClip?

        public var releaseWithAppStoreVersion: ReleaseWithAppStoreVersion?

        public var appClipDefaultExperienceLocalizations: AppClipDefaultExperienceLocalizations?

        public var appClipAppStoreReviewDetail: AppClipAppStoreReviewDetail?

        public init(
            appClip: AppClip? = nil,
            releaseWithAppStoreVersion: ReleaseWithAppStoreVersion? = nil,
            appClipDefaultExperienceLocalizations: AppClipDefaultExperienceLocalizations? = nil,
            appClipAppStoreReviewDetail: AppClipAppStoreReviewDetail? = nil
        ) {
            self.appClip = appClip
            self.releaseWithAppStoreVersion = releaseWithAppStoreVersion
            self.appClipDefaultExperienceLocalizations = appClipDefaultExperienceLocalizations
            self.appClipAppStoreReviewDetail = appClipAppStoreReviewDetail
        }

        private enum CodingKeys: String, CodingKey {
            case appClip
            case releaseWithAppStoreVersion
            case appClipDefaultExperienceLocalizations
            case appClipAppStoreReviewDetail
        }
    }
}

extension AppClipDefaultExperience.Relationships {
    public struct AppClip: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct ReleaseWithAppStoreVersion: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct AppClipDefaultExperienceLocalizations: Hashable, Codable, Sendable {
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

    public struct AppClipAppStoreReviewDetail: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }
}

extension AppClipDefaultExperience.Relationships.AppClip {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClips

        public var id: String

        public init(
            type: `Type` = .appClips,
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

extension AppClipDefaultExperience.Relationships.AppClip.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClips
    }
}

extension AppClipDefaultExperience.Relationships.ReleaseWithAppStoreVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersions

        public var id: String

        public init(
            type: `Type` = .appStoreVersions,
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

extension AppClipDefaultExperience.Relationships.ReleaseWithAppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension AppClipDefaultExperience.Relationships.AppClipDefaultExperienceLocalizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipDefaultExperienceLocalizations

        public var id: String

        public init(
            type: `Type` = .appClipDefaultExperienceLocalizations,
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

extension AppClipDefaultExperience.Relationships.AppClipDefaultExperienceLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperienceLocalizations
    }
}

extension AppClipDefaultExperience.Relationships.AppClipAppStoreReviewDetail {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipAppStoreReviewDetails

        public var id: String

        public init(
            type: `Type` = .appClipAppStoreReviewDetails,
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

extension AppClipDefaultExperience.Relationships.AppClipAppStoreReviewDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipAppStoreReviewDetails
    }
}
