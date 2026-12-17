import Foundation

public struct SubscriptionRetentionMessageLinkageRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionRetentionMessageLinkageRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionMessages

        public var id: String

        public init(
            type: `Type` = .retentionMessages,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension SubscriptionRetentionMessageLinkageRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessages
    }
}
