import Foundation

public struct AppCustomProductPageVersionInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .appCustomProductPageVersions

    public var id: String?

    public var attributes: Attributes?

    public var relationships: Relationships?

    public init(
        type: `Type` = .appCustomProductPageVersions,
        id: String? = nil,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
    }
}

extension AppCustomProductPageVersionInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var deepLink: URL?

        public init(deepLink: URL? = nil) {
            self.deepLink = deepLink
        }

        private enum CodingKeys: String, CodingKey {
            case deepLink
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appCustomProductPage: AppCustomProductPage?

        public var appCustomProductPageLocalizations: AppCustomProductPageLocalizations?

        public init(
            appCustomProductPage: AppCustomProductPage? = nil,
            appCustomProductPageLocalizations: AppCustomProductPageLocalizations? = nil
        ) {
            self.appCustomProductPage = appCustomProductPage
            self.appCustomProductPageLocalizations = appCustomProductPageLocalizations
        }

        private enum CodingKeys: String, CodingKey {
            case appCustomProductPage
            case appCustomProductPageLocalizations
        }
    }
}

extension AppCustomProductPageVersionInlineCreate.Relationships {
    public struct AppCustomProductPage: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppCustomProductPageLocalizations: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppCustomProductPageVersionInlineCreate.Relationships.AppCustomProductPage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPages

        public var id: String

        public init(
            type: `Type` = .appCustomProductPages,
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

extension AppCustomProductPageVersionInlineCreate.Relationships.AppCustomProductPage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPages
    }
}

extension AppCustomProductPageVersionInlineCreate.Relationships.AppCustomProductPageLocalizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPageLocalizations

        public var id: String

        public init(
            type: `Type` = .appCustomProductPageLocalizations,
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

extension AppCustomProductPageVersionInlineCreate.Relationships.AppCustomProductPageLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageLocalizations
    }
}
