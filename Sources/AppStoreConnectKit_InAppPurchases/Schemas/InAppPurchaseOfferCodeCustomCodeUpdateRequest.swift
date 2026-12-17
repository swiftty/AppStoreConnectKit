import Foundation

public struct InAppPurchaseOfferCodeCustomCodeUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseOfferCodeCustomCodeUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseOfferCodeCustomCodes

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .inAppPurchaseOfferCodeCustomCodes,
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

extension InAppPurchaseOfferCodeCustomCodeUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodeCustomCodes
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
