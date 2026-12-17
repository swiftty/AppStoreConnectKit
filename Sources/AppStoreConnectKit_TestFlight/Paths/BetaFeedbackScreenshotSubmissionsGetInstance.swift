import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BetaFeedbackScreenshotSubmissionsGetInstance: Endpoint {
    public typealias Response = BetaFeedbackScreenshotSubmissionResponse

    public var path: String {
        return "/v1/betaFeedbackScreenshotSubmissions/\(id)"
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
            URLQueryItem(name: "fields[betaFeedbackScreenshotSubmissions]", value: parameters.fields[.betaFeedbackScreenshotSubmissions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[builds]", value: parameters.fields[.builds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaTesters]", value: parameters.fields[.betaTesters]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single BetaFeedbackScreenshotSubmission
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BetaFeedbackScreenshotSubmissionResponse.self, from: data)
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

        public struct FieldsBetaFeedbackScreenshotSubmissions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var comment: Self { Self(rawValue: "comment") }
            public static var email: Self { Self(rawValue: "email") }
            public static var deviceModel: Self { Self(rawValue: "deviceModel") }
            public static var osVersion: Self { Self(rawValue: "osVersion") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var timeZone: Self { Self(rawValue: "timeZone") }
            public static var architecture: Self { Self(rawValue: "architecture") }
            public static var connectionType: Self { Self(rawValue: "connectionType") }
            public static var pairedAppleWatch: Self { Self(rawValue: "pairedAppleWatch") }
            public static var appUptimeInMilliseconds: Self { Self(rawValue: "appUptimeInMilliseconds") }
            public static var diskBytesAvailable: Self { Self(rawValue: "diskBytesAvailable") }
            public static var diskBytesTotal: Self { Self(rawValue: "diskBytesTotal") }
            public static var batteryPercentage: Self { Self(rawValue: "batteryPercentage") }
            public static var screenWidthInPoints: Self { Self(rawValue: "screenWidthInPoints") }
            public static var screenHeightInPoints: Self { Self(rawValue: "screenHeightInPoints") }
            public static var appPlatform: Self { Self(rawValue: "appPlatform") }
            public static var devicePlatform: Self { Self(rawValue: "devicePlatform") }
            public static var deviceFamily: Self { Self(rawValue: "deviceFamily") }
            public static var buildBundleId: Self { Self(rawValue: "buildBundleId") }
            public static var screenshots: Self { Self(rawValue: "screenshots") }
            public static var build: Self { Self(rawValue: "build") }
            public static var tester: Self { Self(rawValue: "tester") }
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

        public struct FieldsBetaTesters: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var firstName: Self { Self(rawValue: "firstName") }
            public static var lastName: Self { Self(rawValue: "lastName") }
            public static var email: Self { Self(rawValue: "email") }
            public static var inviteType: Self { Self(rawValue: "inviteType") }
            public static var state: Self { Self(rawValue: "state") }
            public static var appDevices: Self { Self(rawValue: "appDevices") }
            public static var apps: Self { Self(rawValue: "apps") }
            public static var betaGroups: Self { Self(rawValue: "betaGroups") }
            public static var builds: Self { Self(rawValue: "builds") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var build: Self { Self(rawValue: "build") }
            public static var tester: Self { Self(rawValue: "tester") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == BetaFeedbackScreenshotSubmissionsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type betaFeedbackScreenshotSubmissions
    public static var betaFeedbackScreenshotSubmissions: RelationKey<BetaFeedbackScreenshotSubmissionsGetInstance.Parameters.Fields, [BetaFeedbackScreenshotSubmissionsGetInstance.Parameters.FieldsBetaFeedbackScreenshotSubmissions]?> {
        .init(Relation(key: "fields[betaFeedbackScreenshotSubmissions]"))
    }
}

extension RelationKey where Group == BetaFeedbackScreenshotSubmissionsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type builds
    public static var builds: RelationKey<BetaFeedbackScreenshotSubmissionsGetInstance.Parameters.Fields, [BetaFeedbackScreenshotSubmissionsGetInstance.Parameters.FieldsBuilds]?> {
        .init(Relation(key: "fields[builds]"))
    }
}

extension RelationKey where Group == BetaFeedbackScreenshotSubmissionsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type betaTesters
    public static var betaTesters: RelationKey<BetaFeedbackScreenshotSubmissionsGetInstance.Parameters.Fields, [BetaFeedbackScreenshotSubmissionsGetInstance.Parameters.FieldsBetaTesters]?> {
        .init(Relation(key: "fields[betaTesters]"))
    }
}
