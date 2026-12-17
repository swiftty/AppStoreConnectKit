import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingQueuesGetInstance: Endpoint {
    public typealias Response = GameCenterMatchmakingQueueResponse

    public var path: String {
        return "/v1/gameCenterMatchmakingQueues/\(id)"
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
            URLQueryItem(name: "fields[gameCenterMatchmakingQueues]", value: parameters.fields[.gameCenterMatchmakingQueues]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterMatchmakingRuleSets]", value: parameters.fields[.gameCenterMatchmakingRuleSets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single GameCenterMatchmakingQueue
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterMatchmakingQueueResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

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

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var ruleSet: Self { Self(rawValue: "ruleSet") }
            public static var experimentRuleSet: Self { Self(rawValue: "experimentRuleSet") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterMatchmakingQueuesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterMatchmakingQueues
    public static var gameCenterMatchmakingQueues: RelationKey<GameCenterMatchmakingQueuesGetInstance.Parameters.Fields, [GameCenterMatchmakingQueuesGetInstance.Parameters.FieldsGameCenterMatchmakingQueues]?> {
        .init(Relation(key: "fields[gameCenterMatchmakingQueues]"))
    }
}

extension RelationKey where Group == GameCenterMatchmakingQueuesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterMatchmakingRuleSets
    public static var gameCenterMatchmakingRuleSets: RelationKey<GameCenterMatchmakingQueuesGetInstance.Parameters.Fields, [GameCenterMatchmakingQueuesGetInstance.Parameters.FieldsGameCenterMatchmakingRuleSets]?> {
        .init(Relation(key: "fields[gameCenterMatchmakingRuleSets]"))
    }
}
