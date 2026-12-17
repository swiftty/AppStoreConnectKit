import Foundation

public struct InAppPurchaseOfferCodeUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseOfferCodeUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseOfferCodes

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .inAppPurchaseOfferCodes,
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

extension InAppPurchaseOfferCodeUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodes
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
