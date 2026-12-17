import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingRule: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterMatchmakingRules

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterMatchmakingRules,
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

extension GameCenterMatchmakingRule {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingRules
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public var description: String?

        public var type: `Type`?

        public var expression: String?

        public var weight: Double?

        public init(
            referenceName: String? = nil,
            description: String? = nil,
            type: `Type`? = nil,
            expression: String? = nil,
            weight: Double? = nil
        ) {
            self.referenceName = referenceName
            self.description = description
            self.type = type
            self.expression = expression
            self.weight = weight
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case description
            case type
            case expression
            case weight
        }
    }
}

extension GameCenterMatchmakingRule.Attributes {
    public struct `Type`: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var compatible: Self { Self(rawValue: "COMPATIBLE") }
        public static var distance: Self { Self(rawValue: "DISTANCE") }
        public static var match: Self { Self(rawValue: "MATCH") }
        public static var team: Self { Self(rawValue: "TEAM") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
