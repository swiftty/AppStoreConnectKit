import Foundation

public struct SubscriptionUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [Included]?

    public init(
        data: DataValue,
        included: [Included]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension SubscriptionUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptions

        public var id: String

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .subscriptions,
            id: String,
            attributes: Attributes? = nil,
            relationships: Relationships? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
            case relationships
        }
    }

    public enum Included: Hashable, Codable, Sendable {
        case subscriptionPriceTierInlineCreate(SubscriptionPriceTierInlineCreate)

        case subscriptionPromotionalOfferInlineCreate(SubscriptionPromotionalOfferInlineCreate)

        case subscriptionPriceInlineCreate(SubscriptionPriceInlineCreate)

        case subscriptionIntroductoryOfferInlineCreate(SubscriptionIntroductoryOfferInlineCreate)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .subscriptionPriceTierInlineCreate(try SubscriptionPriceTierInlineCreate(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionPromotionalOfferInlineCreate(try SubscriptionPromotionalOfferInlineCreate(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionPriceInlineCreate(try SubscriptionPriceInlineCreate(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionIntroductoryOfferInlineCreate(try SubscriptionIntroductoryOfferInlineCreate(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .subscriptionPriceTierInlineCreate(let value):
                try value.encode(to: encoder)
            case .subscriptionPromotionalOfferInlineCreate(let value):
                try value.encode(to: encoder)
            case .subscriptionPriceInlineCreate(let value):
                try value.encode(to: encoder)
            case .subscriptionIntroductoryOfferInlineCreate(let value):
                try value.encode(to: encoder)
            }
        }
    }
}

extension SubscriptionUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var familySharable: Bool?

        public var subscriptionPeriod: SubscriptionPeriod?

        public var reviewNote: String?

        public var groupLevel: Int?

        public var multiSeatStatus: MultiSeatStatus?

        public var marketSettings: [MarketSettings]?

        public init(
            name: String? = nil,
            familySharable: Bool? = nil,
            subscriptionPeriod: SubscriptionPeriod? = nil,
            reviewNote: String? = nil,
            groupLevel: Int? = nil,
            multiSeatStatus: MultiSeatStatus? = nil,
            marketSettings: [MarketSettings]? = nil
        ) {
            self.name = name
            self.familySharable = familySharable
            self.subscriptionPeriod = subscriptionPeriod
            self.reviewNote = reviewNote
            self.groupLevel = groupLevel
            self.multiSeatStatus = multiSeatStatus
            self.marketSettings = marketSettings
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case familySharable
            case subscriptionPeriod
            case reviewNote
            case groupLevel
            case multiSeatStatus
            case marketSettings
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var introductoryOffers: IntroductoryOffers?

        public var promotionalOffers: PromotionalOffers?

        public var prices: Prices?

        public var retentionMessage: RetentionMessage?

        public var retentionMessageOffers: RetentionMessageOffers?

        public init(
            introductoryOffers: IntroductoryOffers? = nil,
            promotionalOffers: PromotionalOffers? = nil,
            prices: Prices? = nil,
            retentionMessage: RetentionMessage? = nil,
            retentionMessageOffers: RetentionMessageOffers? = nil
        ) {
            self.introductoryOffers = introductoryOffers
            self.promotionalOffers = promotionalOffers
            self.prices = prices
            self.retentionMessage = retentionMessage
            self.retentionMessageOffers = retentionMessageOffers
        }

        private enum CodingKeys: String, CodingKey {
            case introductoryOffers
            case promotionalOffers
            case prices
            case retentionMessage
            case retentionMessageOffers
        }
    }
}

extension SubscriptionUpdateRequest.DataValue.Attributes {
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

    public struct MultiSeatStatus: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var enabled: Self { Self(rawValue: "ENABLED") }
        public static var disabled: Self { Self(rawValue: "DISABLED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct MarketSettings: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var appleSchool: Self { Self(rawValue: "APPLE_SCHOOL") }
        public static var appStore: Self { Self(rawValue: "APP_STORE") }
        public static var appleBusiness: Self { Self(rawValue: "APPLE_BUSINESS") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension SubscriptionUpdateRequest.DataValue.Relationships {
    public struct IntroductoryOffers: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct PromotionalOffers: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Prices: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct RetentionMessage: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct RetentionMessageOffers: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionUpdateRequest.DataValue.Relationships.IntroductoryOffers {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionIntroductoryOffers

        public var id: String

        public init(
            type: `Type` = .subscriptionIntroductoryOffers,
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

extension SubscriptionUpdateRequest.DataValue.Relationships.IntroductoryOffers.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionIntroductoryOffers
    }
}

extension SubscriptionUpdateRequest.DataValue.Relationships.PromotionalOffers {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPromotionalOffers

        public var id: String

        public init(
            type: `Type` = .subscriptionPromotionalOffers,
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

extension SubscriptionUpdateRequest.DataValue.Relationships.PromotionalOffers.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPromotionalOffers
    }
}

extension SubscriptionUpdateRequest.DataValue.Relationships.Prices {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPrices

        public var id: String

        public init(
            type: `Type` = .subscriptionPrices,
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

extension SubscriptionUpdateRequest.DataValue.Relationships.Prices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPrices
    }
}

extension SubscriptionUpdateRequest.DataValue.Relationships.RetentionMessage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionMessages

        public var id: String

        public init(
            type: `Type` = .retentionMessages,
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

extension SubscriptionUpdateRequest.DataValue.Relationships.RetentionMessage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessages
    }
}

extension SubscriptionUpdateRequest.DataValue.Relationships.RetentionMessageOffers {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionOffers

        public var id: String

        public init(
            type: `Type` = .retentionOffers,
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

extension SubscriptionUpdateRequest.DataValue.Relationships.RetentionMessageOffers.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionOffers
    }
}
