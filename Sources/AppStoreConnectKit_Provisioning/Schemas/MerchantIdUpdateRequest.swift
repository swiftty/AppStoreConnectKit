import Foundation

public struct MerchantIdUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension MerchantIdUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .merchantIds

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .merchantIds,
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

extension MerchantIdUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case merchantIds
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }

        private enum CodingKeys: String, CodingKey {
            case name
        }
    }
}
