import Foundation

public struct SubscriptionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptions

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptions,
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

extension SubscriptionCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var productId: String

        public var familySharable: Bool?

        public var subscriptionPeriod: SubscriptionPeriod?

        public var reviewNote: String?

        public var groupLevel: Int?

        public init(
            name: String,
            productId: String,
            familySharable: Bool? = nil,
            subscriptionPeriod: SubscriptionPeriod? = nil,
            reviewNote: String? = nil,
            groupLevel: Int? = nil
        ) {
            self.name = name
            self.productId = productId
            self.familySharable = familySharable
            self.subscriptionPeriod = subscriptionPeriod
            self.reviewNote = reviewNote
            self.groupLevel = groupLevel
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case productId
            case familySharable
            case subscriptionPeriod
            case reviewNote
            case groupLevel
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var group: Group

        public init(group: Group) {
            self.group = group
        }

        private enum CodingKeys: String, CodingKey {
            case group
        }
    }
}

extension SubscriptionCreateRequest.DataValue.Attributes {
    public struct SubscriptionPeriod: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var oneWeek: Self { Self(rawValue: "ONE_WEEK") }
        public static var oneMonth: Self { Self(rawValue: "ONE_MONTH") }
        public static var twoMonths: Self { Self(rawValue: "TWO_MONTHS") }
        public static var threeMonths: Self { Self(rawValue: "THREE_MONTHS") }
        public static var sixMonths: Self { Self(rawValue: "SIX_MONTHS") }
        public static var oneYear: Self { Self(rawValue: "ONE_YEAR") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension SubscriptionCreateRequest.DataValue.Relationships {
    public struct Group: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionCreateRequest.DataValue.Relationships.Group {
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

extension SubscriptionCreateRequest.DataValue.Relationships.Group.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroups
    }
}
