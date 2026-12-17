import Foundation

public struct GameCenterAchievementImageV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterAchievementImageV2CreateRequest {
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

extension GameCenterAchievementImageV2CreateRequest.DataValue {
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
        public var localization: Localization

        public init(localization: Localization) {
            self.localization = localization
        }

        private enum CodingKeys: String, CodingKey {
            case localization
        }
    }
}

extension GameCenterAchievementImageV2CreateRequest.DataValue.Relationships {
    public struct Localization: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterAchievementImageV2CreateRequest.DataValue.Relationships.Localization {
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

extension GameCenterAchievementImageV2CreateRequest.DataValue.Relationships.Localization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementLocalizations
    }
}
