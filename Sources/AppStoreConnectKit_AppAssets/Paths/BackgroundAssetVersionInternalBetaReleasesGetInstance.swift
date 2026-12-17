import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BackgroundAssetVersionInternalBetaReleasesGetInstance: Endpoint {
    public typealias Response = BackgroundAssetVersionInternalBetaReleaseResponse

    public var path: String {
        return "/v1/backgroundAssetVersionInternalBetaReleases/\(id)"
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
            URLQueryItem(name: "fields[backgroundAssetVersionInternalBetaReleases]", value: parameters.fields[.backgroundAssetVersionInternalBetaReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssetVersions]", value: parameters.fields[.backgroundAssetVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single BackgroundAssetVersionInternalBetaRelease
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BackgroundAssetVersionInternalBetaReleaseResponse.self, from: data)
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

        public struct FieldsBackgroundAssetVersionInternalBetaReleases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var state: Self { Self(rawValue: "state") }
            public static var backgroundAssetVersion: Self { Self(rawValue: "backgroundAssetVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBackgroundAssetVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var platforms: Self { Self(rawValue: "platforms") }
            public static var state: Self { Self(rawValue: "state") }
            public static var stateDetails: Self { Self(rawValue: "stateDetails") }
            public static var version: Self { Self(rawValue: "version") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var backgroundAsset: Self { Self(rawValue: "backgroundAsset") }
            public static var internalBetaRelease: Self { Self(rawValue: "internalBetaRelease") }
            public static var externalBetaRelease: Self { Self(rawValue: "externalBetaRelease") }
            public static var appStoreRelease: Self { Self(rawValue: "appStoreRelease") }
            public static var assetFile: Self { Self(rawValue: "assetFile") }
            public static var manifestFile: Self { Self(rawValue: "manifestFile") }
            public static var backgroundAssetUploadFiles: Self { Self(rawValue: "backgroundAssetUploadFiles") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case backgroundAssetVersion
        }
    }
}

extension RelationKey where Group == BackgroundAssetVersionInternalBetaReleasesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetVersionInternalBetaReleases
    public static var backgroundAssetVersionInternalBetaReleases: RelationKey<BackgroundAssetVersionInternalBetaReleasesGetInstance.Parameters.Fields, [BackgroundAssetVersionInternalBetaReleasesGetInstance.Parameters.FieldsBackgroundAssetVersionInternalBetaReleases]?> {
        .init(Relation(key: "fields[backgroundAssetVersionInternalBetaReleases]"))
    }
}

extension RelationKey where Group == BackgroundAssetVersionInternalBetaReleasesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetVersions
    public static var backgroundAssetVersions: RelationKey<BackgroundAssetVersionInternalBetaReleasesGetInstance.Parameters.Fields, [BackgroundAssetVersionInternalBetaReleasesGetInstance.Parameters.FieldsBackgroundAssetVersions]?> {
        .init(Relation(key: "fields[backgroundAssetVersions]"))
    }
}
