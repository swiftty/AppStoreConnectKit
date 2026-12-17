import Foundation

public struct AppCustomProductPageLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppCustomProductPageLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPageLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appCustomProductPageLocalizations,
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

extension AppCustomProductPageLocalizationCreateRequest.DataValue {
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
        public var appCustomProductPageVersion: AppCustomProductPageVersion

        public var placements: Placements?

        public init(
            appCustomProductPageVersion: AppCustomProductPageVersion,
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

extension AppCustomProductPageLocalizationCreateRequest.DataValue.Relationships {
    public struct AppCustomProductPageVersion: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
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

extension AppCustomProductPageLocalizationCreateRequest.DataValue.Relationships.AppCustomProductPageVersion {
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

extension AppCustomProductPageLocalizationCreateRequest.DataValue.Relationships.AppCustomProductPageVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageVersions
    }
}

extension AppCustomProductPageLocalizationCreateRequest.DataValue.Relationships.Placements {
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

extension AppCustomProductPageLocalizationCreateRequest.DataValue.Relationships.Placements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
