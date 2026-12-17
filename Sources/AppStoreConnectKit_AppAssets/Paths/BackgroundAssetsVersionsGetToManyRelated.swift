import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BackgroundAssetsVersionsGetToManyRelated: Endpoint {
    public typealias Response = BackgroundAssetVersionsResponse

    public var path: String {
        return "/v1/backgroundAssets/\(id)/versions"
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
            URLQueryItem(name: "filter[locale]", value: parameters.filter[.locale]?.joined(separator: ",")),
            URLQueryItem(name: "filter[platforms]", value: parameters.filter[.platforms]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[state]", value: parameters.filter[.state]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[version]", value: parameters.filter[.version]?.joined(separator: ",")),
            URLQueryItem(name: "filter[internalBetaRelease.state]", value: parameters.filter[.internalBetaReleaseState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[externalBetaRelease.state]", value: parameters.filter[.externalBetaReleaseState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[appStoreRelease.state]", value: parameters.filter[.appStoreReleaseState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssetVersions]", value: parameters.fields[.backgroundAssetVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssets]", value: parameters.fields[.backgroundAssets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssetVersionInternalBetaReleases]", value: parameters.fields[.backgroundAssetVersionInternalBetaReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssetVersionExternalBetaReleases]", value: parameters.fields[.backgroundAssetVersionExternalBetaReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssetVersionAppStoreReleases]", value: parameters.fields[.backgroundAssetVersionAppStoreReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[backgroundAssetUploadFiles]", value: parameters.fields[.backgroundAssetUploadFiles]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of BackgroundAssetVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BackgroundAssetVersionsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        /// comma-separated list of sort expressions; resources will be sorted as specified
        public var sort: [Sort]?

        /// maximum resources per page
        public var limit: Int?

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            sort: [Sort]? = nil,
            limit: Int? = nil,
            include: [Include]? = nil
        ) {
            self.sort = sort
            self.limit = limit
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

        public struct FilterPlatforms: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var iOS: Self { Self(rawValue: "IOS") }
            public static var macOS: Self { Self(rawValue: "MAC_OS") }
            public static var tvOS: Self { Self(rawValue: "TV_OS") }
            public static var visionOS: Self { Self(rawValue: "VISION_OS") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var awaitingUpload: Self { Self(rawValue: "AWAITING_UPLOAD") }
            public static var processing: Self { Self(rawValue: "PROCESSING") }
            public static var failed: Self { Self(rawValue: "FAILED") }
            public static var complete: Self { Self(rawValue: "COMPLETE") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterInternalBetaReleaseState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var readyForTesting: Self { Self(rawValue: "READY_FOR_TESTING") }
            public static var superseded: Self { Self(rawValue: "SUPERSEDED") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterExternalBetaReleaseState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var readyForBetaSubmission: Self { Self(rawValue: "READY_FOR_BETA_SUBMISSION") }
            public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
            public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
            public static var rejected: Self { Self(rawValue: "REJECTED") }
            public static var processingForTesting: Self { Self(rawValue: "PROCESSING_FOR_TESTING") }
            public static var readyForTesting: Self { Self(rawValue: "READY_FOR_TESTING") }
            public static var superseded: Self { Self(rawValue: "SUPERSEDED") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterAppStoreReleaseState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
            public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
            public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
            public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
            public static var accepted: Self { Self(rawValue: "ACCEPTED") }
            public static var rejected: Self { Self(rawValue: "REJECTED") }
            public static var processingForDistribution: Self { Self(rawValue: "PROCESSING_FOR_DISTRIBUTION") }
            public static var readyForDistribution: Self { Self(rawValue: "READY_FOR_DISTRIBUTION") }
            public static var superseded: Self { Self(rawValue: "SUPERSEDED") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var versionDesc: Self { Self(rawValue: "-version") }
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

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'locale'
    public static var locale: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[locale]"))
    }
}

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'platforms'
    public static var platforms: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter, [BackgroundAssetsVersionsGetToManyRelated.Parameters.FilterPlatforms]?> {
        .init(Relation(key: "filter[platforms]"))
    }
}

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter, [BackgroundAssetsVersionsGetToManyRelated.Parameters.FilterState]?> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'version'
    public static var version: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[version]"))
    }
}

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'internalBetaRelease.state'
    public static var internalBetaReleaseState: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter, [BackgroundAssetsVersionsGetToManyRelated.Parameters.FilterInternalBetaReleaseState]?> {
        .init(Relation(key: "filter[internalBetaRelease.state]"))
    }
}

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'externalBetaRelease.state'
    public static var externalBetaReleaseState: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter, [BackgroundAssetsVersionsGetToManyRelated.Parameters.FilterExternalBetaReleaseState]?> {
        .init(Relation(key: "filter[externalBetaRelease.state]"))
    }
}

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'appStoreRelease.state'
    public static var appStoreReleaseState: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Filter, [BackgroundAssetsVersionsGetToManyRelated.Parameters.FilterAppStoreReleaseState]?> {
        .init(Relation(key: "filter[appStoreRelease.state]"))
    }
}

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetVersions
    public static var backgroundAssetVersions: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Fields, [BackgroundAssetsVersionsGetToManyRelated.Parameters.FieldsBackgroundAssetVersions]?> {
        .init(Relation(key: "fields[backgroundAssetVersions]"))
    }
}

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssets
    public static var backgroundAssets: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Fields, [BackgroundAssetsVersionsGetToManyRelated.Parameters.FieldsBackgroundAssets]?> {
        .init(Relation(key: "fields[backgroundAssets]"))
    }
}

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetVersionInternalBetaReleases
    public static var backgroundAssetVersionInternalBetaReleases: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Fields, [BackgroundAssetsVersionsGetToManyRelated.Parameters.FieldsBackgroundAssetVersionInternalBetaReleases]?> {
        .init(Relation(key: "fields[backgroundAssetVersionInternalBetaReleases]"))
    }
}

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetVersionExternalBetaReleases
    public static var backgroundAssetVersionExternalBetaReleases: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Fields, [BackgroundAssetsVersionsGetToManyRelated.Parameters.FieldsBackgroundAssetVersionExternalBetaReleases]?> {
        .init(Relation(key: "fields[backgroundAssetVersionExternalBetaReleases]"))
    }
}

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetVersionAppStoreReleases
    public static var backgroundAssetVersionAppStoreReleases: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Fields, [BackgroundAssetsVersionsGetToManyRelated.Parameters.FieldsBackgroundAssetVersionAppStoreReleases]?> {
        .init(Relation(key: "fields[backgroundAssetVersionAppStoreReleases]"))
    }
}

extension RelationKey where Group == BackgroundAssetsVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type backgroundAssetUploadFiles
    public static var backgroundAssetUploadFiles: RelationKey<BackgroundAssetsVersionsGetToManyRelated.Parameters.Fields, [BackgroundAssetsVersionsGetToManyRelated.Parameters.FieldsBackgroundAssetUploadFiles]?> {
        .init(Relation(key: "fields[backgroundAssetUploadFiles]"))
    }
}
