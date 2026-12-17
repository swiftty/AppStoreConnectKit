import Foundation

public struct InAppPurchaseV2UpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseV2UpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchases

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .inAppPurchases,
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

extension InAppPurchaseV2UpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var reviewNote: String?

        public var familySharable: Bool?

        public init(
            name: String? = nil,
            reviewNote: String? = nil,
            familySharable: Bool? = nil
        ) {
            self.name = name
            self.reviewNote = reviewNote
            self.familySharable = familySharable
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case reviewNote
            case familySharable
        }
    }
}
