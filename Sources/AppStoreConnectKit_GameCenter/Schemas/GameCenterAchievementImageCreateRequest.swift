import Foundation

public struct GameCenterAchievementImageCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterAchievementImageCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementImages

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterAchievementImages,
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

extension GameCenterAchievementImageCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementImages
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
        public var gameCenterAchievementLocalization: GameCenterAchievementLocalization

        public init(gameCenterAchievementLocalization: GameCenterAchievementLocalization) {
            self.gameCenterAchievementLocalization = gameCenterAchievementLocalization
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterAchievementLocalization
        }
    }
}

extension GameCenterAchievementImageCreateRequest.DataValue.Relationships {
    public struct GameCenterAchievementLocalization: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterAchievementImageCreateRequest.DataValue.Relationships.GameCenterAchievementLocalization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementLocalizations

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievementLocalizations,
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

extension GameCenterAchievementImageCreateRequest.DataValue.Relationships.GameCenterAchievementLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementLocalizations
    }
}
