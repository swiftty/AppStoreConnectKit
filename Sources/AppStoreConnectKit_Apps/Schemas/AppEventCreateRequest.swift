import Foundation

public struct AppEventCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppEventCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEvents

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appEvents,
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

extension AppEventCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEvents
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String

        public var badge: Badge?

        public var deepLink: URL?

        public var purchaseRequirement: String?

        public var primaryLocale: String?

        public var priority: Priority?

        public var purpose: Purpose?

        public var territorySchedules: [TerritorySchedules]?

        public init(
            referenceName: String,
            badge: Badge? = nil,
            deepLink: URL? = nil,
            purchaseRequirement: String? = nil,
            primaryLocale: String? = nil,
            priority: Priority? = nil,
            purpose: Purpose? = nil,
            territorySchedules: [TerritorySchedules]? = nil
        ) {
            self.referenceName = referenceName
            self.badge = badge
            self.deepLink = deepLink
            self.purchaseRequirement = purchaseRequirement
            self.primaryLocale = primaryLocale
            self.priority = priority
            self.purpose = purpose
            self.territorySchedules = territorySchedules
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case badge
            case deepLink
            case purchaseRequirement
            case primaryLocale
            case priority
            case purpose
            case territorySchedules
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public init(app: App) {
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case app
        }
    }
}

extension AppEventCreateRequest.DataValue.Attributes {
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
}

extension AppEventCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppEventCreateRequest.DataValue.Relationships.App {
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

extension AppEventCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
