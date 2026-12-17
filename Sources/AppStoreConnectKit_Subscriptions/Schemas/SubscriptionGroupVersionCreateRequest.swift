import Foundation

public struct SubscriptionGroupVersionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionGroupVersionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGroupVersions

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptionGroupVersions,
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

extension SubscriptionGroupVersionCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupVersions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscriptionGroup: SubscriptionGroup

        public init(subscriptionGroup: SubscriptionGroup) {
            self.subscriptionGroup = subscriptionGroup
        }

        private enum CodingKeys: String, CodingKey {
            case subscriptionGroup
        }
    }
}

extension SubscriptionGroupVersionCreateRequest.DataValue.Relationships {
    public struct SubscriptionGroup: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionGroupVersionCreateRequest.DataValue.Relationships.SubscriptionGroup {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGroups

        public var id: String

        public init(
            type: `Type` = .subscriptionGroups,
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

extension SubscriptionGroupVersionCreateRequest.DataValue.Relationships.SubscriptionGroup.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroups
    }
}
