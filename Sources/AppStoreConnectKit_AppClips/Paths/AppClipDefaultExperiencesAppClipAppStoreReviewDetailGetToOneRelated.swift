import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppClipDefaultExperiencesAppClipAppStoreReviewDetailGetToOneRelated: Endpoint {
    public typealias Response = AppClipAppStoreReviewDetailResponse

    public var path: String {
        return "/v1/appClipDefaultExperiences/\(id)/appClipAppStoreReviewDetail"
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
            URLQueryItem(name: "fields[appClipAppStoreReviewDetails]", value: parameters.fields[.appClipAppStoreReviewDetails]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appClipDefaultExperiences]", value: parameters.fields[.appClipDefaultExperiences]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AppClipAppStoreReviewDetail
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppClipAppStoreReviewDetailResponse.self, from: data)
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

        public struct FieldsAppClipAppStoreReviewDetails: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var invocationUrls: Self { Self(rawValue: "invocationUrls") }
            public static var appClipDefaultExperience: Self { Self(rawValue: "appClipDefaultExperience") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

        public enum Include: String, Hashable, Codable, Sendable {
            case appClipDefaultExperience
        }
    }
}

extension RelationKey where Group == AppClipDefaultExperiencesAppClipAppStoreReviewDetailGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appClipAppStoreReviewDetails
    public static var appClipAppStoreReviewDetails: RelationKey<AppClipDefaultExperiencesAppClipAppStoreReviewDetailGetToOneRelated.Parameters.Fields, [AppClipDefaultExperiencesAppClipAppStoreReviewDetailGetToOneRelated.Parameters.FieldsAppClipAppStoreReviewDetails]?> {
        .init(Relation(key: "fields[appClipAppStoreReviewDetails]"))
    }
}

extension RelationKey where Group == AppClipDefaultExperiencesAppClipAppStoreReviewDetailGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appClipDefaultExperiences
    public static var appClipDefaultExperiences: RelationKey<AppClipDefaultExperiencesAppClipAppStoreReviewDetailGetToOneRelated.Parameters.Fields, [AppClipDefaultExperiencesAppClipAppStoreReviewDetailGetToOneRelated.Parameters.FieldsAppClipDefaultExperiences]?> {
        .init(Relation(key: "fields[appClipDefaultExperiences]"))
    }
}
