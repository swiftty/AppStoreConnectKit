import Foundation

public struct AppEventLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppEventLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEventLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appEventLocalizations,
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

extension AppEventLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String

        public var name: String?

        public var shortDescription: String?

        public var longDescription: String?

        public init(
            locale: String,
            name: String? = nil,
            shortDescription: String? = nil,
            longDescription: String? = nil
        ) {
            self.locale = locale
            self.name = name
            self.shortDescription = shortDescription
            self.longDescription = longDescription
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case name
            case shortDescription
            case longDescription
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appEvent: AppEvent

        public var placements: Placements?

        public init(
            appEvent: AppEvent,
            placements: Placements? = nil
        ) {
            self.appEvent = appEvent
            self.placements = placements
        }

        private enum CodingKeys: String, CodingKey {
            case appEvent
            case placements
        }
    }
}

extension AppEventLocalizationCreateRequest.DataValue.Relationships {
    public struct AppEvent: Hashable, Codable, Sendable {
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

extension AppEventLocalizationCreateRequest.DataValue.Relationships.AppEvent {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEvents

        public var id: String

        public init(
            type: `Type` = .appEvents,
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

extension AppEventLocalizationCreateRequest.DataValue.Relationships.AppEvent.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEvents
    }
}

extension AppEventLocalizationCreateRequest.DataValue.Relationships.Placements {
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

extension AppEventLocalizationCreateRequest.DataValue.Relationships.Placements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
