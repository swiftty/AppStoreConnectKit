import Foundation

public struct GameCenterMatchmakingTeamUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterMatchmakingTeamUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingTeams

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterMatchmakingTeams,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension GameCenterMatchmakingTeamUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingTeams
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var minPlayers: Int?

        public var maxPlayers: Int?

        public init(
            minPlayers: Int? = nil,
            maxPlayers: Int? = nil
        ) {
            self.minPlayers = minPlayers
            self.maxPlayers = maxPlayers
        }

        private enum CodingKeys: String, CodingKey {
            case minPlayers
            case maxPlayers
        }
    }
}
