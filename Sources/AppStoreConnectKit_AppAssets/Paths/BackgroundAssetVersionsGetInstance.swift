import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BackgroundAssetVersionsGetInstance: Endpoint {
    public typealias Response = BackgroundAssetVersionResponse

    public var path: String {
        return "/v1/backgroundAssetVersions/\(id)"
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
            URLQueryItem(name: "fields[backgroundAssetVersions]", value: parameters.fields[.backgroundAssetVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssets]", value: parameters.fields[.backgroundAssets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssetVersionInternalBetaReleases]", value: parameters.fields[.backgroundAssetVersionInternalBetaReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssetVersionExternalBetaReleases]", value: parameters.fields[.backgroundAssetVersionExternalBetaReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssetVersionAppStoreReleases]", value: parameters.fields[.backgroundAssetVersionAppStoreReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssetUploadFiles]", value: parameters.fields[.backgroundAssetUploadFiles]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single BackgroundAssetVersion
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BackgroundAssetVersionResponse.self, from: data)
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

        public struct FieldsBackgroundAssets: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var archived: Self { Self(rawValue: "archived") }
            public static var assetPackIdentifier: Self { Self(rawValue: "assetPackIdentifier") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var usedBytes: Self { Self(rawValue: "usedBytes") }
            public static var app: Self { Self(rawValue: "app") }
            public static var versions: Self { Self(rawValue: "versions") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var internalBetaVersion: Self { Self(rawValue: "internalBetaVersion") }
            public static var externalBetaVersion: Self { Self(rawValue: "externalBetaVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

        public struct FieldsBackgroundAssetVersionExternalBetaReleases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var state: Self { Self(rawValue: "state") }
            public static var backgroundAssetVersion: Self { Self(rawValue: "backgroundAssetVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBackgroundAssetVersionAppStoreReleases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var state: Self { Self(rawValue: "state") }
            public static var backgroundAssetVersion: Self { Self(rawValue: "backgroundAssetVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBackgroundAssetUploadFiles: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var assetToken: Self { Self(rawValue: "assetToken") }
            public static var assetType: Self { Self(rawValue: "assetType") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var sourceFileChecksums: Self { Self(rawValue: "sourceFileChecksums") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var backgroundAsset: Self { Self(rawValue: "backgroundAsset") }
            public static var internalBetaRelease: Self { Self(rawValue: "internalBetaRelease") }
            public static var externalBetaRelease: Self { Self(rawValue: "externalBetaRelease") }
            public static var appStoreRelease: Self { Self(rawValue: "appStoreRelease") }
            public static var assetFile: Self { Self(rawValue: "assetFile") }
            public static var manifestFile: Self { Self(rawValue: "manifestFile") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == BackgroundAssetVersionsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetVersions
    public static var backgroundAssetVersions: RelationKey<BackgroundAssetVersionsGetInstance.Parameters.Fields, [BackgroundAssetVersionsGetInstance.Parameters.FieldsBackgroundAssetVersions]?> {
        .init(Relation(key: "fields[backgroundAssetVersions]"))
    }
}

extension RelationKey where Group == BackgroundAssetVersionsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssets
    public static var backgroundAssets: RelationKey<BackgroundAssetVersionsGetInstance.Parameters.Fields, [BackgroundAssetVersionsGetInstance.Parameters.FieldsBackgroundAssets]?> {
        .init(Relation(key: "fields[backgroundAssets]"))
    }
}

extension RelationKey where Group == BackgroundAssetVersionsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetVersionInternalBetaReleases
    public static var backgroundAssetVersionInternalBetaReleases: RelationKey<BackgroundAssetVersionsGetInstance.Parameters.Fields, [BackgroundAssetVersionsGetInstance.Parameters.FieldsBackgroundAssetVersionInternalBetaReleases]?> {
        .init(Relation(key: "fields[backgroundAssetVersionInternalBetaReleases]"))
    }
}

extension RelationKey where Group == BackgroundAssetVersionsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetVersionExternalBetaReleases
    public static var backgroundAssetVersionExternalBetaReleases: RelationKey<BackgroundAssetVersionsGetInstance.Parameters.Fields, [BackgroundAssetVersionsGetInstance.Parameters.FieldsBackgroundAssetVersionExternalBetaReleases]?> {
        .init(Relation(key: "fields[backgroundAssetVersionExternalBetaReleases]"))
    }
}

extension RelationKey where Group == BackgroundAssetVersionsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetVersionAppStoreReleases
    public static var backgroundAssetVersionAppStoreReleases: RelationKey<BackgroundAssetVersionsGetInstance.Parameters.Fields, [BackgroundAssetVersionsGetInstance.Parameters.FieldsBackgroundAssetVersionAppStoreReleases]?> {
        .init(Relation(key: "fields[backgroundAssetVersionAppStoreReleases]"))
    }
}

extension RelationKey where Group == BackgroundAssetVersionsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetUploadFiles
    public static var backgroundAssetUploadFiles: RelationKey<BackgroundAssetVersionsGetInstance.Parameters.Fields, [BackgroundAssetVersionsGetInstance.Parameters.FieldsBackgroundAssetUploadFiles]?> {
        .init(Relation(key: "fields[backgroundAssetUploadFiles]"))
    }
}
