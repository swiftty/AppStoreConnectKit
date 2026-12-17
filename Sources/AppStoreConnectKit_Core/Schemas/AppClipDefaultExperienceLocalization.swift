import Foundation

public struct AppClipDefaultExperienceLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .appClipDefaultExperienceLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appClipDefaultExperienceLocalizations,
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

extension AppClipDefaultExperienceLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperienceLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String?

        public var subtitle: String?

        public init(
            locale: String? = nil,
            subtitle: String? = nil
        ) {
            self.locale = locale
            self.subtitle = subtitle
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case subtitle
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appClipDefaultExperience: AppClipDefaultExperience?

        public var appClipHeaderImage: AppClipHeaderImage?

        public init(
            appClipDefaultExperience: AppClipDefaultExperience? = nil,
            appClipHeaderImage: AppClipHeaderImage? = nil
        ) {
            self.appClipDefaultExperience = appClipDefaultExperience
            self.appClipHeaderImage = appClipHeaderImage
        }

        private enum CodingKeys: String, CodingKey {
            case appClipDefaultExperience
            case appClipHeaderImage
        }
    }
}

extension AppClipDefaultExperienceLocalization.Relationships {
    public struct AppClipDefaultExperience: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppClipHeaderImage: Hashable, Codable, Sendable {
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

extension AppClipDefaultExperienceLocalization.Relationships.AppClipDefaultExperience {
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

extension AppClipDefaultExperienceLocalization.Relationships.AppClipDefaultExperience.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperiences
    }
}

extension AppClipDefaultExperienceLocalization.Relationships.AppClipHeaderImage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipHeaderImages

        public var id: String

        public init(
            type: `Type` = .appClipHeaderImages,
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

extension AppClipDefaultExperienceLocalization.Relationships.AppClipHeaderImage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipHeaderImages
    }
}
