import Foundation

public struct AppEvent: Hashable, Codable, Sendable {
    public var type: `Type` = .appEvents

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appEvents,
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

extension AppEvent {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEvents
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public var badge: Badge?

        public var eventState: EventState?

        public var deepLink: URL?

        public var purchaseRequirement: String?

        public var primaryLocale: String?

        public var priority: Priority?

        public var purpose: Purpose?

        public var territorySchedules: [TerritorySchedules]?

        public var archivedTerritorySchedules: [ArchivedTerritorySchedules]?

        public init(
            referenceName: String? = nil,
            badge: Badge? = nil,
            eventState: EventState? = nil,
            deepLink: URL? = nil,
            purchaseRequirement: String? = nil,
            primaryLocale: String? = nil,
            priority: Priority? = nil,
            purpose: Purpose? = nil,
            territorySchedules: [TerritorySchedules]? = nil,
            archivedTerritorySchedules: [ArchivedTerritorySchedules]? = nil
        ) {
            self.referenceName = referenceName
            self.badge = badge
            self.eventState = eventState
            self.deepLink = deepLink
            self.purchaseRequirement = purchaseRequirement
            self.primaryLocale = primaryLocale
            self.priority = priority
            self.purpose = purpose
            self.territorySchedules = territorySchedules
            self.archivedTerritorySchedules = archivedTerritorySchedules
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case badge
            case eventState
            case deepLink
            case purchaseRequirement
            case primaryLocale
            case priority
            case purpose
            case territorySchedules
            case archivedTerritorySchedules
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var localizations: Localizations?

        public init(localizations: Localizations? = nil) {
            self.localizations = localizations
        }

        private enum CodingKeys: String, CodingKey {
            case localizations
        }
    }
}

extension AppEvent.Attributes {
    public struct Badge: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var liveEvent: Self { Self(rawValue: "LIVE_EVENT") }
        public static var premiere: Self { Self(rawValue: "PREMIERE") }
        public static var challenge: Self { Self(rawValue: "CHALLENGE") }
        public static var competition: Self { Self(rawValue: "COMPETITION") }
        public static var newSeason: Self { Self(rawValue: "NEW_SEASON") }
        public static var majorUpdate: Self { Self(rawValue: "MAJOR_UPDATE") }
        public static var specialEvent: Self { Self(rawValue: "SPECIAL_EVENT") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct EventState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var draft: Self { Self(rawValue: "DRAFT") }
        public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
        public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
        public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
        public static var rejected: Self { Self(rawValue: "REJECTED") }
        public static var accepted: Self { Self(rawValue: "ACCEPTED") }
        public static var approved: Self { Self(rawValue: "APPROVED") }
        public static var published: Self { Self(rawValue: "PUBLISHED") }
        public static var past: Self { Self(rawValue: "PAST") }
        public static var archived: Self { Self(rawValue: "ARCHIVED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct Priority: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var high: Self { Self(rawValue: "HIGH") }
        public static var normal: Self { Self(rawValue: "NORMAL") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct Purpose: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var appropriateForAllUsers: Self { Self(rawValue: "APPROPRIATE_FOR_ALL_USERS") }
        public static var attractNewUsers: Self { Self(rawValue: "ATTRACT_NEW_USERS") }
        public static var keepActiveUsersInformed: Self { Self(rawValue: "KEEP_ACTIVE_USERS_INFORMED") }
        public static var bringBackLapsedUsers: Self { Self(rawValue: "BRING_BACK_LAPSED_USERS") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct TerritorySchedules: Hashable, Codable, Sendable {
        public var territories: [String]?

        public var publishStart: String?

        public var eventStart: String?

        public var eventEnd: String?

        public init(
            territories: [String]? = nil,
            publishStart: String? = nil,
            eventStart: String? = nil,
            eventEnd: String? = nil
        ) {
            self.territories = territories
            self.publishStart = publishStart
            self.eventStart = eventStart
            self.eventEnd = eventEnd
        }

        private enum CodingKeys: String, CodingKey {
            case territories
            case publishStart
            case eventStart
            case eventEnd
        }
    }

    public struct ArchivedTerritorySchedules: Hashable, Codable, Sendable {
        public var territories: [String]?

        public var publishStart: String?

        public var eventStart: String?

        public var eventEnd: String?

        public init(
            territories: [String]? = nil,
            publishStart: String? = nil,
            eventStart: String? = nil,
            eventEnd: String? = nil
        ) {
            self.territories = territories
            self.publishStart = publishStart
            self.eventStart = eventStart
            self.eventEnd = eventEnd
        }

        private enum CodingKeys: String, CodingKey {
            case territories
            case publishStart
            case eventStart
            case eventEnd
        }
    }
}

extension AppEvent.Relationships {
    public struct Localizations: Hashable, Codable, Sendable {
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

extension AppEvent.Relationships.Localizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEventLocalizations

        public var id: String

        public init(
            type: `Type` = .appEventLocalizations,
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

extension AppEvent.Relationships.Localizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEventLocalizations
    }
}
