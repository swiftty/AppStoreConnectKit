import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AccessibilityDeclarationsGetInstance: Endpoint {
    public typealias Response = AccessibilityDeclarationResponse

    public var path: String {
        return "/v1/accessibilityDeclarations/\(id)"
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
            URLQueryItem(name: "fields[accessibilityDeclarations]", value: parameters.fields[.accessibilityDeclarations]?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AccessibilityDeclaration
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AccessibilityDeclarationResponse.self, from: data)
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

extension RelationKey where Group == AccessibilityDeclarationsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type accessibilityDeclarations
    public static var accessibilityDeclarations: RelationKey<AccessibilityDeclarationsGetInstance.Parameters.Fields, [AccessibilityDeclarationsGetInstance.Parameters.FieldsAccessibilityDeclarations]?> {
        .init(Relation(key: "fields[accessibilityDeclarations]"))
    }
}
