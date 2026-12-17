import Foundation

public struct GameCenterActivityVersionInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterActivityVersions

    public var id: String?

    public var attributes: Attributes?

    public var relationships: Relationships?

    public init(
        type: `Type` = .gameCenterActivityVersions,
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

extension GameCenterActivityVersionInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivityVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fallbackUrl: String?

        public init(fallbackUrl: String? = nil) {
            self.fallbackUrl = fallbackUrl
        }

        private enum CodingKeys: String, CodingKey {
            case fallbackUrl
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var activity: Activity?

        public init(activity: Activity? = nil) {
            self.activity = activity
        }

        private enum CodingKeys: String, CodingKey {
            case activity
        }
    }
}

extension GameCenterActivityVersionInlineCreate.Relationships {
    public struct Activity: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterActivityVersionInlineCreate.Relationships.Activity {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivities

        public var id: String

        public init(
            type: `Type` = .gameCenterActivities,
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

extension GameCenterActivityVersionInlineCreate.Relationships.Activity.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivities
    }
}
