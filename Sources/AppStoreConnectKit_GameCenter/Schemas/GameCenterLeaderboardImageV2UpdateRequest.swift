import Foundation

public struct GameCenterLeaderboardImageV2UpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardImageV2UpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardImages

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterLeaderboardImages,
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

extension GameCenterLeaderboardImageV2UpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardImages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var uploaded: Bool?

        public init(uploaded: Bool? = nil) {
            self.uploaded = uploaded
        }

        private enum CodingKeys: String, CodingKey {
            case uploaded
        }
    }
}
