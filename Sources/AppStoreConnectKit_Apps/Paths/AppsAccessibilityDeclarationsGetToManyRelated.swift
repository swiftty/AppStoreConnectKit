import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppsAccessibilityDeclarationsGetToManyRelated: Endpoint {
    public typealias Response = AccessibilityDeclarationsResponse

    public var path: String {
        return "/v1/apps/\(id)/accessibilityDeclarations"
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
            URLQueryItem(name: "filter[deviceFamily]", value: parameters.filter[.deviceFamily]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[state]", value: parameters.filter[.state]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[accessibilityDeclarations]", value: parameters.fields[.accessibilityDeclarations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AccessibilityDeclarations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AccessibilityDeclarationsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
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

        public init(limit: Int? = nil) {
            self.limit = limit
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

        public struct FilterDeviceFamily: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var iphone: Self { Self(rawValue: "IPHONE") }
            public static var ipad: Self { Self(rawValue: "IPAD") }
            public static var appleTv: Self { Self(rawValue: "APPLE_TV") }
            public static var appleWatch: Self { Self(rawValue: "APPLE_WATCH") }
            public static var mac: Self { Self(rawValue: "MAC") }
            public static var vision: Self { Self(rawValue: "VISION") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var draft: Self { Self(rawValue: "DRAFT") }
            public static var published: Self { Self(rawValue: "PUBLISHED") }
            public static var replaced: Self { Self(rawValue: "REPLACED") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAccessibilityDeclarations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var deviceFamily: Self { Self(rawValue: "deviceFamily") }
            public static var state: Self { Self(rawValue: "state") }
            public static var supportsAudioDescriptions: Self { Self(rawValue: "supportsAudioDescriptions") }
            public static var supportsCaptions: Self { Self(rawValue: "supportsCaptions") }
            public static var supportsDarkInterface: Self { Self(rawValue: "supportsDarkInterface") }
            public static var supportsDifferentiateWithoutColorAlone: Self { Self(rawValue: "supportsDifferentiateWithoutColorAlone") }
            public static var supportsLargerText: Self { Self(rawValue: "supportsLargerText") }
            public static var supportsReducedMotion: Self { Self(rawValue: "supportsReducedMotion") }
            public static var supportsSufficientContrast: Self { Self(rawValue: "supportsSufficientContrast") }
            public static var supportsVoiceControl: Self { Self(rawValue: "supportsVoiceControl") }
            public static var supportsVoiceover: Self { Self(rawValue: "supportsVoiceover") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppsAccessibilityDeclarationsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'deviceFamily'
    public static var deviceFamily: RelationKey<AppsAccessibilityDeclarationsGetToManyRelated.Parameters.Filter, [AppsAccessibilityDeclarationsGetToManyRelated.Parameters.FilterDeviceFamily]?> {
        .init(Relation(key: "filter[deviceFamily]"))
    }
}

extension RelationKey where Group == AppsAccessibilityDeclarationsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<AppsAccessibilityDeclarationsGetToManyRelated.Parameters.Filter, [AppsAccessibilityDeclarationsGetToManyRelated.Parameters.FilterState]?> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == AppsAccessibilityDeclarationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type accessibilityDeclarations
    public static var accessibilityDeclarations: RelationKey<AppsAccessibilityDeclarationsGetToManyRelated.Parameters.Fields, [AppsAccessibilityDeclarationsGetToManyRelated.Parameters.FieldsAccessibilityDeclarations]?> {
        .init(Relation(key: "fields[accessibilityDeclarations]"))
    }
}
