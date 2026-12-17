import Foundation

public struct GameCenterChallengeLocalizationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterChallengeLocalizationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallengeLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterChallengeLocalizations,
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

extension GameCenterChallengeLocalizationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var description: String?

        public init(
            name: String? = nil,
            description: String? = nil
        ) {
            self.name = name
            self.description = description
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case description
        }
    }
}
