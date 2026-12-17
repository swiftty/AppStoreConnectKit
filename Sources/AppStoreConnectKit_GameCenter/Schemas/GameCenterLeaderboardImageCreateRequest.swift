import Foundation

public struct GameCenterLeaderboardImageCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardImageCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardImages

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterLeaderboardImages,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension GameCenterLeaderboardImageCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardImages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int

        public var fileName: String

        public init(
            fileSize: Int,
            fileName: String
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterLeaderboardLocalization: GameCenterLeaderboardLocalization

        public init(gameCenterLeaderboardLocalization: GameCenterLeaderboardLocalization) {
            self.gameCenterLeaderboardLocalization = gameCenterLeaderboardLocalization
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterLeaderboardLocalization
        }
    }
}

extension GameCenterLeaderboardImageCreateRequest.DataValue.Relationships {
    public struct GameCenterLeaderboardLocalization: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardImageCreateRequest.DataValue.Relationships.GameCenterLeaderboardLocalization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardLocalizations

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardLocalizations,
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

extension GameCenterLeaderboardImageCreateRequest.DataValue.Relationships.GameCenterLeaderboardLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardLocalizations
    }
}
