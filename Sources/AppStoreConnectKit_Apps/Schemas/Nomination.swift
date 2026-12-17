import Foundation
import AppStoreConnectKit_Core

public struct Nomination: Hashable, Codable, Sendable {
    public var type: `Type` = .nominations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .nominations,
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

extension Nomination {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case nominations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var type: `Type`?

        public var description: String?

        public var createdDate: String?

        public var lastModifiedDate: String?

        public var submittedDate: String?

        public var state: State?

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
            createdDate: String? = nil,
            lastModifiedDate: String? = nil,
            submittedDate: String? = nil,
            state: State? = nil,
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
            self.createdDate = createdDate
            self.lastModifiedDate = lastModifiedDate
            self.submittedDate = submittedDate
            self.state = state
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
            case createdDate
            case lastModifiedDate
            case submittedDate
            case state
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

        public var createdByActor: CreatedByActor?

        public var lastModifiedByActor: LastModifiedByActor?

        public var submittedByActor: SubmittedByActor?

        public var inAppEvents: InAppEvents?

        public var supportedTerritories: SupportedTerritories?

        public init(
            relatedApps: RelatedApps? = nil,
            createdByActor: CreatedByActor? = nil,
            lastModifiedByActor: LastModifiedByActor? = nil,
            submittedByActor: SubmittedByActor? = nil,
            inAppEvents: InAppEvents? = nil,
            supportedTerritories: SupportedTerritories? = nil
        ) {
            self.relatedApps = relatedApps
            self.createdByActor = createdByActor
            self.lastModifiedByActor = lastModifiedByActor
            self.submittedByActor = submittedByActor
            self.inAppEvents = inAppEvents
            self.supportedTerritories = supportedTerritories
        }

        private enum CodingKeys: String, CodingKey {
            case relatedApps
            case createdByActor
            case lastModifiedByActor
            case submittedByActor
            case inAppEvents
            case supportedTerritories
        }
    }
}

extension Nomination.Attributes {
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

    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var draft: Self { Self(rawValue: "DRAFT") }
        public static var submitted: Self { Self(rawValue: "SUBMITTED") }
        public static var archived: Self { Self(rawValue: "ARCHIVED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Nomination.Relationships {
    public struct RelatedApps: Hashable, Codable, Sendable {
        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case meta
            case data
        }
    }

    public struct CreatedByActor: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct LastModifiedByActor: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct SubmittedByActor: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct InAppEvents: Hashable, Codable, Sendable {
        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case meta
            case data
        }
    }

    public struct SupportedTerritories: Hashable, Codable, Sendable {
        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case meta
            case data
        }
    }
}

extension Nomination.Relationships.RelatedApps {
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

extension Nomination.Relationships.RelatedApps.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension Nomination.Relationships.CreatedByActor {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .actors

        public var id: String

        public init(
            type: `Type` = .actors,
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

extension Nomination.Relationships.CreatedByActor.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case actors
    }
}

extension Nomination.Relationships.LastModifiedByActor {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .actors

        public var id: String

        public init(
            type: `Type` = .actors,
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

extension Nomination.Relationships.LastModifiedByActor.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case actors
    }
}

extension Nomination.Relationships.SubmittedByActor {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .actors

        public var id: String

        public init(
            type: `Type` = .actors,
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

extension Nomination.Relationships.SubmittedByActor.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case actors
    }
}

extension Nomination.Relationships.InAppEvents {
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

extension Nomination.Relationships.InAppEvents.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEvents
    }
}

extension Nomination.Relationships.SupportedTerritories {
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

extension Nomination.Relationships.SupportedTerritories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
