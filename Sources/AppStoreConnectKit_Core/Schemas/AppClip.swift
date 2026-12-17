import Foundation

public struct AppClip: Hashable, Codable, Sendable {
    public var type: `Type` = .appClips

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appClips,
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

extension AppClip {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClips
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var bundleId: String?

        public init(bundleId: String? = nil) {
            self.bundleId = bundleId
        }

        private enum CodingKeys: String, CodingKey {
            case bundleId
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var appClipDefaultExperiences: AppClipDefaultExperiences?

        public var appClipAdvancedExperiences: AppClipAdvancedExperiences?

        public init(
            app: App? = nil,
            appClipDefaultExperiences: AppClipDefaultExperiences? = nil,
            appClipAdvancedExperiences: AppClipAdvancedExperiences? = nil
        ) {
            self.app = app
            self.appClipDefaultExperiences = appClipDefaultExperiences
            self.appClipAdvancedExperiences = appClipAdvancedExperiences
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case appClipDefaultExperiences
            case appClipAdvancedExperiences
        }
    }
}

extension AppClip.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppClipDefaultExperiences: Hashable, Codable, Sendable {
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

    public struct AppClipAdvancedExperiences: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension AppClip.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension AppClip.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension AppClip.Relationships.AppClipDefaultExperiences {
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

extension AppClip.Relationships.AppClipDefaultExperiences.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipDefaultExperiences
    }
}
