import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppsInAppPurchasesV2GetToManyRelated: Endpoint {
    public typealias Response = InAppPurchasesV2Response

    public var path: String {
        return "/v1/apps/\(id)/inAppPurchasesV2"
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
            URLQueryItem(name: "filter[inAppPurchaseType]", value: parameters.filter[.inAppPurchaseType]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchases]", value: parameters.fields[.inAppPurchases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseLocalizations]", value: parameters.fields[.inAppPurchaseLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseContents]", value: parameters.fields[.inAppPurchaseContents]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseAppStoreReviewScreenshots]", value: parameters.fields[.inAppPurchaseAppStoreReviewScreenshots]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[promotedPurchases]", value: parameters.fields[.promotedPurchases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchasePriceSchedules]", value: parameters.fields[.inAppPurchasePriceSchedules]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseAvailabilities]", value: parameters.fields[.inAppPurchaseAvailabilities]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseImages]", value: parameters.fields[.inAppPurchaseImages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseOfferCodes]", value: parameters.fields[.inAppPurchaseOfferCodes]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseVersions]", value: parameters.fields[.inAppPurchaseVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[inAppPurchaseLocalizations]", value: parameters.limit[.inAppPurchaseLocalizations].map { String($0) }),
            URLQueryItem(name: "limit[images]", value: parameters.limit[.images].map { String($0) }),
            URLQueryItem(name: "limit[offerCodes]", value: parameters.limit[.offerCodes].map { String($0) }),
            URLQueryItem(name: "limit[versions]", value: parameters.limit[.versions].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of InAppPurchases
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(InAppPurchasesV2Response.self, from: data)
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
            public static var waitingForUpload: Self { Self(rawValue: "WAITING_FOR_UPLOAD") }
            public static var processingContent: Self { Self(rawValue: "PROCESSING_CONTENT") }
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

        public struct FilterInAppPurchaseType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var consumable: Self { Self(rawValue: "CONSUMABLE") }
            public static var nonConsumable: Self { Self(rawValue: "NON_CONSUMABLE") }
            public static var nonRenewingSubscription: Self { Self(rawValue: "NON_RENEWING_SUBSCRIPTION") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var nameDesc: Self { Self(rawValue: "-name") }
            public static var inAppPurchaseType: Self { Self(rawValue: "inAppPurchaseType") }
            public static var inAppPurchaseTypeDesc: Self { Self(rawValue: "-inAppPurchaseType") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var productId: Self { Self(rawValue: "productId") }
            public static var inAppPurchaseType: Self { Self(rawValue: "inAppPurchaseType") }
            public static var state: Self { Self(rawValue: "state") }
            public static var reviewNote: Self { Self(rawValue: "reviewNote") }
            public static var familySharable: Self { Self(rawValue: "familySharable") }
            public static var contentHosting: Self { Self(rawValue: "contentHosting") }
            public static var inAppPurchaseLocalizations: Self { Self(rawValue: "inAppPurchaseLocalizations") }
            public static var pricePoints: Self { Self(rawValue: "pricePoints") }
            public static var content: Self { Self(rawValue: "content") }
            public static var appStoreReviewScreenshot: Self { Self(rawValue: "appStoreReviewScreenshot") }
            public static var promotedPurchase: Self { Self(rawValue: "promotedPurchase") }
            public static var iapPriceSchedule: Self { Self(rawValue: "iapPriceSchedule") }
            public static var inAppPurchaseAvailability: Self { Self(rawValue: "inAppPurchaseAvailability") }
            public static var images: Self { Self(rawValue: "images") }
            public static var offerCodes: Self { Self(rawValue: "offerCodes") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchaseLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var description: Self { Self(rawValue: "description") }
            public static var state: Self { Self(rawValue: "state") }
            public static var inAppPurchaseV2: Self { Self(rawValue: "inAppPurchaseV2") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchaseContents: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var url: Self { Self(rawValue: "url") }
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var inAppPurchaseV2: Self { Self(rawValue: "inAppPurchaseV2") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchaseAppStoreReviewScreenshots: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var assetToken: Self { Self(rawValue: "assetToken") }
            public static var assetType: Self { Self(rawValue: "assetType") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var inAppPurchaseV2: Self { Self(rawValue: "inAppPurchaseV2") }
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

        public struct FieldsInAppPurchasePriceSchedules: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var baseTerritory: Self { Self(rawValue: "baseTerritory") }
            public static var manualPrices: Self { Self(rawValue: "manualPrices") }
            public static var automaticPrices: Self { Self(rawValue: "automaticPrices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchaseAvailabilities: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var availableInNewTerritories: Self { Self(rawValue: "availableInNewTerritories") }
            public static var availableTerritories: Self { Self(rawValue: "availableTerritories") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchaseImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var assetToken: Self { Self(rawValue: "assetToken") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var state: Self { Self(rawValue: "state") }
            public static var inAppPurchase: Self { Self(rawValue: "inAppPurchase") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchaseOfferCodes: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var customerEligibilities: Self { Self(rawValue: "customerEligibilities") }
            public static var productionCodeCount: Self { Self(rawValue: "productionCodeCount") }
            public static var sandboxCodeCount: Self { Self(rawValue: "sandboxCodeCount") }
            public static var active: Self { Self(rawValue: "active") }
            public static var oneTimeUseCodes: Self { Self(rawValue: "oneTimeUseCodes") }
            public static var customCodes: Self { Self(rawValue: "customCodes") }
            public static var prices: Self { Self(rawValue: "prices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchaseVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var inAppPurchase: Self { Self(rawValue: "inAppPurchase") }
            public static var image: Self { Self(rawValue: "image") }
            public static var images: Self { Self(rawValue: "images") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var inAppPurchaseLocalizations: Self { Self(rawValue: "inAppPurchaseLocalizations") }
            public static var content: Self { Self(rawValue: "content") }
            public static var appStoreReviewScreenshot: Self { Self(rawValue: "appStoreReviewScreenshot") }
            public static var promotedPurchase: Self { Self(rawValue: "promotedPurchase") }
            public static var iapPriceSchedule: Self { Self(rawValue: "iapPriceSchedule") }
            public static var inAppPurchaseAvailability: Self { Self(rawValue: "inAppPurchaseAvailability") }
            public static var images: Self { Self(rawValue: "images") }
            public static var offerCodes: Self { Self(rawValue: "offerCodes") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Filter {
    /// filter by attribute 'productId'
    public static var productId: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[productId]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Filter {
    /// filter by attribute 'name'
    public static var name: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[name]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Filter, [AppsInAppPurchasesV2GetToManyRelated.Parameters.FilterState]?> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Filter {
    /// filter by attribute 'inAppPurchaseType'
    public static var inAppPurchaseType: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Filter, [AppsInAppPurchasesV2GetToManyRelated.Parameters.FilterInAppPurchaseType]?> {
        .init(Relation(key: "filter[inAppPurchaseType]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchases
    public static var inAppPurchases: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields, [AppsInAppPurchasesV2GetToManyRelated.Parameters.FieldsInAppPurchases]?> {
        .init(Relation(key: "fields[inAppPurchases]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseLocalizations
    public static var inAppPurchaseLocalizations: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields, [AppsInAppPurchasesV2GetToManyRelated.Parameters.FieldsInAppPurchaseLocalizations]?> {
        .init(Relation(key: "fields[inAppPurchaseLocalizations]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseContents
    public static var inAppPurchaseContents: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields, [AppsInAppPurchasesV2GetToManyRelated.Parameters.FieldsInAppPurchaseContents]?> {
        .init(Relation(key: "fields[inAppPurchaseContents]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseAppStoreReviewScreenshots
    public static var inAppPurchaseAppStoreReviewScreenshots: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields, [AppsInAppPurchasesV2GetToManyRelated.Parameters.FieldsInAppPurchaseAppStoreReviewScreenshots]?> {
        .init(Relation(key: "fields[inAppPurchaseAppStoreReviewScreenshots]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type promotedPurchases
    public static var promotedPurchases: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields, [AppsInAppPurchasesV2GetToManyRelated.Parameters.FieldsPromotedPurchases]?> {
        .init(Relation(key: "fields[promotedPurchases]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchasePriceSchedules
    public static var inAppPurchasePriceSchedules: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields, [AppsInAppPurchasesV2GetToManyRelated.Parameters.FieldsInAppPurchasePriceSchedules]?> {
        .init(Relation(key: "fields[inAppPurchasePriceSchedules]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseAvailabilities
    public static var inAppPurchaseAvailabilities: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields, [AppsInAppPurchasesV2GetToManyRelated.Parameters.FieldsInAppPurchaseAvailabilities]?> {
        .init(Relation(key: "fields[inAppPurchaseAvailabilities]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseImages
    public static var inAppPurchaseImages: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields, [AppsInAppPurchasesV2GetToManyRelated.Parameters.FieldsInAppPurchaseImages]?> {
        .init(Relation(key: "fields[inAppPurchaseImages]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseOfferCodes
    public static var inAppPurchaseOfferCodes: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields, [AppsInAppPurchasesV2GetToManyRelated.Parameters.FieldsInAppPurchaseOfferCodes]?> {
        .init(Relation(key: "fields[inAppPurchaseOfferCodes]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseVersions
    public static var inAppPurchaseVersions: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.Fields, [AppsInAppPurchasesV2GetToManyRelated.Parameters.FieldsInAppPurchaseVersions]?> {
        .init(Relation(key: "fields[inAppPurchaseVersions]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.LimitValue {
    /// maximum number of related inAppPurchaseLocalizations returned (when they are included)
    public static var inAppPurchaseLocalizations: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[inAppPurchaseLocalizations]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.LimitValue {
    /// maximum number of related images returned (when they are included)
    public static var images: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[images]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.LimitValue {
    /// maximum number of related offerCodes returned (when they are included)
    public static var offerCodes: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[offerCodes]"))
    }
}

extension RelationKey where Group == AppsInAppPurchasesV2GetToManyRelated.Parameters.LimitValue {
    /// maximum number of related versions returned (when they are included)
    public static var versions: RelationKey<AppsInAppPurchasesV2GetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[versions]"))
    }
}
