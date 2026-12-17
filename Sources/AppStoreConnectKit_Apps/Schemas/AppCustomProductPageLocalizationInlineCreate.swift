import Foundation

public struct AppCustomProductPageLocalizationInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .appCustomProductPageLocalizations

    public var id: String?

    public var attributes: Attributes

    public var relationships: Relationships?

    public init(
        type: `Type` = .appCustomProductPageLocalizations,
        id: String? = nil,
        attributes: Attributes,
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

extension AppCustomProductPageLocalizationInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String

        public var promotionalText: String?

        public init(
            locale: String,
            promotionalText: String? = nil
        ) {
            self.locale = locale
            self.promotionalText = promotionalText
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case promotionalText
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appCustomProductPageVersion: AppCustomProductPageVersion?

        public var placements: Placements?

        public init(
            appCustomProductPageVersion: AppCustomProductPageVersion? = nil,
            placements: Placements? = nil
        ) {
            self.appCustomProductPageVersion = appCustomProductPageVersion
            self.placements = placements
        }

        private enum CodingKeys: String, CodingKey {
            case appCustomProductPageVersion
            case placements
        }
    }
}

extension AppCustomProductPageLocalizationInlineCreate.Relationships {
    public struct AppCustomProductPageVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Placements: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppCustomProductPageLocalizationInlineCreate.Relationships.AppCustomProductPageVersion {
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

extension AppCustomProductPageLocalizationInlineCreate.Relationships.AppCustomProductPageVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageVersions
    }
}

extension AppCustomProductPageLocalizationInlineCreate.Relationships.Placements {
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

extension AppCustomProductPageLocalizationInlineCreate.Relationships.Placements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
