import Foundation

public struct PromotedPurchaseUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension PromotedPurchaseUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .promotedPurchases

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .promotedPurchases,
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

extension PromotedPurchaseUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case promotedPurchases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var visibleForAllUsers: Bool?

        public var enabled: Bool?

        public init(
            visibleForAllUsers: Bool? = nil,
            enabled: Bool? = nil
        ) {
            self.visibleForAllUsers = visibleForAllUsers
            self.enabled = enabled
        }

        private enum CodingKeys: String, CodingKey {
            case visibleForAllUsers
            case enabled
        }
    }
}
