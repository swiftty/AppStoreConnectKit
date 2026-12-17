import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppsBetaFeedbackCrashSubmissionsGetToManyRelated: Endpoint {
    public typealias Response = BetaFeedbackCrashSubmissionsResponse

    public var path: String {
        return "/v1/apps/\(id)/betaFeedbackCrashSubmissions"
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
            URLQueryItem(name: "filter[deviceModel]", value: parameters.filter[.deviceModel]?.joined(separator: ",")),
            URLQueryItem(name: "filter[osVersion]", value: parameters.filter[.osVersion]?.joined(separator: ",")),
            URLQueryItem(name: "filter[appPlatform]", value: parameters.filter[.appPlatform]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[devicePlatform]", value: parameters.filter[.devicePlatform]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[build]", value: parameters.filter[.build]?.joined(separator: ",")),
            URLQueryItem(name: "filter[build.preReleaseVersion]", value: parameters.filter[.buildPreReleaseVersion]?.joined(separator: ",")),
            URLQueryItem(name: "filter[tester]", value: parameters.filter[.tester]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaFeedbackCrashSubmissions]", value: parameters.fields[.betaFeedbackCrashSubmissions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[builds]", value: parameters.fields[.builds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaTesters]", value: parameters.fields[.betaTesters]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of BetaFeedbackCrashSubmissions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BetaFeedbackCrashSubmissionsResponse.self, from: data)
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

        public struct FilterAppPlatform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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

        public struct FilterDevicePlatform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var createdDateDesc: Self { Self(rawValue: "-createdDate") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBetaFeedbackCrashSubmissions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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
            public static var crashLog: Self { Self(rawValue: "crashLog") }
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

extension RelationKey where Group == AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'deviceModel'
    public static var deviceModel: RelationKey<AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[deviceModel]"))
    }
}

extension RelationKey where Group == AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'osVersion'
    public static var osVersion: RelationKey<AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[osVersion]"))
    }
}

extension RelationKey where Group == AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'appPlatform'
    public static var appPlatform: RelationKey<AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter, [AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.FilterAppPlatform]?> {
        .init(Relation(key: "filter[appPlatform]"))
    }
}

extension RelationKey where Group == AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'devicePlatform'
    public static var devicePlatform: RelationKey<AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter, [AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.FilterDevicePlatform]?> {
        .init(Relation(key: "filter[devicePlatform]"))
    }
}

extension RelationKey where Group == AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'build'
    public static var build: RelationKey<AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[build]"))
    }
}

extension RelationKey where Group == AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'build.preReleaseVersion'
    public static var buildPreReleaseVersion: RelationKey<AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[build.preReleaseVersion]"))
    }
}

extension RelationKey where Group == AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'tester'
    public static var tester: RelationKey<AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[tester]"))
    }
}

extension RelationKey where Group == AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type betaFeedbackCrashSubmissions
    public static var betaFeedbackCrashSubmissions: RelationKey<AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Fields, [AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.FieldsBetaFeedbackCrashSubmissions]?> {
        .init(Relation(key: "fields[betaFeedbackCrashSubmissions]"))
    }
}

extension RelationKey where Group == AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type builds
    public static var builds: RelationKey<AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Fields, [AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.FieldsBuilds]?> {
        .init(Relation(key: "fields[builds]"))
    }
}

extension RelationKey where Group == AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type betaTesters
    public static var betaTesters: RelationKey<AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.Fields, [AppsBetaFeedbackCrashSubmissionsGetToManyRelated.Parameters.FieldsBetaTesters]?> {
        .init(Relation(key: "fields[betaTesters]"))
    }
}
