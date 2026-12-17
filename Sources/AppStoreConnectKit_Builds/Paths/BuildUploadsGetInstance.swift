import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BuildUploadsGetInstance: Endpoint {
    public typealias Response = BuildUploadResponse

    public var path: String {
        return "/v1/buildUploads/\(id)"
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
            URLQueryItem(name: "fields[buildUploads]", value: parameters.fields[.buildUploads]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[builds]", value: parameters.fields[.builds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[buildUploadFiles]", value: parameters.fields[.buildUploadFiles]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single BuildUpload
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BuildUploadResponse.self, from: data)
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

        public struct FieldsBuildUploads: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var cfBundleShortVersionString: Self { Self(rawValue: "cfBundleShortVersionString") }
            public static var cfBundleVersion: Self { Self(rawValue: "cfBundleVersion") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var state: Self { Self(rawValue: "state") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var uploadedDate: Self { Self(rawValue: "uploadedDate") }
            public static var build: Self { Self(rawValue: "build") }
            public static var assetFile: Self { Self(rawValue: "assetFile") }
            public static var assetDescriptionFile: Self { Self(rawValue: "assetDescriptionFile") }
            public static var assetSpiFile: Self { Self(rawValue: "assetSpiFile") }
            public static var buildUploadFiles: Self { Self(rawValue: "buildUploadFiles") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBuilds: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var uploadedDate: Self { Self(rawValue: "uploadedDate") }
            public static var expirationDate: Self { Self(rawValue: "expirationDate") }
            public static var expired: Self { Self(rawValue: "expired") }
            public static var minOsVersion: Self { Self(rawValue: "minOsVersion") }
            public static var lsMinimumSystemVersion: Self { Self(rawValue: "lsMinimumSystemVersion") }
            public static var computedMinMacOsVersion: Self { Self(rawValue: "computedMinMacOsVersion") }
            public static var computedMinVisionOsVersion: Self { Self(rawValue: "computedMinVisionOsVersion") }
            public static var iconAssetToken: Self { Self(rawValue: "iconAssetToken") }
            public static var processingState: Self { Self(rawValue: "processingState") }
            public static var buildAudienceType: Self { Self(rawValue: "buildAudienceType") }
            public static var usesNonExemptEncryption: Self { Self(rawValue: "usesNonExemptEncryption") }
            public static var preReleaseVersion: Self { Self(rawValue: "preReleaseVersion") }
            public static var individualTesters: Self { Self(rawValue: "individualTesters") }
            public static var betaGroups: Self { Self(rawValue: "betaGroups") }
            public static var betaBuildLocalizations: Self { Self(rawValue: "betaBuildLocalizations") }
            public static var appEncryptionDeclaration: Self { Self(rawValue: "appEncryptionDeclaration") }
            public static var betaAppReviewSubmission: Self { Self(rawValue: "betaAppReviewSubmission") }
            public static var app: Self { Self(rawValue: "app") }
            public static var buildBetaDetail: Self { Self(rawValue: "buildBetaDetail") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var icons: Self { Self(rawValue: "icons") }
            public static var buildBundles: Self { Self(rawValue: "buildBundles") }
            public static var buildUpload: Self { Self(rawValue: "buildUpload") }
            public static var perfPowerMetrics: Self { Self(rawValue: "perfPowerMetrics") }
            public static var diagnosticSignatures: Self { Self(rawValue: "diagnosticSignatures") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBuildUploadFiles: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var assetToken: Self { Self(rawValue: "assetToken") }
            public static var assetType: Self { Self(rawValue: "assetType") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var sourceFileChecksums: Self { Self(rawValue: "sourceFileChecksums") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var uti: Self { Self(rawValue: "uti") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var build: Self { Self(rawValue: "build") }
            public static var assetFile: Self { Self(rawValue: "assetFile") }
            public static var assetDescriptionFile: Self { Self(rawValue: "assetDescriptionFile") }
            public static var assetSpiFile: Self { Self(rawValue: "assetSpiFile") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == BuildUploadsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type buildUploads
    public static var buildUploads: RelationKey<BuildUploadsGetInstance.Parameters.Fields, [BuildUploadsGetInstance.Parameters.FieldsBuildUploads]?> {
        .init(Relation(key: "fields[buildUploads]"))
    }
}

extension RelationKey where Group == BuildUploadsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type builds
    public static var builds: RelationKey<BuildUploadsGetInstance.Parameters.Fields, [BuildUploadsGetInstance.Parameters.FieldsBuilds]?> {
        .init(Relation(key: "fields[builds]"))
    }
}

extension RelationKey where Group == BuildUploadsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type buildUploadFiles
    public static var buildUploadFiles: RelationKey<BuildUploadsGetInstance.Parameters.Fields, [BuildUploadsGetInstance.Parameters.FieldsBuildUploadFiles]?> {
        .init(Relation(key: "fields[buildUploadFiles]"))
    }
}
