import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BuildsAppEncryptionDeclarationGetToOneRelated: Endpoint {
    public typealias Response = AppEncryptionDeclarationWithoutIncludesResponse

    public var path: String {
        return "/v1/builds/\(id)/appEncryptionDeclaration"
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
            URLQueryItem(name: "fields[appEncryptionDeclarations]", value: parameters.fields[.appEncryptionDeclarations]?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AppEncryptionDeclaration with get
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppEncryptionDeclarationWithoutIncludesResponse.self, from: data)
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

        public struct FieldsAppEncryptionDeclarations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appDescription: Self { Self(rawValue: "appDescription") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var usesEncryption: Self { Self(rawValue: "usesEncryption") }
            public static var exempt: Self { Self(rawValue: "exempt") }
            public static var containsProprietaryCryptography: Self { Self(rawValue: "containsProprietaryCryptography") }
            public static var containsThirdPartyCryptography: Self { Self(rawValue: "containsThirdPartyCryptography") }
            public static var availableOnFrenchStore: Self { Self(rawValue: "availableOnFrenchStore") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var uploadedDate: Self { Self(rawValue: "uploadedDate") }
            public static var documentUrl: Self { Self(rawValue: "documentUrl") }
            public static var documentName: Self { Self(rawValue: "documentName") }
            public static var documentType: Self { Self(rawValue: "documentType") }
            public static var appEncryptionDeclarationState: Self { Self(rawValue: "appEncryptionDeclarationState") }
            public static var codeValue: Self { Self(rawValue: "codeValue") }
            public static var app: Self { Self(rawValue: "app") }
            public static var builds: Self { Self(rawValue: "builds") }
            public static var appEncryptionDeclarationDocument: Self { Self(rawValue: "appEncryptionDeclarationDocument") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == BuildsAppEncryptionDeclarationGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appEncryptionDeclarations
    public static var appEncryptionDeclarations: RelationKey<BuildsAppEncryptionDeclarationGetToOneRelated.Parameters.Fields, [BuildsAppEncryptionDeclarationGetToOneRelated.Parameters.FieldsAppEncryptionDeclarations]?> {
        .init(Relation(key: "fields[appEncryptionDeclarations]"))
    }
}
