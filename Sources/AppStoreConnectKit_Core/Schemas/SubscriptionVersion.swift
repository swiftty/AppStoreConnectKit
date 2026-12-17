import Foundation

public struct SubscriptionVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionVersions,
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

extension SubscriptionVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionVersions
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
        public var subscription: Subscription?

        public var image: Image?

        public var images: Images?

        public var localizations: Localizations?

        public init(
            subscription: Subscription? = nil,
            image: Image? = nil,
            images: Images? = nil,
            localizations: Localizations? = nil
        ) {
            self.subscription = subscription
            self.image = image
            self.images = images
            self.localizations = localizations
        }

        private enum CodingKeys: String, CodingKey {
            case subscription
            case image
            case images
            case localizations
        }
    }
}

extension SubscriptionVersion.Attributes {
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

extension SubscriptionVersion.Relationships {
    public struct Subscription: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Image: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct Images: Hashable, Codable, Sendable {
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

extension SubscriptionVersion.Relationships.Subscription {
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

extension SubscriptionVersion.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension SubscriptionVersion.Relationships.Image {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionImages

        public var id: String

        public init(
            type: `Type` = .subscriptionImages,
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

extension SubscriptionVersion.Relationships.Image.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionImages
    }
}

extension SubscriptionVersion.Relationships.Images {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionImages

        public var id: String

        public init(
            type: `Type` = .subscriptionImages,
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

extension SubscriptionVersion.Relationships.Images.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionImages
    }
}

extension SubscriptionVersion.Relationships.Localizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionLocalizations

        public var id: String

        public init(
            type: `Type` = .subscriptionLocalizations,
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

extension SubscriptionVersion.Relationships.Localizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionLocalizations
    }
}
