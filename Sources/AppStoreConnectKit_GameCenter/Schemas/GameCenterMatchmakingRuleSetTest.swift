import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingRuleSetTest: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterMatchmakingRuleSetTests

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterMatchmakingRuleSetTests,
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

extension GameCenterMatchmakingRuleSetTest {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRuleSetTests
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var matchmakingResults: [[MatchmakingResults]]?

        public init(matchmakingResults: [[MatchmakingResults]]? = nil) {
            self.matchmakingResults = matchmakingResults
        }

        private enum CodingKeys: String, CodingKey {
            case matchmakingResults
        }
    }
}

extension GameCenterMatchmakingRuleSetTest.Attributes {
    public struct MatchmakingResults: Hashable, Codable, Sendable {
        public var requestName: String?

        public var teamAssignments: [GameCenterMatchmakingTeamAssignment]?

        public init(
            requestName: String? = nil,
            teamAssignments: [GameCenterMatchmakingTeamAssignment]? = nil
        ) {
            self.requestName = requestName
            self.teamAssignments = teamAssignments
        }

        private enum CodingKeys: String, CodingKey {
            case requestName
            case teamAssignments
        }
    }
}
