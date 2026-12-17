import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterActivitiesVersionsGetToManyRelated: Endpoint {
    public typealias Response = GameCenterActivityVersionsResponse

    public var path: String {
        return "/v1/gameCenterActivities/\(id)/versions"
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
            URLQueryItem(name: "fields[gameCenterActivityVersions]", value: parameters.fields[.gameCenterActivityVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterActivities]", value: parameters.fields[.gameCenterActivities]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterActivityLocalizations]", value: parameters.fields[.gameCenterActivityLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterActivityImages]", value: parameters.fields[.gameCenterActivityImages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterActivityVersionReleases]", value: parameters.fields[.gameCenterActivityVersionReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[localizations]", value: parameters.limit[.localizations].map { String($0) }),
            URLQueryItem(name: "limit[releases]", value: parameters.limit[.releases].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of GameCenterActivityVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterActivityVersionsResponse.self, from: data)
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

        public struct FieldsGameCenterActivityVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var fallbackUrl: Self { Self(rawValue: "fallbackUrl") }
            public static var activity: Self { Self(rawValue: "activity") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var defaultImage: Self { Self(rawValue: "defaultImage") }
            public static var releases: Self { Self(rawValue: "releases") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterActivities: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var playStyle: Self { Self(rawValue: "playStyle") }
            public static var minimumPlayersCount: Self { Self(rawValue: "minimumPlayersCount") }
            public static var maximumPlayersCount: Self { Self(rawValue: "maximumPlayersCount") }
            public static var supportsPartyCode: Self { Self(rawValue: "supportsPartyCode") }
            public static var archived: Self { Self(rawValue: "archived") }
            public static var properties: Self { Self(rawValue: "properties") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var achievements: Self { Self(rawValue: "achievements") }
            public static var achievementsV2: Self { Self(rawValue: "achievementsV2") }
            public static var leaderboards: Self { Self(rawValue: "leaderboards") }
            public static var leaderboardsV2: Self { Self(rawValue: "leaderboardsV2") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterActivityLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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

        public struct FieldsGameCenterActivityImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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

        public enum FieldsGameCenterActivityVersionReleases: String, Hashable, Codable, Sendable {
            case version
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var activity: Self { Self(rawValue: "activity") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var defaultImage: Self { Self(rawValue: "defaultImage") }
            public static var releases: Self { Self(rawValue: "releases") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterActivitiesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterActivityVersions
    public static var gameCenterActivityVersions: RelationKey<GameCenterActivitiesVersionsGetToManyRelated.Parameters.Fields, [GameCenterActivitiesVersionsGetToManyRelated.Parameters.FieldsGameCenterActivityVersions]?> {
        .init(Relation(key: "fields[gameCenterActivityVersions]"))
    }
}

extension RelationKey where Group == GameCenterActivitiesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterActivities
    public static var gameCenterActivities: RelationKey<GameCenterActivitiesVersionsGetToManyRelated.Parameters.Fields, [GameCenterActivitiesVersionsGetToManyRelated.Parameters.FieldsGameCenterActivities]?> {
        .init(Relation(key: "fields[gameCenterActivities]"))
    }
}

extension RelationKey where Group == GameCenterActivitiesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterActivityLocalizations
    public static var gameCenterActivityLocalizations: RelationKey<GameCenterActivitiesVersionsGetToManyRelated.Parameters.Fields, [GameCenterActivitiesVersionsGetToManyRelated.Parameters.FieldsGameCenterActivityLocalizations]?> {
        .init(Relation(key: "fields[gameCenterActivityLocalizations]"))
    }
}

extension RelationKey where Group == GameCenterActivitiesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterActivityImages
    public static var gameCenterActivityImages: RelationKey<GameCenterActivitiesVersionsGetToManyRelated.Parameters.Fields, [GameCenterActivitiesVersionsGetToManyRelated.Parameters.FieldsGameCenterActivityImages]?> {
        .init(Relation(key: "fields[gameCenterActivityImages]"))
    }
}

extension RelationKey where Group == GameCenterActivitiesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterActivityVersionReleases
    public static var gameCenterActivityVersionReleases: RelationKey<GameCenterActivitiesVersionsGetToManyRelated.Parameters.Fields, [GameCenterActivitiesVersionsGetToManyRelated.Parameters.FieldsGameCenterActivityVersionReleases]?> {
        .init(Relation(key: "fields[gameCenterActivityVersionReleases]"))
    }
}

extension RelationKey where Group == GameCenterActivitiesVersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related localizations returned (when they are included)
    public static var localizations: RelationKey<GameCenterActivitiesVersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[localizations]"))
    }
}

extension RelationKey where Group == GameCenterActivitiesVersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related releases returned (when they are included)
    public static var releases: RelationKey<GameCenterActivitiesVersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[releases]"))
    }
}
