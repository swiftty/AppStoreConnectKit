import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterChallengesVersionsGetToManyRelated: Endpoint {
    public typealias Response = GameCenterChallengeVersionsResponse

    public var path: String {
        return "/v1/gameCenterChallenges/\(id)/versions"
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
            URLQueryItem(name: "fields[gameCenterChallengeVersions]", value: parameters.fields[.gameCenterChallengeVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterChallenges]", value: parameters.fields[.gameCenterChallenges]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterChallengeLocalizations]", value: parameters.fields[.gameCenterChallengeLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterChallengeVersionReleases]", value: parameters.fields[.gameCenterChallengeVersionReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterChallengeImages]", value: parameters.fields[.gameCenterChallengeImages]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of GameCenterChallengeVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterChallengeVersionsResponse.self, from: data)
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

        public struct FieldsGameCenterChallenges: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var archived: Self { Self(rawValue: "archived") }
            public static var challengeType: Self { Self(rawValue: "challengeType") }
            public static var repeatable: Self { Self(rawValue: "repeatable") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var versions: Self { Self(rawValue: "versions") }
            public static var leaderboard: Self { Self(rawValue: "leaderboard") }
            public static var leaderboardV2: Self { Self(rawValue: "leaderboardV2") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

        public enum FieldsGameCenterChallengeVersionReleases: String, Hashable, Codable, Sendable {
            case version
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
    }
}

extension RelationKey where Group == GameCenterChallengesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterChallengeVersions
    public static var gameCenterChallengeVersions: RelationKey<GameCenterChallengesVersionsGetToManyRelated.Parameters.Fields, [GameCenterChallengesVersionsGetToManyRelated.Parameters.FieldsGameCenterChallengeVersions]?> {
        .init(Relation(key: "fields[gameCenterChallengeVersions]"))
    }
}

extension RelationKey where Group == GameCenterChallengesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterChallenges
    public static var gameCenterChallenges: RelationKey<GameCenterChallengesVersionsGetToManyRelated.Parameters.Fields, [GameCenterChallengesVersionsGetToManyRelated.Parameters.FieldsGameCenterChallenges]?> {
        .init(Relation(key: "fields[gameCenterChallenges]"))
    }
}

extension RelationKey where Group == GameCenterChallengesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterChallengeLocalizations
    public static var gameCenterChallengeLocalizations: RelationKey<GameCenterChallengesVersionsGetToManyRelated.Parameters.Fields, [GameCenterChallengesVersionsGetToManyRelated.Parameters.FieldsGameCenterChallengeLocalizations]?> {
        .init(Relation(key: "fields[gameCenterChallengeLocalizations]"))
    }
}

extension RelationKey where Group == GameCenterChallengesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterChallengeVersionReleases
    public static var gameCenterChallengeVersionReleases: RelationKey<GameCenterChallengesVersionsGetToManyRelated.Parameters.Fields, [GameCenterChallengesVersionsGetToManyRelated.Parameters.FieldsGameCenterChallengeVersionReleases]?> {
        .init(Relation(key: "fields[gameCenterChallengeVersionReleases]"))
    }
}

extension RelationKey where Group == GameCenterChallengesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterChallengeImages
    public static var gameCenterChallengeImages: RelationKey<GameCenterChallengesVersionsGetToManyRelated.Parameters.Fields, [GameCenterChallengesVersionsGetToManyRelated.Parameters.FieldsGameCenterChallengeImages]?> {
        .init(Relation(key: "fields[gameCenterChallengeImages]"))
    }
}

extension RelationKey where Group == GameCenterChallengesVersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related localizations returned (when they are included)
    public static var localizations: RelationKey<GameCenterChallengesVersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[localizations]"))
    }
}

extension RelationKey where Group == GameCenterChallengesVersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related releases returned (when they are included)
    public static var releases: RelationKey<GameCenterChallengesVersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[releases]"))
    }
}
