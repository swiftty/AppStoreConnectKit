import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardsLocalizationsGetToManyRelated: Endpoint {
    public typealias Response = GameCenterLeaderboardLocalizationsResponse

    public var path: String {
        return "/v1/gameCenterLeaderboards/\(id)/localizations"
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
            URLQueryItem(name: "fields[gameCenterLeaderboardLocalizations]", value: parameters.fields[.gameCenterLeaderboardLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboards]", value: parameters.fields[.gameCenterLeaderboards]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardImages]", value: parameters.fields[.gameCenterLeaderboardImages]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of GameCenterLeaderboardLocalizations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterLeaderboardLocalizationsResponse.self, from: data)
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

        public struct FieldsGameCenterLeaderboardLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var name: Self { Self(rawValue: "name") }
            public static var formatterOverride: Self { Self(rawValue: "formatterOverride") }
            public static var formatterSuffix: Self { Self(rawValue: "formatterSuffix") }
            public static var formatterSuffixSingular: Self { Self(rawValue: "formatterSuffixSingular") }
            public static var description: Self { Self(rawValue: "description") }
            public static var gameCenterLeaderboard: Self { Self(rawValue: "gameCenterLeaderboard") }
            public static var gameCenterLeaderboardImage: Self { Self(rawValue: "gameCenterLeaderboardImage") }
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

        public struct FieldsGameCenterLeaderboardImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var gameCenterLeaderboardLocalization: Self { Self(rawValue: "gameCenterLeaderboardLocalization") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var gameCenterLeaderboard: Self { Self(rawValue: "gameCenterLeaderboard") }
            public static var gameCenterLeaderboardImage: Self { Self(rawValue: "gameCenterLeaderboardImage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterLeaderboardsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardLocalizations
    public static var gameCenterLeaderboardLocalizations: RelationKey<GameCenterLeaderboardsLocalizationsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardsLocalizationsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardLocalizations]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardLocalizations]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboards
    public static var gameCenterLeaderboards: RelationKey<GameCenterLeaderboardsLocalizationsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardsLocalizationsGetToManyRelated.Parameters.FieldsGameCenterLeaderboards]?> {
        .init(Relation(key: "fields[gameCenterLeaderboards]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardImages
    public static var gameCenterLeaderboardImages: RelationKey<GameCenterLeaderboardsLocalizationsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardsLocalizationsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardImages]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardImages]"))
    }
}
