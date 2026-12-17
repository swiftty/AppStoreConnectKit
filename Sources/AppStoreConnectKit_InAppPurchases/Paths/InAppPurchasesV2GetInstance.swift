import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct InAppPurchasesV2GetInstance: Endpoint {
    public typealias Response = InAppPurchaseV2Response

    public var path: String {
        return "/v2/inAppPurchases/\(id)"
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
            URLQueryItem(name: "fields[inAppPurchases]", value: parameters.fields[.inAppPurchases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseLocalizations]", value: parameters.fields[.inAppPurchaseLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchasePricePoints]", value: parameters.fields[.inAppPurchasePricePoints]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseContents]", value: parameters.fields[.inAppPurchaseContents]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseAppStoreReviewScreenshots]", value: parameters.fields[.inAppPurchaseAppStoreReviewScreenshots]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[promotedPurchases]", value: parameters.fields[.promotedPurchases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchasePriceSchedules]", value: parameters.fields[.inAppPurchasePriceSchedules]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseAvailabilities]", value: parameters.fields[.inAppPurchaseAvailabilities]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseImages]", value: parameters.fields[.inAppPurchaseImages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseOfferCodes]", value: parameters.fields[.inAppPurchaseOfferCodes]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseVersions]", value: parameters.fields[.inAppPurchaseVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[images]", value: parameters.limit[.images].map { String($0) }),
            URLQueryItem(name: "limit[inAppPurchaseLocalizations]", value: parameters.limit[.inAppPurchaseLocalizations].map { String($0) }),
            URLQueryItem(name: "limit[offerCodes]", value: parameters.limit[.offerCodes].map { String($0) }),
            URLQueryItem(name: "limit[pricePoints]", value: parameters.limit[.pricePoints].map { String($0) }),
            URLQueryItem(name: "limit[versions]", value: parameters.limit[.versions].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single InAppPurchase
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(InAppPurchaseV2Response.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public var limit: Limit = Limit()

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(include: [Include]? = nil) {
            self.include = include
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct Limit: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Limit, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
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

        public struct FieldsInAppPurchasePricePoints: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var customerPrice: Self { Self(rawValue: "customerPrice") }
            public static var proceeds: Self { Self(rawValue: "proceeds") }
            public static var territory: Self { Self(rawValue: "territory") }
            public static var equalizations: Self { Self(rawValue: "equalizations") }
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
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchases
    public static var inAppPurchases: RelationKey<InAppPurchasesV2GetInstance.Parameters.Fields, [InAppPurchasesV2GetInstance.Parameters.FieldsInAppPurchases]?> {
        .init(Relation(key: "fields[inAppPurchases]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseLocalizations
    public static var inAppPurchaseLocalizations: RelationKey<InAppPurchasesV2GetInstance.Parameters.Fields, [InAppPurchasesV2GetInstance.Parameters.FieldsInAppPurchaseLocalizations]?> {
        .init(Relation(key: "fields[inAppPurchaseLocalizations]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchasePricePoints
    public static var inAppPurchasePricePoints: RelationKey<InAppPurchasesV2GetInstance.Parameters.Fields, [InAppPurchasesV2GetInstance.Parameters.FieldsInAppPurchasePricePoints]?> {
        .init(Relation(key: "fields[inAppPurchasePricePoints]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseContents
    public static var inAppPurchaseContents: RelationKey<InAppPurchasesV2GetInstance.Parameters.Fields, [InAppPurchasesV2GetInstance.Parameters.FieldsInAppPurchaseContents]?> {
        .init(Relation(key: "fields[inAppPurchaseContents]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseAppStoreReviewScreenshots
    public static var inAppPurchaseAppStoreReviewScreenshots: RelationKey<InAppPurchasesV2GetInstance.Parameters.Fields, [InAppPurchasesV2GetInstance.Parameters.FieldsInAppPurchaseAppStoreReviewScreenshots]?> {
        .init(Relation(key: "fields[inAppPurchaseAppStoreReviewScreenshots]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type promotedPurchases
    public static var promotedPurchases: RelationKey<InAppPurchasesV2GetInstance.Parameters.Fields, [InAppPurchasesV2GetInstance.Parameters.FieldsPromotedPurchases]?> {
        .init(Relation(key: "fields[promotedPurchases]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchasePriceSchedules
    public static var inAppPurchasePriceSchedules: RelationKey<InAppPurchasesV2GetInstance.Parameters.Fields, [InAppPurchasesV2GetInstance.Parameters.FieldsInAppPurchasePriceSchedules]?> {
        .init(Relation(key: "fields[inAppPurchasePriceSchedules]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseAvailabilities
    public static var inAppPurchaseAvailabilities: RelationKey<InAppPurchasesV2GetInstance.Parameters.Fields, [InAppPurchasesV2GetInstance.Parameters.FieldsInAppPurchaseAvailabilities]?> {
        .init(Relation(key: "fields[inAppPurchaseAvailabilities]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseImages
    public static var inAppPurchaseImages: RelationKey<InAppPurchasesV2GetInstance.Parameters.Fields, [InAppPurchasesV2GetInstance.Parameters.FieldsInAppPurchaseImages]?> {
        .init(Relation(key: "fields[inAppPurchaseImages]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseOfferCodes
    public static var inAppPurchaseOfferCodes: RelationKey<InAppPurchasesV2GetInstance.Parameters.Fields, [InAppPurchasesV2GetInstance.Parameters.FieldsInAppPurchaseOfferCodes]?> {
        .init(Relation(key: "fields[inAppPurchaseOfferCodes]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseVersions
    public static var inAppPurchaseVersions: RelationKey<InAppPurchasesV2GetInstance.Parameters.Fields, [InAppPurchasesV2GetInstance.Parameters.FieldsInAppPurchaseVersions]?> {
        .init(Relation(key: "fields[inAppPurchaseVersions]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Limit {
    /// maximum number of related images returned (when they are included)
    public static var images: RelationKey<InAppPurchasesV2GetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[images]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Limit {
    /// maximum number of related inAppPurchaseLocalizations returned (when they are included)
    public static var inAppPurchaseLocalizations: RelationKey<InAppPurchasesV2GetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[inAppPurchaseLocalizations]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Limit {
    /// maximum number of related offerCodes returned (when they are included)
    public static var offerCodes: RelationKey<InAppPurchasesV2GetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[offerCodes]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Limit {
    /// maximum number of related pricePoints returned (when they are included)
    public static var pricePoints: RelationKey<InAppPurchasesV2GetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[pricePoints]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2GetInstance.Parameters.Limit {
    /// maximum number of related versions returned (when they are included)
    public static var versions: RelationKey<InAppPurchasesV2GetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[versions]"))
    }
}
