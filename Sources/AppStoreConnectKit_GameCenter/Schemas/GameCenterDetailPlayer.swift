import Foundation
import AppStoreConnectKit_Core

public struct GameCenterDetailPlayer: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterDetailPlayers

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterDetailPlayers,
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

extension GameCenterDetailPlayer {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetailPlayers
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var nickname: String?

        public var blocked: Bool?

        public var bundleId: String?

        public init(
            nickname: String? = nil,
            blocked: Bool? = nil,
            bundleId: String? = nil
        ) {
            self.nickname = nickname
            self.blocked = blocked
            self.bundleId = bundleId
        }

        private enum CodingKeys: String, CodingKey {
            case nickname
            case blocked
            case bundleId
        }
    }
}
