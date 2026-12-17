import Foundation

public struct InAppPurchaseV2: Hashable, Codable, Sendable {
    public var type: `Type` = .inAppPurchases

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .inAppPurchases,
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

extension InAppPurchaseV2 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var productId: String?

        public var inAppPurchaseType: InAppPurchaseType?

        public var state: InAppPurchaseState?

        public var reviewNote: String?

        public var familySharable: Bool?

        public var contentHosting: Bool?

        public init(
            name: String? = nil,
            productId: String? = nil,
            inAppPurchaseType: InAppPurchaseType? = nil,
            state: InAppPurchaseState? = nil,
            reviewNote: String? = nil,
            familySharable: Bool? = nil,
            contentHosting: Bool? = nil
        ) {
            self.name = name
            self.productId = productId
            self.inAppPurchaseType = inAppPurchaseType
            self.state = state
            self.reviewNote = reviewNote
            self.familySharable = familySharable
            self.contentHosting = contentHosting
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case productId
            case inAppPurchaseType
            case state
            case reviewNote
            case familySharable
            case contentHosting
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var inAppPurchaseLocalizations: InAppPurchaseLocalizations?

        public var pricePoints: PricePoints?

        public var content: Content?

        public var appStoreReviewScreenshot: AppStoreReviewScreenshot?

        public var promotedPurchase: PromotedPurchase?

        public var iapPriceSchedule: IapPriceSchedule?

        public var inAppPurchaseAvailability: InAppPurchaseAvailability?

        public var images: Images?

        public var offerCodes: OfferCodes?

        public var versions: Versions?

        public init(
            inAppPurchaseLocalizations: InAppPurchaseLocalizations? = nil,
            pricePoints: PricePoints? = nil,
            content: Content? = nil,
            appStoreReviewScreenshot: AppStoreReviewScreenshot? = nil,
            promotedPurchase: PromotedPurchase? = nil,
            iapPriceSchedule: IapPriceSchedule? = nil,
            inAppPurchaseAvailability: InAppPurchaseAvailability? = nil,
            images: Images? = nil,
            offerCodes: OfferCodes? = nil,
            versions: Versions? = nil
        ) {
            self.inAppPurchaseLocalizations = inAppPurchaseLocalizations
            self.pricePoints = pricePoints
            self.content = content
            self.appStoreReviewScreenshot = appStoreReviewScreenshot
            self.promotedPurchase = promotedPurchase
            self.iapPriceSchedule = iapPriceSchedule
            self.inAppPurchaseAvailability = inAppPurchaseAvailability
            self.images = images
            self.offerCodes = offerCodes
            self.versions = versions
        }

        private enum CodingKeys: String, CodingKey {
            case inAppPurchaseLocalizations
            case pricePoints
            case content
            case appStoreReviewScreenshot
            case promotedPurchase
            case iapPriceSchedule
            case inAppPurchaseAvailability
            case images
            case offerCodes
            case versions
        }
    }
}

extension InAppPurchaseV2.Relationships {
    public struct InAppPurchaseLocalizations: Hashable, Codable, Sendable {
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

    public struct Content: Hashable, Codable, Sendable {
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

    public struct IapPriceSchedule: Hashable, Codable, Sendable {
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

    public struct InAppPurchaseAvailability: Hashable, Codable, Sendable {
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

extension InAppPurchaseV2.Relationships.InAppPurchaseLocalizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseLocalizations

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseLocalizations,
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

extension InAppPurchaseV2.Relationships.InAppPurchaseLocalizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseLocalizations
    }
}

extension InAppPurchaseV2.Relationships.PricePoints {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchasePricePoints

        public var id: String

        public init(
            type: `Type` = .inAppPurchasePricePoints,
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

extension InAppPurchaseV2.Relationships.PricePoints.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePricePoints
    }
}

extension InAppPurchaseV2.Relationships.Content {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseContents

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseContents,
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

extension InAppPurchaseV2.Relationships.Content.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseContents
    }
}

extension InAppPurchaseV2.Relationships.AppStoreReviewScreenshot {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseAppStoreReviewScreenshots

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseAppStoreReviewScreenshots,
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

extension InAppPurchaseV2.Relationships.AppStoreReviewScreenshot.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseAppStoreReviewScreenshots
    }
}

extension InAppPurchaseV2.Relationships.PromotedPurchase {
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

extension InAppPurchaseV2.Relationships.PromotedPurchase.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case promotedPurchases
    }
}

extension InAppPurchaseV2.Relationships.IapPriceSchedule {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchasePriceSchedules

        public var id: String

        public init(
            type: `Type` = .inAppPurchasePriceSchedules,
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

extension InAppPurchaseV2.Relationships.IapPriceSchedule.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePriceSchedules
    }
}

extension InAppPurchaseV2.Relationships.InAppPurchaseAvailability {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseAvailabilities

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseAvailabilities,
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

extension InAppPurchaseV2.Relationships.InAppPurchaseAvailability.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseAvailabilities
    }
}

extension InAppPurchaseV2.Relationships.Images {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseImages

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseImages,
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

extension InAppPurchaseV2.Relationships.Images.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseImages
    }
}

extension InAppPurchaseV2.Relationships.OfferCodes {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseOfferCodes

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseOfferCodes,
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

extension InAppPurchaseV2.Relationships.OfferCodes.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodes
    }
}

extension InAppPurchaseV2.Relationships.Versions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseVersions

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseVersions,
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

extension InAppPurchaseV2.Relationships.Versions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseVersions
    }
}
