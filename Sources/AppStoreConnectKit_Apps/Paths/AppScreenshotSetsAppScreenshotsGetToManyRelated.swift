import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppScreenshotSetsAppScreenshotsGetToManyRelated: Endpoint {
    public typealias Response = AppScreenshotsResponse

    public var path: String {
        return "/v1/appScreenshotSets/\(id)/appScreenshots"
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
            URLQueryItem(name: "fields[appScreenshots]", value: parameters.fields[.appScreenshots]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appScreenshotSets]", value: parameters.fields[.appScreenshotSets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppScreenshots
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppScreenshotsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        /// maximum resources per page
        public var limit: Int?

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            limit: Int? = nil,
            include: [Include]? = nil
        ) {
            self.limit = limit
            self.include = include
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsAppScreenshots: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var assetToken: Self { Self(rawValue: "assetToken") }
            public static var assetType: Self { Self(rawValue: "assetType") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var appScreenshotSet: Self { Self(rawValue: "appScreenshotSet") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppScreenshotSets: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var screenshotDisplayType: Self { Self(rawValue: "screenshotDisplayType") }
            public static var appStoreVersionLocalization: Self { Self(rawValue: "appStoreVersionLocalization") }
            public static var appCustomProductPageLocalization: Self { Self(rawValue: "appCustomProductPageLocalization") }
            public static var appStoreVersionExperimentTreatmentLocalization: Self { Self(rawValue: "appStoreVersionExperimentTreatmentLocalization") }
            public static var appScreenshots: Self { Self(rawValue: "appScreenshots") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case appScreenshotSet
        }
    }
}

extension RelationKey where Group == AppScreenshotSetsAppScreenshotsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appScreenshots
    public static var appScreenshots: RelationKey<AppScreenshotSetsAppScreenshotsGetToManyRelated.Parameters.Fields, [AppScreenshotSetsAppScreenshotsGetToManyRelated.Parameters.FieldsAppScreenshots]?> {
        .init(Relation(key: "fields[appScreenshots]"))
    }
}

extension RelationKey where Group == AppScreenshotSetsAppScreenshotsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appScreenshotSets
    public static var appScreenshotSets: RelationKey<AppScreenshotSetsAppScreenshotsGetToManyRelated.Parameters.Fields, [AppScreenshotSetsAppScreenshotsGetToManyRelated.Parameters.FieldsAppScreenshotSets]?> {
        .init(Relation(key: "fields[appScreenshotSets]"))
    }
}
