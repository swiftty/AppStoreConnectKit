import Foundation

public struct Subscription: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptions,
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

extension Subscription {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var productId: String?

        public var familySharable: Bool?

        public var state: State?

        public var subscriptionPeriod: SubscriptionPeriod?

        public var reviewNote: String?

        public var groupLevel: Int?

        public var multiSeatStatus: MultiSeatStatus?

        public var marketSettings: [MarketSettings]?

        public init(
            name: String? = nil,
            productId: String? = nil,
            familySharable: Bool? = nil,
            state: State? = nil,
            subscriptionPeriod: SubscriptionPeriod? = nil,
            reviewNote: String? = nil,
            groupLevel: Int? = nil,
            multiSeatStatus: MultiSeatStatus? = nil,
            marketSettings: [MarketSettings]? = nil
        ) {
            self.name = name
            self.productId = productId
            self.familySharable = familySharable
            self.state = state
            self.subscriptionPeriod = subscriptionPeriod
            self.reviewNote = reviewNote
            self.groupLevel = groupLevel
            self.multiSeatStatus = multiSeatStatus
            self.marketSettings = marketSettings
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case productId
            case familySharable
            case state
            case subscriptionPeriod
            case reviewNote
            case groupLevel
            case multiSeatStatus
            case marketSettings
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscriptionLocalizations: SubscriptionLocalizations?

        public var appStoreReviewScreenshot: AppStoreReviewScreenshot?

        public var group: Group?

        public var introductoryOffers: IntroductoryOffers?

        public var promotionalOffers: PromotionalOffers?

        public var offerCodes: OfferCodes?

        public var prices: Prices?

        public var pricePoints: PricePoints?

        public var promotedPurchase: PromotedPurchase?

        @available(*, deprecated)
        public var subscriptionAvailability: SubscriptionAvailability?

        public var winBackOffers: WinBackOffers?

        public var images: Images?

        public var planAvailabilities: PlanAvailabilities?

        public var versions: Versions?

        public var retentionOffers: RetentionOffers?

        public var retentionMessage: RetentionMessage?

        public var retentionMessageOffers: RetentionMessageOffers?

        public init(
            subscriptionLocalizations: SubscriptionLocalizations? = nil,
            appStoreReviewScreenshot: AppStoreReviewScreenshot? = nil,
            group: Group? = nil,
            introductoryOffers: IntroductoryOffers? = nil,
            promotionalOffers: PromotionalOffers? = nil,
            offerCodes: OfferCodes? = nil,
            prices: Prices? = nil,
            pricePoints: PricePoints? = nil,
            promotedPurchase: PromotedPurchase? = nil,
            subscriptionAvailability: SubscriptionAvailability? = nil,
            winBackOffers: WinBackOffers? = nil,
            images: Images? = nil,
            planAvailabilities: PlanAvailabilities? = nil,
            versions: Versions? = nil,
            retentionOffers: RetentionOffers? = nil,
            retentionMessage: RetentionMessage? = nil,
            retentionMessageOffers: RetentionMessageOffers? = nil
        ) {
            self.subscriptionLocalizations = subscriptionLocalizations
            self.appStoreReviewScreenshot = appStoreReviewScreenshot
            self.group = group
            self.introductoryOffers = introductoryOffers
            self.promotionalOffers = promotionalOffers
            self.offerCodes = offerCodes
            self.prices = prices
            self.pricePoints = pricePoints
            self.promotedPurchase = promotedPurchase
            self.subscriptionAvailability = subscriptionAvailability
            self.winBackOffers = winBackOffers
            self.images = images
            self.planAvailabilities = planAvailabilities
            self.versions = versions
            self.retentionOffers = retentionOffers
            self.retentionMessage = retentionMessage
            self.retentionMessageOffers = retentionMessageOffers
        }

        private enum CodingKeys: String, CodingKey {
            case subscriptionLocalizations
            case appStoreReviewScreenshot
            case group
            case introductoryOffers
            case promotionalOffers
            case offerCodes
            case prices
            case pricePoints
            case promotedPurchase
            case subscriptionAvailability
            case winBackOffers
            case images
            case planAvailabilities
            case versions
            case retentionOffers
            case retentionMessage
            case retentionMessageOffers
        }
    }
}

extension Subscription.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var missingMetadata: Self { Self(rawValue: "MISSING_METADATA") }
        public static var readyToSubmit: Self { Self(rawValue: "READY_TO_SUBMIT") }
        public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
        public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
        public static var developerActionNeeded: Self { Self(rawValue: "DEVELOPER_ACTION_NEEDED") }
        public static var pendingBinaryApproval: Self { Self(rawValue: "PENDING_BINARY_APPROVAL") }
        public static var approved: Self { Self(rawValue: "APPROVED") }
        public static var developerRemovedFromSale: Self { Self(rawValue: "DEVELOPER_REMOVED_FROM_SALE") }
        public static var removedFromSale: Self { Self(rawValue: "REMOVED_FROM_SALE") }
        public static var rejected: Self { Self(rawValue: "REJECTED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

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

extension Subscription.Relationships {
    public struct SubscriptionLocalizations: Hashable, Codable, Sendable {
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

    public struct AppStoreReviewScreenshot: Hashable, Codable, Sendable {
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

    public struct Group: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct IntroductoryOffers: Hashable, Codable, Sendable {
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

    public struct PromotionalOffers: Hashable, Codable, Sendable {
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

    public struct OfferCodes: Hashable, Codable, Sendable {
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

    public struct Prices: Hashable, Codable, Sendable {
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

    public struct PricePoints: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct PromotedPurchase: Hashable, Codable, Sendable {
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

    public struct SubscriptionAvailability: Hashable, Codable, Sendable {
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

    public struct WinBackOffers: Hashable, Codable, Sendable {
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

    public struct PlanAvailabilities: Hashable, Codable, Sendable {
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

    public struct RetentionOffers: Hashable, Codable, Sendable {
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

    public struct RetentionMessage: Hashable, Codable, Sendable {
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

    public struct RetentionMessageOffers: Hashable, Codable, Sendable {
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

extension Subscription.Relationships.SubscriptionLocalizations {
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

extension Subscription.Relationships.SubscriptionLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionLocalizations
    }
}

extension Subscription.Relationships.AppStoreReviewScreenshot {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionAppStoreReviewScreenshots

        public var id: String

        public init(
            type: `Type` = .subscriptionAppStoreReviewScreenshots,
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

extension Subscription.Relationships.AppStoreReviewScreenshot.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionAppStoreReviewScreenshots
    }
}

extension Subscription.Relationships.Group {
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

extension Subscription.Relationships.Group.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroups
    }
}

extension Subscription.Relationships.IntroductoryOffers {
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

extension Subscription.Relationships.IntroductoryOffers.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionIntroductoryOffers
    }
}

extension Subscription.Relationships.PromotionalOffers {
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

extension Subscription.Relationships.PromotionalOffers.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPromotionalOffers
    }
}

extension Subscription.Relationships.OfferCodes {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionOfferCodes

        public var id: String

        public init(
            type: `Type` = .subscriptionOfferCodes,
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

extension Subscription.Relationships.OfferCodes.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodes
    }
}

extension Subscription.Relationships.Prices {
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

extension Subscription.Relationships.Prices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPrices
    }
}

extension Subscription.Relationships.PromotedPurchase {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .promotedPurchases

        public var id: String

        public init(
            type: `Type` = .promotedPurchases,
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

extension Subscription.Relationships.PromotedPurchase.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case promotedPurchases
    }
}

extension Subscription.Relationships.SubscriptionAvailability {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionAvailabilities

        public var id: String

        public init(
            type: `Type` = .subscriptionAvailabilities,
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

extension Subscription.Relationships.SubscriptionAvailability.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionAvailabilities
    }
}

extension Subscription.Relationships.WinBackOffers {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .winBackOffers

        public var id: String

        public init(
            type: `Type` = .winBackOffers,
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

extension Subscription.Relationships.WinBackOffers.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case winBackOffers
    }
}

extension Subscription.Relationships.Images {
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

extension Subscription.Relationships.Images.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionImages
    }
}

extension Subscription.Relationships.PlanAvailabilities {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPlanAvailabilities

        public var id: String

        public init(
            type: `Type` = .subscriptionPlanAvailabilities,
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

extension Subscription.Relationships.PlanAvailabilities.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPlanAvailabilities
    }
}

extension Subscription.Relationships.Versions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionVersions

        public var id: String

        public init(
            type: `Type` = .subscriptionVersions,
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

extension Subscription.Relationships.Versions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionVersions
    }
}

extension Subscription.Relationships.RetentionOffers {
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

extension Subscription.Relationships.RetentionOffers.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionOffers
    }
}

extension Subscription.Relationships.RetentionMessage {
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

extension Subscription.Relationships.RetentionMessage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessages
    }
}

extension Subscription.Relationships.RetentionMessageOffers {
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

extension Subscription.Relationships.RetentionMessageOffers.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionOffers
    }
}
