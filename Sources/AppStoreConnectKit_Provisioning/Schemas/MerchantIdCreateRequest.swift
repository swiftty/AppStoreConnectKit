import Foundation

public struct MerchantIdCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension MerchantIdCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .merchantIds

        public var attributes: Attributes

        public init(
            type: `Type` = .merchantIds,
            attributes: Attributes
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

extension MerchantIdCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case merchantIds
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var identifier: String

        public init(
            name: String,
            identifier: String
        ) {
            self.name = name
            self.identifier = identifier
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case identifier
        }
    }
}
