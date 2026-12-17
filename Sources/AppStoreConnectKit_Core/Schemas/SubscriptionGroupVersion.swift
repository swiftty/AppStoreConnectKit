import Foundation

public struct SubscriptionGroupVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionGroupVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionGroupVersions,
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

extension SubscriptionGroupVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var version: Int?

        public var state: State?

        public init(
            version: Int? = nil,
            state: State? = nil
        ) {
            self.version = version
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case state
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscriptionGroup: SubscriptionGroup?

        public var localizations: Localizations?

        public init(
            subscriptionGroup: SubscriptionGroup? = nil,
            localizations: Localizations? = nil
        ) {
            self.subscriptionGroup = subscriptionGroup
            self.localizations = localizations
        }

        private enum CodingKeys: String, CodingKey {
            case subscriptionGroup
            case localizations
        }
    }
}

extension SubscriptionGroupVersion.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
        public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
        public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
        public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
        public static var accepted: Self { Self(rawValue: "ACCEPTED") }
        public static var approved: Self { Self(rawValue: "APPROVED") }
        public static var replacedWithNewVersion: Self { Self(rawValue: "REPLACED_WITH_NEW_VERSION") }
        public static var rejected: Self { Self(rawValue: "REJECTED") }
        public static var developerRejected: Self { Self(rawValue: "DEVELOPER_REJECTED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension SubscriptionGroupVersion.Relationships {
    public struct SubscriptionGroup: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Localizations: Hashable, Codable, Sendable {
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

extension SubscriptionGroupVersion.Relationships.SubscriptionGroup {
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

extension SubscriptionGroupVersion.Relationships.SubscriptionGroup.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroups
    }
}

extension SubscriptionGroupVersion.Relationships.Localizations {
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

extension SubscriptionGroupVersion.Relationships.Localizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupLocalizations
    }
}
