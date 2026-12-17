import Foundation

public struct BackgroundAssetUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BackgroundAssetUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .backgroundAssets

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .backgroundAssets,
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

extension BackgroundAssetUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case backgroundAssets
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var archived: Bool?

        public init(archived: Bool? = nil) {
            self.archived = archived
        }

        private enum CodingKeys: String, CodingKey {
            case archived
        }
    }
}
