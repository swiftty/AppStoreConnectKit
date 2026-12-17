import Foundation

public struct SubscriptionGroupLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionGroupLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionGroupLocalizations,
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

extension SubscriptionGroupLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var customAppName: String?

        public var locale: String?

        public var state: State?

        public init(
            name: String? = nil,
            customAppName: String? = nil,
            locale: String? = nil,
            state: State? = nil
        ) {
            self.name = name
            self.customAppName = customAppName
            self.locale = locale
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case customAppName
            case locale
            case state
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscriptionGroup: SubscriptionGroup?

        public init(subscriptionGroup: SubscriptionGroup? = nil) {
            self.subscriptionGroup = subscriptionGroup
        }

        private enum CodingKeys: String, CodingKey {
            case subscriptionGroup
        }
    }
}

extension SubscriptionGroupLocalization.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
        public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
        public static var approved: Self { Self(rawValue: "APPROVED") }
        public static var rejected: Self { Self(rawValue: "REJECTED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension SubscriptionGroupLocalization.Relationships {
    public struct SubscriptionGroup: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionGroupLocalization.Relationships.SubscriptionGroup {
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

extension SubscriptionGroupLocalization.Relationships.SubscriptionGroup.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroups
    }
}
