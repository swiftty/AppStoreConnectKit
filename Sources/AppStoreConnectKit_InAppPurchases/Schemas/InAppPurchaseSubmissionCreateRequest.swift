import Foundation

public struct InAppPurchaseSubmissionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseSubmissionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseSubmissions

        public var relationships: Relationships

        public init(
            type: `Type` = .inAppPurchaseSubmissions,
            relationships: Relationships
        ) {
            self.type = type
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case relationships
        }
    }
}

extension InAppPurchaseSubmissionCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseSubmissions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var inAppPurchaseV2: InAppPurchaseV2

        public init(inAppPurchaseV2: InAppPurchaseV2) {
            self.inAppPurchaseV2 = inAppPurchaseV2
        }

        private enum CodingKeys: String, CodingKey {
            case inAppPurchaseV2
        }
    }
}

extension InAppPurchaseSubmissionCreateRequest.DataValue.Relationships {
    public struct InAppPurchaseV2: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchaseSubmissionCreateRequest.DataValue.Relationships.InAppPurchaseV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchases

        public var id: String

        public init(
            type: `Type` = .inAppPurchases,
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

extension InAppPurchaseSubmissionCreateRequest.DataValue.Relationships.InAppPurchaseV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }
}
