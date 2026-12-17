import Foundation

public struct GameCenterLeaderboardSetImageCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardSetImageCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSetImages

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterLeaderboardSetImages,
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

extension GameCenterLeaderboardSetImageCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetImages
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
        public var gameCenterLeaderboardSetLocalization: GameCenterLeaderboardSetLocalization

        public init(gameCenterLeaderboardSetLocalization: GameCenterLeaderboardSetLocalization) {
            self.gameCenterLeaderboardSetLocalization = gameCenterLeaderboardSetLocalization
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterLeaderboardSetLocalization
        }
    }
}

extension GameCenterLeaderboardSetImageCreateRequest.DataValue.Relationships {
    public struct GameCenterLeaderboardSetLocalization: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardSetImageCreateRequest.DataValue.Relationships.GameCenterLeaderboardSetLocalization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSetLocalizations

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardSetLocalizations,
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

extension GameCenterLeaderboardSetImageCreateRequest.DataValue.Relationships.GameCenterLeaderboardSetLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetLocalizations
    }
}
