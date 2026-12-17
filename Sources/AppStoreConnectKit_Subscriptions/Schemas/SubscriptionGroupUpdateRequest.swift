import Foundation

public struct SubscriptionGroupUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionGroupUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGroups

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .subscriptionGroups,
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

extension SubscriptionGroupUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroups
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public init(referenceName: String? = nil) {
            self.referenceName = referenceName
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
        }
    }
}
