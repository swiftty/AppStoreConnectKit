import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingTestRequest: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterMatchmakingTestRequests

    public var id: String

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterMatchmakingTestRequests,
        id: String,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case links
    }
}

extension GameCenterMatchmakingTestRequest {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingTestRequests
    }
}
