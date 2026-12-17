import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseSubmission: Hashable, Codable, Sendable {
    public var type: `Type` = .inAppPurchaseSubmissions

    public var id: String

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .inAppPurchaseSubmissions,
        id: String,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case relationships
        case links
    }
}

extension InAppPurchaseSubmission {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseSubmissions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var inAppPurchaseV2: InAppPurchaseV2?

        public init(inAppPurchaseV2: InAppPurchaseV2? = nil) {
            self.inAppPurchaseV2 = inAppPurchaseV2
        }

        private enum CodingKeys: String, CodingKey {
            case inAppPurchaseV2
        }
    }
}

extension InAppPurchaseSubmission.Relationships {
    public struct InAppPurchaseV2: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchaseSubmission.Relationships.InAppPurchaseV2 {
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

extension InAppPurchaseSubmission.Relationships.InAppPurchaseV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }
}
