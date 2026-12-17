import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct InAppPurchasesV2VersionsGetToManyRelated: Endpoint {
    public typealias Response = InAppPurchaseVersionsResponse

    public var path: String {
        return "/v2/inAppPurchases/\(id)/versions"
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
            URLQueryItem(name: "filter[state]", value: parameters.filter[.state]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseVersions]", value: parameters.fields[.inAppPurchaseVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchases]", value: parameters.fields[.inAppPurchases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseImages]", value: parameters.fields[.inAppPurchaseImages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseLocalizations]", value: parameters.fields[.inAppPurchaseLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[images]", value: parameters.limit[.images].map { String($0) }),
            URLQueryItem(name: "limit[localizations]", value: parameters.limit[.localizations].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of InAppPurchaseVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(InAppPurchaseVersionsResponse.self, from: data)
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

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(include: [Include]? = nil) {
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

        public struct FieldsInAppPurchaseImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var assetToken: Self { Self(rawValue: "assetToken") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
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
            public static var version: Self { Self(rawValue: "version") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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
    }
}

extension RelationKey where Group == InAppPurchasesV2VersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<InAppPurchasesV2VersionsGetToManyRelated.Parameters.Filter, [InAppPurchasesV2VersionsGetToManyRelated.Parameters.FilterState]?> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseVersions
    public static var inAppPurchaseVersions: RelationKey<InAppPurchasesV2VersionsGetToManyRelated.Parameters.Fields, [InAppPurchasesV2VersionsGetToManyRelated.Parameters.FieldsInAppPurchaseVersions]?> {
        .init(Relation(key: "fields[inAppPurchaseVersions]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchases
    public static var inAppPurchases: RelationKey<InAppPurchasesV2VersionsGetToManyRelated.Parameters.Fields, [InAppPurchasesV2VersionsGetToManyRelated.Parameters.FieldsInAppPurchases]?> {
        .init(Relation(key: "fields[inAppPurchases]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseImages
    public static var inAppPurchaseImages: RelationKey<InAppPurchasesV2VersionsGetToManyRelated.Parameters.Fields, [InAppPurchasesV2VersionsGetToManyRelated.Parameters.FieldsInAppPurchaseImages]?> {
        .init(Relation(key: "fields[inAppPurchaseImages]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseLocalizations
    public static var inAppPurchaseLocalizations: RelationKey<InAppPurchasesV2VersionsGetToManyRelated.Parameters.Fields, [InAppPurchasesV2VersionsGetToManyRelated.Parameters.FieldsInAppPurchaseLocalizations]?> {
        .init(Relation(key: "fields[inAppPurchaseLocalizations]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2VersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related images returned (when they are included)
    public static var images: RelationKey<InAppPurchasesV2VersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[images]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2VersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related localizations returned (when they are included)
    public static var localizations: RelationKey<InAppPurchasesV2VersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[localizations]"))
    }
}
