import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetMemberLocalizationsGetCollection: Endpoint {
    public typealias Response = GameCenterLeaderboardSetMemberLocalizationsResponse

    public var path: String {
        return "/v1/gameCenterLeaderboardSetMemberLocalizations"
    }

    public var parameters: Parameters

    public init(parameters: Parameters) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[gameCenterLeaderboardSet]", value: parameters.filter[.gameCenterLeaderboardSet].joined(separator: ",")),
            URLQueryItem(name: "filter[gameCenterLeaderboard]", value: parameters.filter[.gameCenterLeaderboard].joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardSetMemberLocalizations]", value: parameters.fields[.gameCenterLeaderboardSetMemberLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardSets]", value: parameters.fields[.gameCenterLeaderboardSets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboards]", value: parameters.fields[.gameCenterLeaderboards]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of GameCenterLeaderboardSetMemberLocalizations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterLeaderboardSetMemberLocalizationsResponse.self, from: data)
        case 400, 401, 403, 429:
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

        public struct FieldsGameCenterLeaderboardSetMemberLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var gameCenterLeaderboardSet: Self { Self(rawValue: "gameCenterLeaderboardSet") }
            public static var gameCenterLeaderboard: Self { Self(rawValue: "gameCenterLeaderboard") }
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
            public static var groupLeaderboardSet: Self { Self(rawValue: "groupLeaderboardSet") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var gameCenterLeaderboards: Self { Self(rawValue: "gameCenterLeaderboards") }
            public static var releases: Self { Self(rawValue: "releases") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterLeaderboards: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var defaultFormatter: Self { Self(rawValue: "defaultFormatter") }
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var submissionType: Self { Self(rawValue: "submissionType") }
            public static var scoreSortType: Self { Self(rawValue: "scoreSortType") }
            public static var scoreRangeStart: Self { Self(rawValue: "scoreRangeStart") }
            public static var scoreRangeEnd: Self { Self(rawValue: "scoreRangeEnd") }
            public static var recurrenceStartDate: Self { Self(rawValue: "recurrenceStartDate") }
            public static var recurrenceDuration: Self { Self(rawValue: "recurrenceDuration") }
            public static var recurrenceRule: Self { Self(rawValue: "recurrenceRule") }
            public static var archived: Self { Self(rawValue: "archived") }
            public static var activityProperties: Self { Self(rawValue: "activityProperties") }
            public static var visibility: Self { Self(rawValue: "visibility") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var groupLeaderboard: Self { Self(rawValue: "groupLeaderboard") }
            public static var gameCenterLeaderboardSets: Self { Self(rawValue: "gameCenterLeaderboardSets") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var releases: Self { Self(rawValue: "releases") }
            public static var activity: Self { Self(rawValue: "activity") }
            public static var challenge: Self { Self(rawValue: "challenge") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var gameCenterLeaderboardSet: Self { Self(rawValue: "gameCenterLeaderboardSet") }
            public static var gameCenterLeaderboard: Self { Self(rawValue: "gameCenterLeaderboard") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.Filter {
    /// filter by id(s) of related 'gameCenterLeaderboardSet'
    public static var gameCenterLeaderboardSet: RelationKey<GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.Filter, [String]> {
        .init(Relation(key: "filter[gameCenterLeaderboardSet]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.Filter {
    /// filter by id(s) of related 'gameCenterLeaderboard'
    public static var gameCenterLeaderboard: RelationKey<GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.Filter, [String]> {
        .init(Relation(key: "filter[gameCenterLeaderboard]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSetMemberLocalizations
    public static var gameCenterLeaderboardSetMemberLocalizations: RelationKey<GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.Fields, [GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.FieldsGameCenterLeaderboardSetMemberLocalizations]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSetMemberLocalizations]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSets
    public static var gameCenterLeaderboardSets: RelationKey<GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.Fields, [GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.FieldsGameCenterLeaderboardSets]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSets]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboards
    public static var gameCenterLeaderboards: RelationKey<GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.Fields, [GameCenterLeaderboardSetMemberLocalizationsGetCollection.Parameters.FieldsGameCenterLeaderboards]?> {
        .init(Relation(key: "fields[gameCenterLeaderboards]"))
    }
}
