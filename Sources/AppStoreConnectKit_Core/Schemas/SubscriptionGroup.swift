import Foundation

public struct SubscriptionGroup: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionGroups

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionGroups,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension SubscriptionGroup {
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

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscriptions: Subscriptions?

        public var subscriptionGroupLocalizations: SubscriptionGroupLocalizations?

        public var versions: Versions?

        public init(
            subscriptions: Subscriptions? = nil,
            subscriptionGroupLocalizations: SubscriptionGroupLocalizations? = nil,
            versions: Versions? = nil
        ) {
            self.subscriptions = subscriptions
            self.subscriptionGroupLocalizations = subscriptionGroupLocalizations
            self.versions = versions
        }

        private enum CodingKeys: String, CodingKey {
            case subscriptions
            case subscriptionGroupLocalizations
            case versions
        }
    }
}

extension SubscriptionGroup.Relationships {
    public struct Subscriptions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct SubscriptionGroupLocalizations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct Versions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }
}

extension SubscriptionGroup.Relationships.Subscriptions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptions

        public var id: String

        public init(
            type: `Type` = .subscriptions,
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

extension SubscriptionGroup.Relationships.Subscriptions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension SubscriptionGroup.Relationships.SubscriptionGroupLocalizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGroupLocalizations

        public var id: String

        public init(
            type: `Type` = .subscriptionGroupLocalizations,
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

extension SubscriptionGroup.Relationships.SubscriptionGroupLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupLocalizations
    }
}

extension SubscriptionGroup.Relationships.Versions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGroupVersions

        public var id: String

        public init(
            type: `Type` = .subscriptionGroupVersions,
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

extension SubscriptionGroup.Relationships.Versions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupVersions
    }
}
