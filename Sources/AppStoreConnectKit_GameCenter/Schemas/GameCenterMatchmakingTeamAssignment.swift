import Foundation

public struct GameCenterMatchmakingTeamAssignment: Hashable, Codable, Sendable {
    public var playerId: String?

    public var team: String?

    public init(
        playerId: String? = nil,
        team: String? = nil
    ) {
        self.playerId = playerId
        self.team = team
    }

    private enum CodingKeys: String, CodingKey {
        case playerId
        case team
    }
}
