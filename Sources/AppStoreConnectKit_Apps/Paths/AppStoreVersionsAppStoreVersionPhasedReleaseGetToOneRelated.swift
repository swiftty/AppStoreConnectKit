import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppStoreVersionsAppStoreVersionPhasedReleaseGetToOneRelated: Endpoint {
    public typealias Response = AppStoreVersionPhasedReleaseWithoutIncludesResponse

    public var path: String {
        return "/v1/appStoreVersions/\(id)/appStoreVersionPhasedRelease"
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
            URLQueryItem(name: "fields[appStoreVersionPhasedReleases]", value: parameters.fields[.appStoreVersionPhasedReleases]?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AppStoreVersionPhasedRelease with get
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppStoreVersionPhasedReleaseWithoutIncludesResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public init() {}

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsAppStoreVersionPhasedReleases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var phasedReleaseState: Self { Self(rawValue: "phasedReleaseState") }
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var totalPauseDuration: Self { Self(rawValue: "totalPauseDuration") }
            public static var currentDayNumber: Self { Self(rawValue: "currentDayNumber") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppStoreVersionsAppStoreVersionPhasedReleaseGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionPhasedReleases
    public static var appStoreVersionPhasedReleases: RelationKey<AppStoreVersionsAppStoreVersionPhasedReleaseGetToOneRelated.Parameters.Fields, [AppStoreVersionsAppStoreVersionPhasedReleaseGetToOneRelated.Parameters.FieldsAppStoreVersionPhasedReleases]?> {
        .init(Relation(key: "fields[appStoreVersionPhasedReleases]"))
    }
}
