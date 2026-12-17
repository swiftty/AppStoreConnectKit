import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardLocalizationV2UpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardLocalizationV2UpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterLeaderboardLocalizations,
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

extension GameCenterLeaderboardLocalizationV2UpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var formatterOverride: GameCenterLeaderboardFormatter?

        public var formatterSuffix: String?

        public var formatterSuffixSingular: String?

        public var description: String?

        public init(
            name: String? = nil,
            formatterOverride: GameCenterLeaderboardFormatter? = nil,
            formatterSuffix: String? = nil,
            formatterSuffixSingular: String? = nil,
            description: String? = nil
        ) {
            self.name = name
            self.formatterOverride = formatterOverride
            self.formatterSuffix = formatterSuffix
            self.formatterSuffixSingular = formatterSuffixSingular
            self.description = description
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case formatterOverride
            case formatterSuffix
            case formatterSuffixSingular
            case description
        }
    }
}
