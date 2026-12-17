import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppStoreVersionExperimentsV2AppStoreVersionExperimentTreatmentsGetToManyRelated: Endpoint {
    public typealias Response = AppStoreVersionExperimentTreatmentsResponse

    public var path: String {
        return "/v2/appStoreVersionExperiments/\(id)/appStoreVersionExperimentTreatments"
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
            URLQueryItem(name: "fields[appStoreVersionExperimentTreatments]", value: parameters.fields[.appStoreVersionExperimentTreatments]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionExperiments]", value: parameters.fields[.appStoreVersionExperiments]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionExperimentTreatmentLocalizations]", value: parameters.fields[.appStoreVersionExperimentTreatmentLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[appStoreVersionExperimentTreatmentLocalizations]", value: parameters.limit[.appStoreVersionExperimentTreatmentLocalizations].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppStoreVersionExperimentTreatments
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppStoreVersionExperimentTreatmentsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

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

        public struct FieldsAppStoreVersionExperiments: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var trafficProportion: Self { Self(rawValue: "trafficProportion") }
            public static var state: Self { Self(rawValue: "state") }
            public static var reviewRequired: Self { Self(rawValue: "reviewRequired") }
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var endDate: Self { Self(rawValue: "endDate") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var appStoreVersionExperimentTreatments: Self { Self(rawValue: "appStoreVersionExperimentTreatments") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var app: Self { Self(rawValue: "app") }
            public static var latestControlVersion: Self { Self(rawValue: "latestControlVersion") }
            public static var controlVersions: Self { Self(rawValue: "controlVersions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreVersionExperimentTreatmentLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var appStoreVersionExperimentTreatment: Self { Self(rawValue: "appStoreVersionExperimentTreatment") }
            public static var appScreenshotSets: Self { Self(rawValue: "appScreenshotSets") }
            public static var appPreviewSets: Self { Self(rawValue: "appPreviewSets") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appStoreVersionExperiment: Self { Self(rawValue: "appStoreVersionExperiment") }
            public static var appStoreVersionExperimentV2: Self { Self(rawValue: "appStoreVersionExperimentV2") }
            public static var appStoreVersionExperimentTreatmentLocalizations: Self { Self(rawValue: "appStoreVersionExperimentTreatmentLocalizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppStoreVersionExperimentsV2AppStoreVersionExperimentTreatmentsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperimentTreatments
    public static var appStoreVersionExperimentTreatments: RelationKey<AppStoreVersionExperimentsV2AppStoreVersionExperimentTreatmentsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentsV2AppStoreVersionExperimentTreatmentsGetToManyRelated.Parameters.FieldsAppStoreVersionExperimentTreatments]?> {
        .init(Relation(key: "fields[appStoreVersionExperimentTreatments]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentsV2AppStoreVersionExperimentTreatmentsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperiments
    public static var appStoreVersionExperiments: RelationKey<AppStoreVersionExperimentsV2AppStoreVersionExperimentTreatmentsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentsV2AppStoreVersionExperimentTreatmentsGetToManyRelated.Parameters.FieldsAppStoreVersionExperiments]?> {
        .init(Relation(key: "fields[appStoreVersionExperiments]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentsV2AppStoreVersionExperimentTreatmentsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperimentTreatmentLocalizations
    public static var appStoreVersionExperimentTreatmentLocalizations: RelationKey<AppStoreVersionExperimentsV2AppStoreVersionExperimentTreatmentsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentsV2AppStoreVersionExperimentTreatmentsGetToManyRelated.Parameters.FieldsAppStoreVersionExperimentTreatmentLocalizations]?> {
        .init(Relation(key: "fields[appStoreVersionExperimentTreatmentLocalizations]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentsV2AppStoreVersionExperimentTreatmentsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related appStoreVersionExperimentTreatmentLocalizations returned (when they are included)
    public static var appStoreVersionExperimentTreatmentLocalizations: RelationKey<AppStoreVersionExperimentsV2AppStoreVersionExperimentTreatmentsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appStoreVersionExperimentTreatmentLocalizations]"))
    }
}
