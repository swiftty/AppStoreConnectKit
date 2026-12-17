import Foundation
import AppStoreConnectKit_Core

public struct GameCenterScoreModeration: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterScoreModerations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterScoreModerations,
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

extension GameCenterScoreModeration {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterScoreModerations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var rank: String?

        public var score: String?

        public var submittedDate: String?

        public var blocked: Bool?

        public var preReleased: Bool?

        public var context: String?

        public var challengeIds: [String]?

        public init(
            rank: String? = nil,
            score: String? = nil,
            submittedDate: String? = nil,
            blocked: Bool? = nil,
            preReleased: Bool? = nil,
            context: String? = nil,
            challengeIds: [String]? = nil
        ) {
            self.rank = rank
            self.score = score
            self.submittedDate = submittedDate
            self.blocked = blocked
            self.preReleased = preReleased
            self.context = context
            self.challengeIds = challengeIds
        }

        private enum CodingKeys: String, CodingKey {
            case rank
            case score
            case submittedDate
            case blocked
            case preReleased
            case context
            case challengeIds
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var player: Player?

        public init(player: Player? = nil) {
            self.player = player
        }

        private enum CodingKeys: String, CodingKey {
            case player
        }
    }
}

extension GameCenterScoreModeration.Relationships {
    public struct Player: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterScoreModeration.Relationships.Player {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterDetailPlayers

        public var id: String

        public init(
            type: `Type` = .gameCenterDetailPlayers,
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

extension GameCenterScoreModeration.Relationships.Player.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetailPlayers
    }
}
