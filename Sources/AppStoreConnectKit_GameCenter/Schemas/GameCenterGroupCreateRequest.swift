import Foundation

public struct GameCenterGroupCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterGroupCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterGroups

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterGroups,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
        }
    }
}

extension GameCenterGroupCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterGroups
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public init(referenceName: String? = nil) {
            self.referenceName = referenceName
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
        }
    }
}
