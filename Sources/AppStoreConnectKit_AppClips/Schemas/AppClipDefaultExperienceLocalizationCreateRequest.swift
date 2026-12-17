import Foundation

public struct AppClipDefaultExperienceLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppClipDefaultExperienceLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appClipDefaultExperienceLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appClipDefaultExperienceLocalizations,
            attributes: Attributes,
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

extension AppClipDefaultExperienceLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperienceLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String

        public var subtitle: String?

        public init(
            locale: String,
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
        public var appClipDefaultExperience: AppClipDefaultExperience

        public init(appClipDefaultExperience: AppClipDefaultExperience) {
            self.appClipDefaultExperience = appClipDefaultExperience
        }

        private enum CodingKeys: String, CodingKey {
            case appClipDefaultExperience
        }
    }
}

extension AppClipDefaultExperienceLocalizationCreateRequest.DataValue.Relationships {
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

extension AppClipDefaultExperienceLocalizationCreateRequest.DataValue.Relationships.AppClipDefaultExperience {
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

extension AppClipDefaultExperienceLocalizationCreateRequest.DataValue.Relationships.AppClipDefaultExperience.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperiences
    }
}
