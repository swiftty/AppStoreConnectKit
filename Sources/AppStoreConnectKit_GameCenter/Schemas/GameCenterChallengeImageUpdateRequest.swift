import Foundation

public struct GameCenterChallengeImageUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterChallengeImageUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallengeImages

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterChallengeImages,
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

extension GameCenterChallengeImageUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeImages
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
