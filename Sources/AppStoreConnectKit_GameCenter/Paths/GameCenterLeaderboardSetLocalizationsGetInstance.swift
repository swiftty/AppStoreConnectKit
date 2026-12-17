import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetLocalizationsGetInstance: Endpoint {
    public typealias Response = GameCenterLeaderboardSetLocalizationResponse

    public var path: String {
        return "/v1/gameCenterLeaderboardSetLocalizations/\(id)"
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
            URLQueryItem(name: "fields[gameCenterLeaderboardSetLocalizations]", value: parameters.fields[.gameCenterLeaderboardSetLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardSets]", value: parameters.fields[.gameCenterLeaderboardSets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardSetImages]", value: parameters.fields[.gameCenterLeaderboardSetImages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single GameCenterLeaderboardSetLocalization
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterLeaderboardSetLocalizationResponse.self, from: data)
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

        public struct FieldsGameCenterLeaderboardSetLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var name: Self { Self(rawValue: "name") }
            public static var gameCenterLeaderboardSet: Self { Self(rawValue: "gameCenterLeaderboardSet") }
            public static var gameCenterLeaderboardSetImage: Self { Self(rawValue: "gameCenterLeaderboardSetImage") }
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

        public struct FieldsGameCenterLeaderboardSetImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var gameCenterLeaderboardSetLocalization: Self { Self(rawValue: "gameCenterLeaderboardSetLocalization") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var gameCenterLeaderboardSet: Self { Self(rawValue: "gameCenterLeaderboardSet") }
            public static var gameCenterLeaderboardSetImage: Self { Self(rawValue: "gameCenterLeaderboardSetImage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetLocalizationsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSetLocalizations
    public static var gameCenterLeaderboardSetLocalizations: RelationKey<GameCenterLeaderboardSetLocalizationsGetInstance.Parameters.Fields, [GameCenterLeaderboardSetLocalizationsGetInstance.Parameters.FieldsGameCenterLeaderboardSetLocalizations]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSetLocalizations]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetLocalizationsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSets
    public static var gameCenterLeaderboardSets: RelationKey<GameCenterLeaderboardSetLocalizationsGetInstance.Parameters.Fields, [GameCenterLeaderboardSetLocalizationsGetInstance.Parameters.FieldsGameCenterLeaderboardSets]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSets]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetLocalizationsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSetImages
    public static var gameCenterLeaderboardSetImages: RelationKey<GameCenterLeaderboardSetLocalizationsGetInstance.Parameters.Fields, [GameCenterLeaderboardSetLocalizationsGetInstance.Parameters.FieldsGameCenterLeaderboardSetImages]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSetImages]"))
    }
}
