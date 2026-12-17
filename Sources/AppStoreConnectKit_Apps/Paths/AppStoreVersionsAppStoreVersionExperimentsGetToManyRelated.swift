import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated: Endpoint {
    public typealias Response = AppStoreVersionExperimentsResponse

    public var path: String {
        return "/v1/appStoreVersions/\(id)/appStoreVersionExperiments"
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
            URLQueryItem(name: "filter[state]", value: parameters.filter[.state]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionExperiments]", value: parameters.fields[.appStoreVersionExperiments]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersions]", value: parameters.fields[.appStoreVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionExperimentTreatments]", value: parameters.fields[.appStoreVersionExperimentTreatments]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[appStoreVersionExperimentTreatments]", value: parameters.limit[.appStoreVersionExperimentTreatments].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppStoreVersionExperiments
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppStoreVersionExperimentsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(include: [Include]? = nil) {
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

        public struct FilterState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
            public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
            public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
            public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
            public static var accepted: Self { Self(rawValue: "ACCEPTED") }
            public static var approved: Self { Self(rawValue: "APPROVED") }
            public static var rejected: Self { Self(rawValue: "REJECTED") }
            public static var completed: Self { Self(rawValue: "COMPLETED") }
            public static var stopped: Self { Self(rawValue: "STOPPED") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreVersionExperiments: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var trafficProportion: Self { Self(rawValue: "trafficProportion") }
            public static var state: Self { Self(rawValue: "state") }
            public static var reviewRequired: Self { Self(rawValue: "reviewRequired") }
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var endDate: Self { Self(rawValue: "endDate") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var appStoreVersionExperimentTreatments: Self { Self(rawValue: "appStoreVersionExperimentTreatments") }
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

        public struct FieldsAppStoreVersionExperimentTreatments: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var appIcon: Self { Self(rawValue: "appIcon") }
            public static var appIconName: Self { Self(rawValue: "appIconName") }
            public static var promotedDate: Self { Self(rawValue: "promotedDate") }
            public static var appStoreVersionExperiment: Self { Self(rawValue: "appStoreVersionExperiment") }
            public static var appStoreVersionExperimentV2: Self { Self(rawValue: "appStoreVersionExperimentV2") }
            public static var appStoreVersionExperimentTreatmentLocalizations: Self { Self(rawValue: "appStoreVersionExperimentTreatmentLocalizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var appStoreVersionExperimentTreatments: Self { Self(rawValue: "appStoreVersionExperimentTreatments") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.Filter, [AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.FilterState]?> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperiments
    public static var appStoreVersionExperiments: RelationKey<AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.Fields, [AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.FieldsAppStoreVersionExperiments]?> {
        .init(Relation(key: "fields[appStoreVersionExperiments]"))
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersions
    public static var appStoreVersions: RelationKey<AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.Fields, [AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.FieldsAppStoreVersions]?> {
        .init(Relation(key: "fields[appStoreVersions]"))
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperimentTreatments
    public static var appStoreVersionExperimentTreatments: RelationKey<AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.Fields, [AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.FieldsAppStoreVersionExperimentTreatments]?> {
        .init(Relation(key: "fields[appStoreVersionExperimentTreatments]"))
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related appStoreVersionExperimentTreatments returned (when they are included)
    public static var appStoreVersionExperimentTreatments: RelationKey<AppStoreVersionsAppStoreVersionExperimentsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appStoreVersionExperimentTreatments]"))
    }
}
