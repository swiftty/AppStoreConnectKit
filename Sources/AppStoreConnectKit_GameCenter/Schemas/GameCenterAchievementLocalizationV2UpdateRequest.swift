import Foundation

public struct GameCenterAchievementLocalizationV2UpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterAchievementLocalizationV2UpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterAchievementLocalizations,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension GameCenterAchievementLocalizationV2UpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var beforeEarnedDescription: String?

        public var afterEarnedDescription: String?

        public init(
            name: String? = nil,
            beforeEarnedDescription: String? = nil,
            afterEarnedDescription: String? = nil
        ) {
            self.name = name
            self.beforeEarnedDescription = beforeEarnedDescription
            self.afterEarnedDescription = afterEarnedDescription
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case beforeEarnedDescription
            case afterEarnedDescription
        }
    }
}
