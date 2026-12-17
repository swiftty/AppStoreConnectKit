import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BetaAppReviewSubmissionsGetCollection: Endpoint {
    public typealias Response = BetaAppReviewSubmissionsResponse

    public var path: String {
        return "/v1/betaAppReviewSubmissions"
    }

    public var parameters: Parameters

    public init(parameters: Parameters) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[betaReviewState]", value: parameters.filter[.betaReviewState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[build]", value: parameters.filter[.build].joined(separator: ",")),
            URLQueryItem(name: "fields[betaAppReviewSubmissions]", value: parameters.fields[.betaAppReviewSubmissions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[builds]", value: parameters.fields[.builds]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of BetaAppReviewSubmissions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BetaAppReviewSubmissionsResponse.self, from: data)
        case 400, 401, 403, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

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

        public struct FilterBetaReviewState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
            public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
            public static var rejected: Self { Self(rawValue: "REJECTED") }
            public static var approved: Self { Self(rawValue: "APPROVED") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBetaAppReviewSubmissions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var betaReviewState: Self { Self(rawValue: "betaReviewState") }
            public static var submittedDate: Self { Self(rawValue: "submittedDate") }
            public static var build: Self { Self(rawValue: "build") }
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

        public enum Include: String, Hashable, Codable, Sendable {
            case build
        }
    }
}

extension RelationKey where Group == BetaAppReviewSubmissionsGetCollection.Parameters.Filter {
    /// filter by attribute 'betaReviewState'
    public static var betaReviewState: RelationKey<BetaAppReviewSubmissionsGetCollection.Parameters.Filter, [BetaAppReviewSubmissionsGetCollection.Parameters.FilterBetaReviewState]?> {
        .init(Relation(key: "filter[betaReviewState]"))
    }
}

extension RelationKey where Group == BetaAppReviewSubmissionsGetCollection.Parameters.Filter {
    /// filter by id(s) of related 'build'
    public static var build: RelationKey<BetaAppReviewSubmissionsGetCollection.Parameters.Filter, [String]> {
        .init(Relation(key: "filter[build]"))
    }
}

extension RelationKey where Group == BetaAppReviewSubmissionsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type betaAppReviewSubmissions
    public static var betaAppReviewSubmissions: RelationKey<BetaAppReviewSubmissionsGetCollection.Parameters.Fields, [BetaAppReviewSubmissionsGetCollection.Parameters.FieldsBetaAppReviewSubmissions]?> {
        .init(Relation(key: "fields[betaAppReviewSubmissions]"))
    }
}

extension RelationKey where Group == BetaAppReviewSubmissionsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type builds
    public static var builds: RelationKey<BetaAppReviewSubmissionsGetCollection.Parameters.Fields, [BetaAppReviewSubmissionsGetCollection.Parameters.FieldsBuilds]?> {
        .init(Relation(key: "fields[builds]"))
    }
}
