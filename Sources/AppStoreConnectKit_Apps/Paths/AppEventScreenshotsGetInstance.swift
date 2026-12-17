import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppEventScreenshotsGetInstance: Endpoint {
    public typealias Response = AppEventScreenshotResponse

    public var path: String {
        return "/v1/appEventScreenshots/\(id)"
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
            URLQueryItem(name: "fields[appEventScreenshots]", value: parameters.fields[.appEventScreenshots]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appEventLocalizations]", value: parameters.fields[.appEventLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AppEventScreenshot
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppEventScreenshotResponse.self, from: data)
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

        public struct FieldsAppEventScreenshots: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var assetToken: Self { Self(rawValue: "assetToken") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var appEventAssetType: Self { Self(rawValue: "appEventAssetType") }
            public static var appEventLocalization: Self { Self(rawValue: "appEventLocalization") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppEventLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var name: Self { Self(rawValue: "name") }
            public static var shortDescription: Self { Self(rawValue: "shortDescription") }
            public static var longDescription: Self { Self(rawValue: "longDescription") }
            public static var appEvent: Self { Self(rawValue: "appEvent") }
            public static var appEventScreenshots: Self { Self(rawValue: "appEventScreenshots") }
            public static var appEventVideoClips: Self { Self(rawValue: "appEventVideoClips") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case appEventLocalization
        }
    }
}

extension RelationKey where Group == AppEventScreenshotsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appEventScreenshots
    public static var appEventScreenshots: RelationKey<AppEventScreenshotsGetInstance.Parameters.Fields, [AppEventScreenshotsGetInstance.Parameters.FieldsAppEventScreenshots]?> {
        .init(Relation(key: "fields[appEventScreenshots]"))
    }
}

extension RelationKey where Group == AppEventScreenshotsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appEventLocalizations
    public static var appEventLocalizations: RelationKey<AppEventScreenshotsGetInstance.Parameters.Fields, [AppEventScreenshotsGetInstance.Parameters.FieldsAppEventLocalizations]?> {
        .init(Relation(key: "fields[appEventLocalizations]"))
    }
}
