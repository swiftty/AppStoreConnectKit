import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingRuleSetsGetCollection: Endpoint {
    public typealias Response = GameCenterMatchmakingRuleSetsResponse

    public var path: String {
        return "/v1/gameCenterMatchmakingRuleSets"
    }

    public var parameters: Parameters = Parameters()

    public init(parameters: Parameters = Parameters()) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "fields[gameCenterMatchmakingRuleSets]", value: parameters.fields[.gameCenterMatchmakingRuleSets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterMatchmakingTeams]", value: parameters.fields[.gameCenterMatchmakingTeams]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterMatchmakingRules]", value: parameters.fields[.gameCenterMatchmakingRules]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterMatchmakingQueues]", value: parameters.fields[.gameCenterMatchmakingQueues]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[matchmakingQueues]", value: parameters.limit[.matchmakingQueues].map { String($0) }),
            URLQueryItem(name: "limit[rules]", value: parameters.limit[.rules].map { String($0) }),
            URLQueryItem(name: "limit[teams]", value: parameters.limit[.teams].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of GameCenterMatchmakingRuleSets
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterMatchmakingRuleSetsResponse.self, from: data)
        case 400, 401, 403, 429:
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

        public struct FieldsGameCenterMatchmakingRuleSets: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var ruleLanguageVersion: Self { Self(rawValue: "ruleLanguageVersion") }
            public static var minPlayers: Self { Self(rawValue: "minPlayers") }
            public static var maxPlayers: Self { Self(rawValue: "maxPlayers") }
            public static var teams: Self { Self(rawValue: "teams") }
            public static var rules: Self { Self(rawValue: "rules") }
            public static var matchmakingQueues: Self { Self(rawValue: "matchmakingQueues") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterMatchmakingTeams: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var minPlayers: Self { Self(rawValue: "minPlayers") }
            public static var maxPlayers: Self { Self(rawValue: "maxPlayers") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterMatchmakingRules: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var description: Self { Self(rawValue: "description") }
            public static var type: Self { Self(rawValue: "type") }
            public static var expression: Self { Self(rawValue: "expression") }
            public static var weight: Self { Self(rawValue: "weight") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterMatchmakingQueues: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var classicMatchmakingBundleIds: Self { Self(rawValue: "classicMatchmakingBundleIds") }
            public static var ruleSet: Self { Self(rawValue: "ruleSet") }
            public static var experimentRuleSet: Self { Self(rawValue: "experimentRuleSet") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var teams: Self { Self(rawValue: "teams") }
            public static var rules: Self { Self(rawValue: "rules") }
            public static var matchmakingQueues: Self { Self(rawValue: "matchmakingQueues") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterMatchmakingRuleSetsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterMatchmakingRuleSets
    public static var gameCenterMatchmakingRuleSets: RelationKey<GameCenterMatchmakingRuleSetsGetCollection.Parameters.Fields, [GameCenterMatchmakingRuleSetsGetCollection.Parameters.FieldsGameCenterMatchmakingRuleSets]?> {
        .init(Relation(key: "fields[gameCenterMatchmakingRuleSets]"))
    }
}

extension RelationKey where Group == GameCenterMatchmakingRuleSetsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterMatchmakingTeams
    public static var gameCenterMatchmakingTeams: RelationKey<GameCenterMatchmakingRuleSetsGetCollection.Parameters.Fields, [GameCenterMatchmakingRuleSetsGetCollection.Parameters.FieldsGameCenterMatchmakingTeams]?> {
        .init(Relation(key: "fields[gameCenterMatchmakingTeams]"))
    }
}

extension RelationKey where Group == GameCenterMatchmakingRuleSetsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterMatchmakingRules
    public static var gameCenterMatchmakingRules: RelationKey<GameCenterMatchmakingRuleSetsGetCollection.Parameters.Fields, [GameCenterMatchmakingRuleSetsGetCollection.Parameters.FieldsGameCenterMatchmakingRules]?> {
        .init(Relation(key: "fields[gameCenterMatchmakingRules]"))
    }
}

extension RelationKey where Group == GameCenterMatchmakingRuleSetsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterMatchmakingQueues
    public static var gameCenterMatchmakingQueues: RelationKey<GameCenterMatchmakingRuleSetsGetCollection.Parameters.Fields, [GameCenterMatchmakingRuleSetsGetCollection.Parameters.FieldsGameCenterMatchmakingQueues]?> {
        .init(Relation(key: "fields[gameCenterMatchmakingQueues]"))
    }
}

extension RelationKey where Group == GameCenterMatchmakingRuleSetsGetCollection.Parameters.LimitValue {
    /// maximum number of related matchmakingQueues returned (when they are included)
    public static var matchmakingQueues: RelationKey<GameCenterMatchmakingRuleSetsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[matchmakingQueues]"))
    }
}

extension RelationKey where Group == GameCenterMatchmakingRuleSetsGetCollection.Parameters.LimitValue {
    /// maximum number of related rules returned (when they are included)
    public static var rules: RelationKey<GameCenterMatchmakingRuleSetsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[rules]"))
    }
}

extension RelationKey where Group == GameCenterMatchmakingRuleSetsGetCollection.Parameters.LimitValue {
    /// maximum number of related teams returned (when they are included)
    public static var teams: RelationKey<GameCenterMatchmakingRuleSetsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[teams]"))
    }
}
