import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetsV2VersionsGetToManyRelated: Endpoint {
    public typealias Response = GameCenterLeaderboardSetVersionsV2Response

    public var path: String {
        return "/v2/gameCenterLeaderboardSets/\(id)/versions"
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
            URLQueryItem(name: "fields[gameCenterLeaderboardSetVersions]", value: parameters.fields[.gameCenterLeaderboardSetVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardSets]", value: parameters.fields[.gameCenterLeaderboardSets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardSetLocalizations]", value: parameters.fields[.gameCenterLeaderboardSetLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[localizations]", value: parameters.limit[.localizations].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of GameCenterLeaderboardSetVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterLeaderboardSetVersionsV2Response.self, from: data)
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

        public struct FieldsGameCenterLeaderboardSetVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var leaderboardSet: Self { Self(rawValue: "leaderboardSet") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterLeaderboardSets: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var gameCenterLeaderboards: Self { Self(rawValue: "gameCenterLeaderboards") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterLeaderboardSetLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var name: Self { Self(rawValue: "name") }
            public static var version: Self { Self(rawValue: "version") }
            public static var image: Self { Self(rawValue: "image") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var leaderboardSet: Self { Self(rawValue: "leaderboardSet") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetsV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSetVersions
    public static var gameCenterLeaderboardSetVersions: RelationKey<GameCenterLeaderboardSetsV2VersionsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardSetsV2VersionsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardSetVersions]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSetVersions]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetsV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSets
    public static var gameCenterLeaderboardSets: RelationKey<GameCenterLeaderboardSetsV2VersionsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardSetsV2VersionsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardSets]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSets]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetsV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSetLocalizations
    public static var gameCenterLeaderboardSetLocalizations: RelationKey<GameCenterLeaderboardSetsV2VersionsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardSetsV2VersionsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardSetLocalizations]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSetLocalizations]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetsV2VersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related localizations returned (when they are included)
    public static var localizations: RelationKey<GameCenterLeaderboardSetsV2VersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[localizations]"))
    }
}
