import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardsV2GameCenterScoreModerationsGetToManyRelated: Endpoint {
    public typealias Response = GameCenterScoreModerationsResponse

    public var path: String {
        return "/v2/gameCenterLeaderboards/\(id)/gameCenterScoreModerations"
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
            URLQueryItem(name: "exists[blocked]", value: parameters.exists[.blocked].map { String(describing: $0) }),
            URLQueryItem(name: "fields[gameCenterScoreModerations]", value: parameters.fields[.gameCenterScoreModerations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterDetailPlayers]", value: parameters.fields[.gameCenterDetailPlayers]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of GameCenterScoreModerations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterScoreModerationsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var exists: Exists = Exists()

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

        public struct FieldsGameCenterScoreModerations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var rank: Self { Self(rawValue: "rank") }
            public static var score: Self { Self(rawValue: "score") }
            public static var submittedDate: Self { Self(rawValue: "submittedDate") }
            public static var blocked: Self { Self(rawValue: "blocked") }
            public static var preReleased: Self { Self(rawValue: "preReleased") }
            public static var context: Self { Self(rawValue: "context") }
            public static var challengeIds: Self { Self(rawValue: "challengeIds") }
            public static var player: Self { Self(rawValue: "player") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterDetailPlayers: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var nickname: Self { Self(rawValue: "nickname") }
            public static var blocked: Self { Self(rawValue: "blocked") }
            public static var bundleId: Self { Self(rawValue: "bundleId") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case player
        }
    }
}

extension RelationKey where Group == GameCenterLeaderboardsV2GameCenterScoreModerationsGetToManyRelated.Parameters.Exists {
    /// filter by attribute 'blocked'
    public static var blocked: RelationKey<GameCenterLeaderboardsV2GameCenterScoreModerationsGetToManyRelated.Parameters.Exists, Bool?> {
        .init(Relation(key: "exists[blocked]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardsV2GameCenterScoreModerationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterScoreModerations
    public static var gameCenterScoreModerations: RelationKey<GameCenterLeaderboardsV2GameCenterScoreModerationsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardsV2GameCenterScoreModerationsGetToManyRelated.Parameters.FieldsGameCenterScoreModerations]?> {
        .init(Relation(key: "fields[gameCenterScoreModerations]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardsV2GameCenterScoreModerationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterDetailPlayers
    public static var gameCenterDetailPlayers: RelationKey<GameCenterLeaderboardsV2GameCenterScoreModerationsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardsV2GameCenterScoreModerationsGetToManyRelated.Parameters.FieldsGameCenterDetailPlayers]?> {
        .init(Relation(key: "fields[gameCenterDetailPlayers]"))
    }
}
