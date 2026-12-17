import Foundation
import AppStoreConnectKit_Core

public struct NominationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension NominationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .nominations

        public var id: String

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .nominations,
            id: String,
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
}

extension NominationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case nominations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var type: `Type`?

        public var description: String?

        public var submitted: Bool?

        public var archived: Bool?

        public var publishStartDate: String?

        public var publishEndDate: String?

        public var deviceFamilies: [DeviceFamily]?

        public var locales: [String]?

        public var supplementalMaterialsUris: [URL]?

        public var hasInAppEvents: Bool?

        public var launchInSelectMarketsFirst: Bool?

        public var notes: String?

        public var preOrderEnabled: Bool?

        public init(
            name: String? = nil,
            type: `Type`? = nil,
            description: String? = nil,
            submitted: Bool? = nil,
            archived: Bool? = nil,
            publishStartDate: String? = nil,
            publishEndDate: String? = nil,
            deviceFamilies: [DeviceFamily]? = nil,
            locales: [String]? = nil,
            supplementalMaterialsUris: [URL]? = nil,
            hasInAppEvents: Bool? = nil,
            launchInSelectMarketsFirst: Bool? = nil,
            notes: String? = nil,
            preOrderEnabled: Bool? = nil
        ) {
            self.name = name
            self.type = type
            self.description = description
            self.submitted = submitted
            self.archived = archived
            self.publishStartDate = publishStartDate
            self.publishEndDate = publishEndDate
            self.deviceFamilies = deviceFamilies
            self.locales = locales
            self.supplementalMaterialsUris = supplementalMaterialsUris
            self.hasInAppEvents = hasInAppEvents
            self.launchInSelectMarketsFirst = launchInSelectMarketsFirst
            self.notes = notes
            self.preOrderEnabled = preOrderEnabled
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case type
            case description
            case submitted
            case archived
            case publishStartDate
            case publishEndDate
            case deviceFamilies
            case locales
            case supplementalMaterialsUris
            case hasInAppEvents
            case launchInSelectMarketsFirst
            case notes
            case preOrderEnabled
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var relatedApps: RelatedApps?

        public var inAppEvents: InAppEvents?

        public var supportedTerritories: SupportedTerritories?

        public init(
            relatedApps: RelatedApps? = nil,
            inAppEvents: InAppEvents? = nil,
            supportedTerritories: SupportedTerritories? = nil
        ) {
            self.relatedApps = relatedApps
            self.inAppEvents = inAppEvents
            self.supportedTerritories = supportedTerritories
        }

        private enum CodingKeys: String, CodingKey {
            case relatedApps
            case inAppEvents
            case supportedTerritories
        }
    }
}

extension NominationUpdateRequest.DataValue.Attributes {
    public struct `Type`: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var appLaunch: Self { Self(rawValue: "APP_LAUNCH") }
        public static var appEnhancements: Self { Self(rawValue: "APP_ENHANCEMENTS") }
        public static var newContent: Self { Self(rawValue: "NEW_CONTENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension NominationUpdateRequest.DataValue.Relationships {
    public struct RelatedApps: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct InAppEvents: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct SupportedTerritories: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension NominationUpdateRequest.DataValue.Relationships.RelatedApps {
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

extension NominationUpdateRequest.DataValue.Relationships.RelatedApps.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension NominationUpdateRequest.DataValue.Relationships.InAppEvents {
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

extension NominationUpdateRequest.DataValue.Relationships.InAppEvents.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEvents
    }
}

extension NominationUpdateRequest.DataValue.Relationships.SupportedTerritories {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .territories

        public var id: String

        public init(
            type: `Type` = .territories,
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

extension NominationUpdateRequest.DataValue.Relationships.SupportedTerritories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
