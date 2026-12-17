import Foundation

public struct SubscriptionOfferCodeCustomCodeUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionOfferCodeCustomCodeUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionOfferCodeCustomCodes

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .subscriptionOfferCodeCustomCodes,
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

extension SubscriptionOfferCodeCustomCodeUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodeCustomCodes
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var active: Bool?

        public init(active: Bool? = nil) {
            self.active = active
        }

        private enum CodingKeys: String, CodingKey {
            case active
        }
    }
}
