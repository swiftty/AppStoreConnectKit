import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct InAppPurchasesV2AppStoreReviewScreenshotGetToOneRelated: Endpoint {
    public typealias Response = InAppPurchaseAppStoreReviewScreenshotResponse

    public var path: String {
        return "/v2/inAppPurchases/\(id)/appStoreReviewScreenshot"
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
            URLQueryItem(name: "fields[inAppPurchaseAppStoreReviewScreenshots]", value: parameters.fields[.inAppPurchaseAppStoreReviewScreenshots]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchases]", value: parameters.fields[.inAppPurchases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single InAppPurchaseAppStoreReviewScreenshot
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(InAppPurchaseAppStoreReviewScreenshotResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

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

        public enum Include: String, Hashable, Codable, Sendable {
            case inAppPurchaseV2
        }
    }
}

extension RelationKey where Group == InAppPurchasesV2AppStoreReviewScreenshotGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseAppStoreReviewScreenshots
    public static var inAppPurchaseAppStoreReviewScreenshots: RelationKey<InAppPurchasesV2AppStoreReviewScreenshotGetToOneRelated.Parameters.Fields, [InAppPurchasesV2AppStoreReviewScreenshotGetToOneRelated.Parameters.FieldsInAppPurchaseAppStoreReviewScreenshots]?> {
        .init(Relation(key: "fields[inAppPurchaseAppStoreReviewScreenshots]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2AppStoreReviewScreenshotGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchases
    public static var inAppPurchases: RelationKey<InAppPurchasesV2AppStoreReviewScreenshotGetToOneRelated.Parameters.Fields, [InAppPurchasesV2AppStoreReviewScreenshotGetToOneRelated.Parameters.FieldsInAppPurchases]?> {
        .init(Relation(key: "fields[inAppPurchases]"))
    }
}
