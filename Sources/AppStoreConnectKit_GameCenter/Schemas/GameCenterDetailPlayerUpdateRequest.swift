import Foundation

public struct GameCenterDetailPlayerUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterDetailPlayerUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterDetailPlayers

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterDetailPlayers,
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

extension GameCenterDetailPlayerUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetailPlayers
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var blocked: Bool?

        public var bundleId: String?

        public init(
            blocked: Bool? = nil,
            bundleId: String? = nil
        ) {
            self.blocked = blocked
            self.bundleId = bundleId
        }

        private enum CodingKeys: String, CodingKey {
            case blocked
            case bundleId
        }
    }
}
