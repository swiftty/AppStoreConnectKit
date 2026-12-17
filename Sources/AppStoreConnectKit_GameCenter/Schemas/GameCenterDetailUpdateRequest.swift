import Foundation

public struct GameCenterDetailUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterDetailUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterDetails

        public var id: String

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .gameCenterDetails,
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

extension GameCenterDetailUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }

    public struct Attributes: Hashable, Codable, Sendable {
        @available(*, deprecated)
        public var challengeEnabled: Bool?

        public init(challengeEnabled: Bool? = nil) {
            self.challengeEnabled = challengeEnabled
        }

        private enum CodingKeys: String, CodingKey {
            case challengeEnabled
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterGroup: GameCenterGroup?

        @available(*, deprecated)
        public var defaultLeaderboard: DefaultLeaderboard?

        public var defaultLeaderboardV2: DefaultLeaderboardV2?

        @available(*, deprecated)
        public var defaultGroupLeaderboard: DefaultGroupLeaderboard?

        public var defaultGroupLeaderboardV2: DefaultGroupLeaderboardV2?

        public init(
            gameCenterGroup: GameCenterGroup? = nil,
            defaultLeaderboard: DefaultLeaderboard? = nil,
            defaultLeaderboardV2: DefaultLeaderboardV2? = nil,
            defaultGroupLeaderboard: DefaultGroupLeaderboard? = nil,
            defaultGroupLeaderboardV2: DefaultGroupLeaderboardV2? = nil
        ) {
            self.gameCenterGroup = gameCenterGroup
            self.defaultLeaderboard = defaultLeaderboard
            self.defaultLeaderboardV2 = defaultLeaderboardV2
            self.defaultGroupLeaderboard = defaultGroupLeaderboard
            self.defaultGroupLeaderboardV2 = defaultGroupLeaderboardV2
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterGroup
            case defaultLeaderboard
            case defaultLeaderboardV2
            case defaultGroupLeaderboard
            case defaultGroupLeaderboardV2
        }
    }
}

extension GameCenterDetailUpdateRequest.DataValue.Relationships {
    public struct GameCenterGroup: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct DefaultLeaderboard: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct DefaultLeaderboardV2: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct DefaultGroupLeaderboard: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct DefaultGroupLeaderboardV2: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterDetailUpdateRequest.DataValue.Relationships.GameCenterGroup {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterGroups

        public var id: String

        public init(
            type: `Type` = .gameCenterGroups,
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

extension GameCenterDetailUpdateRequest.DataValue.Relationships.GameCenterGroup.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterGroups
    }
}

extension GameCenterDetailUpdateRequest.DataValue.Relationships.DefaultLeaderboard {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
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

extension GameCenterDetailUpdateRequest.DataValue.Relationships.DefaultLeaderboard.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}

extension GameCenterDetailUpdateRequest.DataValue.Relationships.DefaultLeaderboardV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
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

extension GameCenterDetailUpdateRequest.DataValue.Relationships.DefaultLeaderboardV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}

extension GameCenterDetailUpdateRequest.DataValue.Relationships.DefaultGroupLeaderboard {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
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

extension GameCenterDetailUpdateRequest.DataValue.Relationships.DefaultGroupLeaderboard.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}

extension GameCenterDetailUpdateRequest.DataValue.Relationships.DefaultGroupLeaderboardV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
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

extension GameCenterDetailUpdateRequest.DataValue.Relationships.DefaultGroupLeaderboardV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}
