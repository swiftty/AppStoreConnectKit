import Foundation

public struct AppCustomProductPage: Hashable, Codable, Sendable {
    public var type: `Type` = .appCustomProductPages

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appCustomProductPages,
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

extension AppCustomProductPage {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var url: URL?

        public var visible: Bool?

        public init(
            name: String? = nil,
            url: URL? = nil,
            visible: Bool? = nil
        ) {
            self.name = name
            self.url = url
            self.visible = visible
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case url
            case visible
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var appCustomProductPageVersions: AppCustomProductPageVersions?

        public init(
            app: App? = nil,
            appCustomProductPageVersions: AppCustomProductPageVersions? = nil
        ) {
            self.app = app
            self.appCustomProductPageVersions = appCustomProductPageVersions
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case appCustomProductPageVersions
        }
    }
}

extension AppCustomProductPage.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppCustomProductPageVersions: Hashable, Codable, Sendable {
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

extension AppCustomProductPage.Relationships.App {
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

extension AppCustomProductPage.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension AppCustomProductPage.Relationships.AppCustomProductPageVersions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPageVersions

        public var id: String

        public init(
            type: `Type` = .appCustomProductPageVersions,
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

extension AppCustomProductPage.Relationships.AppCustomProductPageVersions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageVersions
    }
}
