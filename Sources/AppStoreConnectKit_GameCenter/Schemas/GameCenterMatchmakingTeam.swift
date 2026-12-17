import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingTeam: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterMatchmakingTeams

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterMatchmakingTeams,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension GameCenterMatchmakingTeam {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingTeams
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public var minPlayers: Int?

        public var maxPlayers: Int?

        public init(
            referenceName: String? = nil,
            minPlayers: Int? = nil,
            maxPlayers: Int? = nil
        ) {
            self.referenceName = referenceName
            self.minPlayers = minPlayers
            self.maxPlayers = maxPlayers
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case minPlayers
            case maxPlayers
        }
    }
}
