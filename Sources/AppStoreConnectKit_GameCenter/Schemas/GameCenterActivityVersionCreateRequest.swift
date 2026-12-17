import Foundation

public struct GameCenterActivityVersionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterActivityVersionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivityVersions

        public var attributes: Attributes?

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterActivityVersions,
            attributes: Attributes? = nil,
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

extension GameCenterActivityVersionCreateRequest.DataValue {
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
        public var activity: Activity

        public init(activity: Activity) {
            self.activity = activity
        }

        private enum CodingKeys: String, CodingKey {
            case activity
        }
    }
}

extension GameCenterActivityVersionCreateRequest.DataValue.Relationships {
    public struct Activity: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterActivityVersionCreateRequest.DataValue.Relationships.Activity {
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

extension GameCenterActivityVersionCreateRequest.DataValue.Relationships.Activity.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivities
    }
}
