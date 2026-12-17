import Foundation

public struct SubscriptionImageV2UpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionImageV2UpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionImages

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .subscriptionImages,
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

extension SubscriptionImageV2UpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionImages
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
