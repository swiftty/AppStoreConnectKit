import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingTestPlayerProperty: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterMatchmakingTestPlayerProperties

    public var id: String

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterMatchmakingTestPlayerProperties,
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

extension GameCenterMatchmakingTestPlayerProperty {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingTestPlayerProperties
    }
}
