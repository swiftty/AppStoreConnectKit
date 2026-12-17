import Foundation

public struct SubscriptionGroupLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionGroupLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGroupLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptionGroupLocalizations,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension SubscriptionGroupLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var customAppName: String?

        public var locale: String

        public init(
            name: String,
            customAppName: String? = nil,
            locale: String
        ) {
            self.name = name
            self.customAppName = customAppName
            self.locale = locale
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case customAppName
            case locale
        }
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

extension SubscriptionGroupLocalizationCreateRequest.DataValue.Relationships {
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

extension SubscriptionGroupLocalizationCreateRequest.DataValue.Relationships.SubscriptionGroup {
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

extension SubscriptionGroupLocalizationCreateRequest.DataValue.Relationships.SubscriptionGroup.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroups
    }
}
