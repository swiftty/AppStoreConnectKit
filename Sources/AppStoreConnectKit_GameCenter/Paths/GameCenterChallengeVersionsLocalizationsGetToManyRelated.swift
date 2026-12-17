import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterChallengeVersionsLocalizationsGetToManyRelated: Endpoint {
    public typealias Response = GameCenterChallengeLocalizationsResponse

    public var path: String {
        return "/v1/gameCenterChallengeVersions/\(id)/localizations"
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
            URLQueryItem(name: "fields[gameCenterChallengeLocalizations]", value: parameters.fields[.gameCenterChallengeLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterChallengeVersions]", value: parameters.fields[.gameCenterChallengeVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterChallengeImages]", value: parameters.fields[.gameCenterChallengeImages]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of GameCenterChallengeLocalizations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterChallengeLocalizationsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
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

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsGameCenterChallengeLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var name: Self { Self(rawValue: "name") }
            public static var description: Self { Self(rawValue: "description") }
            public static var version: Self { Self(rawValue: "version") }
            public static var image: Self { Self(rawValue: "image") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterChallengeVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var challenge: Self { Self(rawValue: "challenge") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var releases: Self { Self(rawValue: "releases") }
            public static var defaultImage: Self { Self(rawValue: "defaultImage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterChallengeImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var image: Self { Self(rawValue: "image") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterChallengeVersionsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterChallengeLocalizations
    public static var gameCenterChallengeLocalizations: RelationKey<GameCenterChallengeVersionsLocalizationsGetToManyRelated.Parameters.Fields, [GameCenterChallengeVersionsLocalizationsGetToManyRelated.Parameters.FieldsGameCenterChallengeLocalizations]?> {
        .init(Relation(key: "fields[gameCenterChallengeLocalizations]"))
    }
}

extension RelationKey where Group == GameCenterChallengeVersionsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterChallengeVersions
    public static var gameCenterChallengeVersions: RelationKey<GameCenterChallengeVersionsLocalizationsGetToManyRelated.Parameters.Fields, [GameCenterChallengeVersionsLocalizationsGetToManyRelated.Parameters.FieldsGameCenterChallengeVersions]?> {
        .init(Relation(key: "fields[gameCenterChallengeVersions]"))
    }
}

extension RelationKey where Group == GameCenterChallengeVersionsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterChallengeImages
    public static var gameCenterChallengeImages: RelationKey<GameCenterChallengeVersionsLocalizationsGetToManyRelated.Parameters.Fields, [GameCenterChallengeVersionsLocalizationsGetToManyRelated.Parameters.FieldsGameCenterChallengeImages]?> {
        .init(Relation(key: "fields[gameCenterChallengeImages]"))
    }
}
