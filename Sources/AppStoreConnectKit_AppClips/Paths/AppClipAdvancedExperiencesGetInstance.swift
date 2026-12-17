import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppClipAdvancedExperiencesGetInstance: Endpoint {
    public typealias Response = AppClipAdvancedExperienceResponse

    public var path: String {
        return "/v1/appClipAdvancedExperiences/\(id)"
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
            URLQueryItem(name: "fields[appClipAdvancedExperiences]", value: parameters.fields[.appClipAdvancedExperiences]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appClips]", value: parameters.fields[.appClips]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appClipAdvancedExperienceImages]", value: parameters.fields[.appClipAdvancedExperienceImages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appClipAdvancedExperienceLocalizations]", value: parameters.fields[.appClipAdvancedExperienceLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[localizations]", value: parameters.limit[.localizations].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AppClipAdvancedExperience
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppClipAdvancedExperienceResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public var limit: Limit = Limit()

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

        public struct Limit: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Limit, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsAppClipAdvancedExperiences: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var link: Self { Self(rawValue: "link") }
            public static var version: Self { Self(rawValue: "version") }
            public static var status: Self { Self(rawValue: "status") }
            public static var action: Self { Self(rawValue: "action") }
            public static var isPoweredBy: Self { Self(rawValue: "isPoweredBy") }
            public static var place: Self { Self(rawValue: "place") }
            public static var placeStatus: Self { Self(rawValue: "placeStatus") }
            public static var businessCategory: Self { Self(rawValue: "businessCategory") }
            public static var defaultLanguage: Self { Self(rawValue: "defaultLanguage") }
            public static var appClip: Self { Self(rawValue: "appClip") }
            public static var headerImage: Self { Self(rawValue: "headerImage") }
            public static var localizations: Self { Self(rawValue: "localizations") }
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

        public struct FieldsAppClipAdvancedExperienceImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppClipAdvancedExperienceLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var language: Self { Self(rawValue: "language") }
            public static var title: Self { Self(rawValue: "title") }
            public static var subtitle: Self { Self(rawValue: "subtitle") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appClip: Self { Self(rawValue: "appClip") }
            public static var headerImage: Self { Self(rawValue: "headerImage") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppClipAdvancedExperiencesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appClipAdvancedExperiences
    public static var appClipAdvancedExperiences: RelationKey<AppClipAdvancedExperiencesGetInstance.Parameters.Fields, [AppClipAdvancedExperiencesGetInstance.Parameters.FieldsAppClipAdvancedExperiences]?> {
        .init(Relation(key: "fields[appClipAdvancedExperiences]"))
    }
}

extension RelationKey where Group == AppClipAdvancedExperiencesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appClips
    public static var appClips: RelationKey<AppClipAdvancedExperiencesGetInstance.Parameters.Fields, [AppClipAdvancedExperiencesGetInstance.Parameters.FieldsAppClips]?> {
        .init(Relation(key: "fields[appClips]"))
    }
}

extension RelationKey where Group == AppClipAdvancedExperiencesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appClipAdvancedExperienceImages
    public static var appClipAdvancedExperienceImages: RelationKey<AppClipAdvancedExperiencesGetInstance.Parameters.Fields, [AppClipAdvancedExperiencesGetInstance.Parameters.FieldsAppClipAdvancedExperienceImages]?> {
        .init(Relation(key: "fields[appClipAdvancedExperienceImages]"))
    }
}

extension RelationKey where Group == AppClipAdvancedExperiencesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appClipAdvancedExperienceLocalizations
    public static var appClipAdvancedExperienceLocalizations: RelationKey<AppClipAdvancedExperiencesGetInstance.Parameters.Fields, [AppClipAdvancedExperiencesGetInstance.Parameters.FieldsAppClipAdvancedExperienceLocalizations]?> {
        .init(Relation(key: "fields[appClipAdvancedExperienceLocalizations]"))
    }
}

extension RelationKey where Group == AppClipAdvancedExperiencesGetInstance.Parameters.Limit {
    /// maximum number of related localizations returned (when they are included)
    public static var localizations: RelationKey<AppClipAdvancedExperiencesGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[localizations]"))
    }
}
