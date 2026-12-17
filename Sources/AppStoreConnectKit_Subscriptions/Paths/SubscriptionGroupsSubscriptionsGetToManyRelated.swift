import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SubscriptionGroupsSubscriptionsGetToManyRelated: Endpoint {
    public typealias Response = SubscriptionsResponse

    public var path: String {
        return "/v1/subscriptionGroups/\(id)/subscriptions"
    }

    /// the id of the requested resource
    public var id: String

    public var parameters: Parameters = Parameters()

    public init(
        id: String,
        parameters: Parameters = Parameters()
    ) {
        self.id = id
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[productId]", value: parameters.filter[.productId]?.joined(separator: ",")),
            URLQueryItem(name: "filter[name]", value: parameters.filter[.name]?.joined(separator: ",")),
            URLQueryItem(name: "filter[state]", value: parameters.filter[.state]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptions]", value: parameters.fields[.subscriptions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionLocalizations]", value: parameters.fields[.subscriptionLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionAppStoreReviewScreenshots]", value: parameters.fields[.subscriptionAppStoreReviewScreenshots]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionGroups]", value: parameters.fields[.subscriptionGroups]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionIntroductoryOffers]", value: parameters.fields[.subscriptionIntroductoryOffers]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionPromotionalOffers]", value: parameters.fields[.subscriptionPromotionalOffers]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionOfferCodes]", value: parameters.fields[.subscriptionOfferCodes]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionPrices]", value: parameters.fields[.subscriptionPrices]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[promotedPurchases]", value: parameters.fields[.promotedPurchases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionAvailabilities]", value: parameters.fields[.subscriptionAvailabilities]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[winBackOffers]", value: parameters.fields[.winBackOffers]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionImages]", value: parameters.fields[.subscriptionImages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionPlanAvailabilities]", value: parameters.fields[.subscriptionPlanAvailabilities]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionVersions]", value: parameters.fields[.subscriptionVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[retentionOffers]", value: parameters.fields[.retentionOffers]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[retentionMessages]", value: parameters.fields[.retentionMessages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[subscriptionLocalizations]", value: parameters.limit[.subscriptionLocalizations].map { String($0) }),
            URLQueryItem(name: "limit[introductoryOffers]", value: parameters.limit[.introductoryOffers].map { String($0) }),
            URLQueryItem(name: "limit[promotionalOffers]", value: parameters.limit[.promotionalOffers].map { String($0) }),
            URLQueryItem(name: "limit[offerCodes]", value: parameters.limit[.offerCodes].map { String($0) }),
            URLQueryItem(name: "limit[prices]", value: parameters.limit[.prices].map { String($0) }),
            URLQueryItem(name: "limit[winBackOffers]", value: parameters.limit[.winBackOffers].map { String($0) }),
            URLQueryItem(name: "limit[images]", value: parameters.limit[.images].map { String($0) }),
            URLQueryItem(name: "limit[planAvailabilities]", value: parameters.limit[.planAvailabilities].map { String($0) }),
            URLQueryItem(name: "limit[versions]", value: parameters.limit[.versions].map { String($0) }),
            URLQueryItem(name: "limit[retentionOffers]", value: parameters.limit[.retentionOffers].map { String($0) }),
            URLQueryItem(name: "limit[retentionMessageOffers]", value: parameters.limit[.retentionMessageOffers].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of Subscriptions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(SubscriptionsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

        /// comma-separated list of sort expressions; resources will be sorted as specified
        public var sort: [Sort]?

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            sort: [Sort]? = nil,
            include: [Include]? = nil
        ) {
            self.sort = sort
            self.include = include
        }

        public struct Filter: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Filter, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct LimitValue: Hashable, Sendable {
            /// maximum resources per page
            public subscript() -> Int? {
                get { self[RelationKey<LimitValue, Int?>(Relation(key: "limit"))] }
                set { self[RelationKey<LimitValue, Int?>(Relation(key: "limit"))] = newValue }
            }

            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<LimitValue, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FilterState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var nameDesc: Self { Self(rawValue: "-name") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var productId: Self { Self(rawValue: "productId") }
            public static var familySharable: Self { Self(rawValue: "familySharable") }
            public static var state: Self { Self(rawValue: "state") }
            public static var subscriptionPeriod: Self { Self(rawValue: "subscriptionPeriod") }
            public static var reviewNote: Self { Self(rawValue: "reviewNote") }
            public static var groupLevel: Self { Self(rawValue: "groupLevel") }
            public static var multiSeatStatus: Self { Self(rawValue: "multiSeatStatus") }
            public static var marketSettings: Self { Self(rawValue: "marketSettings") }
            public static var subscriptionLocalizations: Self { Self(rawValue: "subscriptionLocalizations") }
            public static var appStoreReviewScreenshot: Self { Self(rawValue: "appStoreReviewScreenshot") }
            public static var group: Self { Self(rawValue: "group") }
            public static var introductoryOffers: Self { Self(rawValue: "introductoryOffers") }
            public static var promotionalOffers: Self { Self(rawValue: "promotionalOffers") }
            public static var offerCodes: Self { Self(rawValue: "offerCodes") }
            public static var prices: Self { Self(rawValue: "prices") }
            public static var pricePoints: Self { Self(rawValue: "pricePoints") }
            public static var promotedPurchase: Self { Self(rawValue: "promotedPurchase") }
            public static var subscriptionAvailability: Self { Self(rawValue: "subscriptionAvailability") }
            public static var winBackOffers: Self { Self(rawValue: "winBackOffers") }
            public static var images: Self { Self(rawValue: "images") }
            public static var planAvailabilities: Self { Self(rawValue: "planAvailabilities") }
            public static var versions: Self { Self(rawValue: "versions") }
            public static var retentionOffers: Self { Self(rawValue: "retentionOffers") }
            public static var retentionMessage: Self { Self(rawValue: "retentionMessage") }
            public static var retentionMessageOffers: Self { Self(rawValue: "retentionMessageOffers") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var description: Self { Self(rawValue: "description") }
            public static var state: Self { Self(rawValue: "state") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionAppStoreReviewScreenshots: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var assetToken: Self { Self(rawValue: "assetToken") }
            public static var assetType: Self { Self(rawValue: "assetType") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionGroups: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var subscriptions: Self { Self(rawValue: "subscriptions") }
            public static var subscriptionGroupLocalizations: Self { Self(rawValue: "subscriptionGroupLocalizations") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionIntroductoryOffers: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var endDate: Self { Self(rawValue: "endDate") }
            public static var duration: Self { Self(rawValue: "duration") }
            public static var offerMode: Self { Self(rawValue: "offerMode") }
            public static var numberOfPeriods: Self { Self(rawValue: "numberOfPeriods") }
            public static var targetSubscriptionPlanType: Self { Self(rawValue: "targetSubscriptionPlanType") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public static var territory: Self { Self(rawValue: "territory") }
            public static var subscriptionPricePoint: Self { Self(rawValue: "subscriptionPricePoint") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionPromotionalOffers: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var duration: Self { Self(rawValue: "duration") }
            public static var name: Self { Self(rawValue: "name") }
            public static var numberOfPeriods: Self { Self(rawValue: "numberOfPeriods") }
            public static var offerCode: Self { Self(rawValue: "offerCode") }
            public static var offerMode: Self { Self(rawValue: "offerMode") }
            public static var targetSubscriptionPlanType: Self { Self(rawValue: "targetSubscriptionPlanType") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public static var prices: Self { Self(rawValue: "prices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionOfferCodes: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var customerEligibilities: Self { Self(rawValue: "customerEligibilities") }
            public static var offerEligibility: Self { Self(rawValue: "offerEligibility") }
            public static var duration: Self { Self(rawValue: "duration") }
            public static var offerMode: Self { Self(rawValue: "offerMode") }
            public static var numberOfPeriods: Self { Self(rawValue: "numberOfPeriods") }
            public static var totalNumberOfCodes: Self { Self(rawValue: "totalNumberOfCodes") }
            public static var productionCodeCount: Self { Self(rawValue: "productionCodeCount") }
            public static var sandboxCodeCount: Self { Self(rawValue: "sandboxCodeCount") }
            public static var active: Self { Self(rawValue: "active") }
            public static var autoRenewEnabled: Self { Self(rawValue: "autoRenewEnabled") }
            public static var targetSubscriptionPlanType: Self { Self(rawValue: "targetSubscriptionPlanType") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public static var oneTimeUseCodes: Self { Self(rawValue: "oneTimeUseCodes") }
            public static var customCodes: Self { Self(rawValue: "customCodes") }
            public static var prices: Self { Self(rawValue: "prices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionPrices: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var preserved: Self { Self(rawValue: "preserved") }
            public static var planType: Self { Self(rawValue: "planType") }
            public static var territory: Self { Self(rawValue: "territory") }
            public static var subscriptionPricePoint: Self { Self(rawValue: "subscriptionPricePoint") }
            public static var additionalPriceTiers: Self { Self(rawValue: "additionalPriceTiers") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsPromotedPurchases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var visibleForAllUsers: Self { Self(rawValue: "visibleForAllUsers") }
            public static var enabled: Self { Self(rawValue: "enabled") }
            public static var state: Self { Self(rawValue: "state") }
            public static var inAppPurchaseV2: Self { Self(rawValue: "inAppPurchaseV2") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionAvailabilities: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var availableInNewTerritories: Self { Self(rawValue: "availableInNewTerritories") }
            public static var availableTerritories: Self { Self(rawValue: "availableTerritories") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsWinBackOffers: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var offerId: Self { Self(rawValue: "offerId") }
            public static var duration: Self { Self(rawValue: "duration") }
            public static var offerMode: Self { Self(rawValue: "offerMode") }
            public static var periodCount: Self { Self(rawValue: "periodCount") }
            public static var customerEligibilityPaidSubscriptionDurationInMonths: Self { Self(rawValue: "customerEligibilityPaidSubscriptionDurationInMonths") }
            public static var customerEligibilityTimeSinceLastSubscribedInMonths: Self { Self(rawValue: "customerEligibilityTimeSinceLastSubscribedInMonths") }
            public static var customerEligibilityWaitBetweenOffersInMonths: Self { Self(rawValue: "customerEligibilityWaitBetweenOffersInMonths") }
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var endDate: Self { Self(rawValue: "endDate") }
            public static var priority: Self { Self(rawValue: "priority") }
            public static var promotionIntent: Self { Self(rawValue: "promotionIntent") }
            public static var targetSubscriptionPlanType: Self { Self(rawValue: "targetSubscriptionPlanType") }
            public static var prices: Self { Self(rawValue: "prices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var assetToken: Self { Self(rawValue: "assetToken") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var state: Self { Self(rawValue: "state") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionPlanAvailabilities: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var availableInNewTerritories: Self { Self(rawValue: "availableInNewTerritories") }
            public static var planType: Self { Self(rawValue: "planType") }
            public static var availableTerritories: Self { Self(rawValue: "availableTerritories") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public static var image: Self { Self(rawValue: "image") }
            public static var images: Self { Self(rawValue: "images") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsRetentionOffers: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var offerId: Self { Self(rawValue: "offerId") }
            public static var duration: Self { Self(rawValue: "duration") }
            public static var offerMode: Self { Self(rawValue: "offerMode") }
            public static var periodCount: Self { Self(rawValue: "periodCount") }
            public static var customerEligibilityPaidSubscriptionDurationInMonths: Self { Self(rawValue: "customerEligibilityPaidSubscriptionDurationInMonths") }
            public static var customerEligibilityWaitBetweenOffersInMonths: Self { Self(rawValue: "customerEligibilityWaitBetweenOffersInMonths") }
            public static var targetSubscriptionPlanType: Self { Self(rawValue: "targetSubscriptionPlanType") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public static var prices: Self { Self(rawValue: "prices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsRetentionMessages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var versions: Self { Self(rawValue: "versions") }
            public static var subscriptions: Self { Self(rawValue: "subscriptions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var subscriptionLocalizations: Self { Self(rawValue: "subscriptionLocalizations") }
            public static var appStoreReviewScreenshot: Self { Self(rawValue: "appStoreReviewScreenshot") }
            public static var group: Self { Self(rawValue: "group") }
            public static var introductoryOffers: Self { Self(rawValue: "introductoryOffers") }
            public static var promotionalOffers: Self { Self(rawValue: "promotionalOffers") }
            public static var offerCodes: Self { Self(rawValue: "offerCodes") }
            public static var prices: Self { Self(rawValue: "prices") }
            public static var promotedPurchase: Self { Self(rawValue: "promotedPurchase") }
            public static var subscriptionAvailability: Self { Self(rawValue: "subscriptionAvailability") }
            public static var winBackOffers: Self { Self(rawValue: "winBackOffers") }
            public static var images: Self { Self(rawValue: "images") }
            public static var planAvailabilities: Self { Self(rawValue: "planAvailabilities") }
            public static var versions: Self { Self(rawValue: "versions") }
            public static var retentionOffers: Self { Self(rawValue: "retentionOffers") }
            public static var retentionMessage: Self { Self(rawValue: "retentionMessage") }
            public static var retentionMessageOffers: Self { Self(rawValue: "retentionMessageOffers") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'productId'
    public static var productId: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[productId]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'name'
    public static var name: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[name]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Filter, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FilterState]?> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptions
    public static var subscriptions: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsSubscriptions]?> {
        .init(Relation(key: "fields[subscriptions]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionLocalizations
    public static var subscriptionLocalizations: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsSubscriptionLocalizations]?> {
        .init(Relation(key: "fields[subscriptionLocalizations]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionAppStoreReviewScreenshots
    public static var subscriptionAppStoreReviewScreenshots: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsSubscriptionAppStoreReviewScreenshots]?> {
        .init(Relation(key: "fields[subscriptionAppStoreReviewScreenshots]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionGroups
    public static var subscriptionGroups: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsSubscriptionGroups]?> {
        .init(Relation(key: "fields[subscriptionGroups]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionIntroductoryOffers
    public static var subscriptionIntroductoryOffers: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsSubscriptionIntroductoryOffers]?> {
        .init(Relation(key: "fields[subscriptionIntroductoryOffers]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPromotionalOffers
    public static var subscriptionPromotionalOffers: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsSubscriptionPromotionalOffers]?> {
        .init(Relation(key: "fields[subscriptionPromotionalOffers]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionOfferCodes
    public static var subscriptionOfferCodes: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsSubscriptionOfferCodes]?> {
        .init(Relation(key: "fields[subscriptionOfferCodes]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPrices
    public static var subscriptionPrices: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsSubscriptionPrices]?> {
        .init(Relation(key: "fields[subscriptionPrices]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type promotedPurchases
    public static var promotedPurchases: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsPromotedPurchases]?> {
        .init(Relation(key: "fields[promotedPurchases]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionAvailabilities
    public static var subscriptionAvailabilities: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsSubscriptionAvailabilities]?> {
        .init(Relation(key: "fields[subscriptionAvailabilities]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type winBackOffers
    public static var winBackOffers: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsWinBackOffers]?> {
        .init(Relation(key: "fields[winBackOffers]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionImages
    public static var subscriptionImages: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsSubscriptionImages]?> {
        .init(Relation(key: "fields[subscriptionImages]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPlanAvailabilities
    public static var subscriptionPlanAvailabilities: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsSubscriptionPlanAvailabilities]?> {
        .init(Relation(key: "fields[subscriptionPlanAvailabilities]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionVersions
    public static var subscriptionVersions: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsSubscriptionVersions]?> {
        .init(Relation(key: "fields[subscriptionVersions]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type retentionOffers
    public static var retentionOffers: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsRetentionOffers]?> {
        .init(Relation(key: "fields[retentionOffers]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type retentionMessages
    public static var retentionMessages: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.FieldsRetentionMessages]?> {
        .init(Relation(key: "fields[retentionMessages]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related subscriptionLocalizations returned (when they are included)
    public static var subscriptionLocalizations: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[subscriptionLocalizations]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related introductoryOffers returned (when they are included)
    public static var introductoryOffers: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[introductoryOffers]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related promotionalOffers returned (when they are included)
    public static var promotionalOffers: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[promotionalOffers]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related offerCodes returned (when they are included)
    public static var offerCodes: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[offerCodes]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related prices returned (when they are included)
    public static var prices: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[prices]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related winBackOffers returned (when they are included)
    public static var winBackOffers: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[winBackOffers]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related images returned (when they are included)
    public static var images: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[images]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related planAvailabilities returned (when they are included)
    public static var planAvailabilities: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[planAvailabilities]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related versions returned (when they are included)
    public static var versions: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[versions]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related retentionOffers returned (when they are included)
    public static var retentionOffers: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[retentionOffers]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related retentionMessageOffers returned (when they are included)
    public static var retentionMessageOffers: RelationKey<SubscriptionGroupsSubscriptionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[retentionMessageOffers]"))
    }
}
