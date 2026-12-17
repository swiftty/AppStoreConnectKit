import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppClipsAppClipDefaultExperiencesGetToManyRelated: Endpoint {
    public typealias Response = AppClipDefaultExperiencesResponse

    public var path: String {
        return "/v1/appClips/\(id)/appClipDefaultExperiences"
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
            URLQueryItem(name: "exists[releaseWithAppStoreVersion]", value: parameters.exists[.releaseWithAppStoreVersion].map { String(describing: $0) }),
            URLQueryItem(name: "fields[appClipDefaultExperiences]", value: parameters.fields[.appClipDefaultExperiences]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appClips]", value: parameters.fields[.appClips]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersions]", value: parameters.fields[.appStoreVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appClipDefaultExperienceLocalizations]", value: parameters.fields[.appClipDefaultExperienceLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appClipAppStoreReviewDetails]", value: parameters.fields[.appClipAppStoreReviewDetails]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[appClipDefaultExperienceLocalizations]", value: parameters.limit[.appClipDefaultExperienceLocalizations].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppClipDefaultExperiences
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppClipDefaultExperiencesResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var exists: Exists = Exists()

        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(include: [Include]? = nil) {
            self.include = include
        }

        public struct Exists: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Exists, T>) -> T {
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

        public struct LimitValue: Hashable, Sendable {
            /// maximum resources per page
            public subscript() -> Int? {
                get { self[RelationKey<LimitValue, Int?>(Relation(key: "limit"))] }
                set { self[RelationKey<LimitValue, Int?>(Relation(key: "limit"))] = newValue }
            }

            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<LimitValue, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsAppClipDefaultExperiences: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var action: Self { Self(rawValue: "action") }
            public static var appClip: Self { Self(rawValue: "appClip") }
            public static var releaseWithAppStoreVersion: Self { Self(rawValue: "releaseWithAppStoreVersion") }
            public static var appClipDefaultExperienceLocalizations: Self { Self(rawValue: "appClipDefaultExperienceLocalizations") }
            public static var appClipAppStoreReviewDetail: Self { Self(rawValue: "appClipAppStoreReviewDetail") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppClips: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var bundleId: Self { Self(rawValue: "bundleId") }
            public static var app: Self { Self(rawValue: "app") }
            public static var appClipDefaultExperiences: Self { Self(rawValue: "appClipDefaultExperiences") }
            public static var appClipAdvancedExperiences: Self { Self(rawValue: "appClipAdvancedExperiences") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var platform: Self { Self(rawValue: "platform") }
            public static var versionString: Self { Self(rawValue: "versionString") }
            public static var appStoreState: Self { Self(rawValue: "appStoreState") }
            public static var appVersionState: Self { Self(rawValue: "appVersionState") }
            public static var copyright: Self { Self(rawValue: "copyright") }
            public static var reviewType: Self { Self(rawValue: "reviewType") }
            public static var releaseType: Self { Self(rawValue: "releaseType") }
            public static var earliestReleaseDate: Self { Self(rawValue: "earliestReleaseDate") }
            public static var usesIdfa: Self { Self(rawValue: "usesIdfa") }
            public static var downloadable: Self { Self(rawValue: "downloadable") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var app: Self { Self(rawValue: "app") }
            public static var appStoreVersionLocalizations: Self { Self(rawValue: "appStoreVersionLocalizations") }
            public static var build: Self { Self(rawValue: "build") }
            public static var appStoreVersionPhasedRelease: Self { Self(rawValue: "appStoreVersionPhasedRelease") }
            public static var gameCenterAppVersion: Self { Self(rawValue: "gameCenterAppVersion") }
            public static var routingAppCoverage: Self { Self(rawValue: "routingAppCoverage") }
            public static var appStoreReviewDetail: Self { Self(rawValue: "appStoreReviewDetail") }
            public static var appStoreVersionSubmission: Self { Self(rawValue: "appStoreVersionSubmission") }
            public static var appClipDefaultExperience: Self { Self(rawValue: "appClipDefaultExperience") }
            public static var appStoreVersionExperiments: Self { Self(rawValue: "appStoreVersionExperiments") }
            public static var appStoreVersionExperimentsV2: Self { Self(rawValue: "appStoreVersionExperimentsV2") }
            public static var customerReviews: Self { Self(rawValue: "customerReviews") }
            public static var alternativeDistributionPackage: Self { Self(rawValue: "alternativeDistributionPackage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppClipDefaultExperienceLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var subtitle: Self { Self(rawValue: "subtitle") }
            public static var appClipDefaultExperience: Self { Self(rawValue: "appClipDefaultExperience") }
            public static var appClipHeaderImage: Self { Self(rawValue: "appClipHeaderImage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppClipAppStoreReviewDetails: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var invocationUrls: Self { Self(rawValue: "invocationUrls") }
            public static var appClipDefaultExperience: Self { Self(rawValue: "appClipDefaultExperience") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appClip: Self { Self(rawValue: "appClip") }
            public static var releaseWithAppStoreVersion: Self { Self(rawValue: "releaseWithAppStoreVersion") }
            public static var appClipDefaultExperienceLocalizations: Self { Self(rawValue: "appClipDefaultExperienceLocalizations") }
            public static var appClipAppStoreReviewDetail: Self { Self(rawValue: "appClipAppStoreReviewDetail") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.Exists {
    /// filter by existence or non-existence of related 'releaseWithAppStoreVersion'
    public static var releaseWithAppStoreVersion: RelationKey<AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.Exists, Bool?> {
        .init(Relation(key: "exists[releaseWithAppStoreVersion]"))
    }
}

extension RelationKey where Group == AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appClipDefaultExperiences
    public static var appClipDefaultExperiences: RelationKey<AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.Fields, [AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.FieldsAppClipDefaultExperiences]?> {
        .init(Relation(key: "fields[appClipDefaultExperiences]"))
    }
}

extension RelationKey where Group == AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appClips
    public static var appClips: RelationKey<AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.Fields, [AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.FieldsAppClips]?> {
        .init(Relation(key: "fields[appClips]"))
    }
}

extension RelationKey where Group == AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersions
    public static var appStoreVersions: RelationKey<AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.Fields, [AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.FieldsAppStoreVersions]?> {
        .init(Relation(key: "fields[appStoreVersions]"))
    }
}

extension RelationKey where Group == AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appClipDefaultExperienceLocalizations
    public static var appClipDefaultExperienceLocalizations: RelationKey<AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.Fields, [AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.FieldsAppClipDefaultExperienceLocalizations]?> {
        .init(Relation(key: "fields[appClipDefaultExperienceLocalizations]"))
    }
}

extension RelationKey where Group == AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appClipAppStoreReviewDetails
    public static var appClipAppStoreReviewDetails: RelationKey<AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.Fields, [AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.FieldsAppClipAppStoreReviewDetails]?> {
        .init(Relation(key: "fields[appClipAppStoreReviewDetails]"))
    }
}

extension RelationKey where Group == AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related appClipDefaultExperienceLocalizations returned (when they are included)
    public static var appClipDefaultExperienceLocalizations: RelationKey<AppClipsAppClipDefaultExperiencesGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appClipDefaultExperienceLocalizations]"))
    }
}
