import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppClipDefaultExperiencesAppClipDefaultExperienceLocalizationsGetToManyRelated: Endpoint {
    public typealias Response = AppClipDefaultExperienceLocalizationsResponse

    public var path: String {
        return "/v1/appClipDefaultExperiences/\(id)/appClipDefaultExperienceLocalizations"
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
            URLQueryItem(name: "fields[appClipDefaultExperienceLocalizations]", value: parameters.fields[.appClipDefaultExperienceLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appClipDefaultExperiences]", value: parameters.fields[.appClipDefaultExperiences]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appClipHeaderImages]", value: parameters.fields[.appClipHeaderImages]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of AppClipDefaultExperienceLocalizations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppClipDefaultExperienceLocalizationsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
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

        public struct FieldsAppClipHeaderImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var appClipDefaultExperienceLocalization: Self { Self(rawValue: "appClipDefaultExperienceLocalization") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appClipDefaultExperience: Self { Self(rawValue: "appClipDefaultExperience") }
            public static var appClipHeaderImage: Self { Self(rawValue: "appClipHeaderImage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppClipDefaultExperiencesAppClipDefaultExperienceLocalizationsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'locale'
    public static var locale: RelationKey<AppClipDefaultExperiencesAppClipDefaultExperienceLocalizationsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[locale]"))
    }
}

extension RelationKey where Group == AppClipDefaultExperiencesAppClipDefaultExperienceLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appClipDefaultExperienceLocalizations
    public static var appClipDefaultExperienceLocalizations: RelationKey<AppClipDefaultExperiencesAppClipDefaultExperienceLocalizationsGetToManyRelated.Parameters.Fields, [AppClipDefaultExperiencesAppClipDefaultExperienceLocalizationsGetToManyRelated.Parameters.FieldsAppClipDefaultExperienceLocalizations]?> {
        .init(Relation(key: "fields[appClipDefaultExperienceLocalizations]"))
    }
}

extension RelationKey where Group == AppClipDefaultExperiencesAppClipDefaultExperienceLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appClipDefaultExperiences
    public static var appClipDefaultExperiences: RelationKey<AppClipDefaultExperiencesAppClipDefaultExperienceLocalizationsGetToManyRelated.Parameters.Fields, [AppClipDefaultExperiencesAppClipDefaultExperienceLocalizationsGetToManyRelated.Parameters.FieldsAppClipDefaultExperiences]?> {
        .init(Relation(key: "fields[appClipDefaultExperiences]"))
    }
}

extension RelationKey where Group == AppClipDefaultExperiencesAppClipDefaultExperienceLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appClipHeaderImages
    public static var appClipHeaderImages: RelationKey<AppClipDefaultExperiencesAppClipDefaultExperienceLocalizationsGetToManyRelated.Parameters.Fields, [AppClipDefaultExperiencesAppClipDefaultExperienceLocalizationsGetToManyRelated.Parameters.FieldsAppClipHeaderImages]?> {
        .init(Relation(key: "fields[appClipHeaderImages]"))
    }
}
