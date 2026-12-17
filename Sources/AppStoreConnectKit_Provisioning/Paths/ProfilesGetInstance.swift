import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct ProfilesGetInstance: Endpoint {
    public typealias Response = ProfileResponse

    public var path: String {
        return "/v1/profiles/\(id)"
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
            URLQueryItem(name: "fields[profiles]", value: parameters.fields[.profiles]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[bundleIds]", value: parameters.fields[.bundleIds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[devices]", value: parameters.fields[.devices]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[certificates]", value: parameters.fields[.certificates]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[certificates]", value: parameters.limit[.certificates].map { String($0) }),
            URLQueryItem(name: "limit[devices]", value: parameters.limit[.devices].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single Profile
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(ProfileResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public var limit: Limit = Limit()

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

        public struct Limit: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Limit, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsProfiles: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var profileType: Self { Self(rawValue: "profileType") }
            public static var profileState: Self { Self(rawValue: "profileState") }
            public static var profileContent: Self { Self(rawValue: "profileContent") }
            public static var uuid: Self { Self(rawValue: "uuid") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var expirationDate: Self { Self(rawValue: "expirationDate") }
            public static var bundleId: Self { Self(rawValue: "bundleId") }
            public static var devices: Self { Self(rawValue: "devices") }
            public static var certificates: Self { Self(rawValue: "certificates") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBundleIds: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var identifier: Self { Self(rawValue: "identifier") }
            public static var seedId: Self { Self(rawValue: "seedId") }
            public static var profiles: Self { Self(rawValue: "profiles") }
            public static var bundleIdCapabilities: Self { Self(rawValue: "bundleIdCapabilities") }
            public static var app: Self { Self(rawValue: "app") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsDevices: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var udid: Self { Self(rawValue: "udid") }
            public static var deviceClass: Self { Self(rawValue: "deviceClass") }
            public static var status: Self { Self(rawValue: "status") }
            public static var model: Self { Self(rawValue: "model") }
            public static var addedDate: Self { Self(rawValue: "addedDate") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsCertificates: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var certificateType: Self { Self(rawValue: "certificateType") }
            public static var displayName: Self { Self(rawValue: "displayName") }
            public static var serialNumber: Self { Self(rawValue: "serialNumber") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var expirationDate: Self { Self(rawValue: "expirationDate") }
            public static var certificateContent: Self { Self(rawValue: "certificateContent") }
            public static var activated: Self { Self(rawValue: "activated") }
            public static var passTypeId: Self { Self(rawValue: "passTypeId") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var bundleId: Self { Self(rawValue: "bundleId") }
            public static var devices: Self { Self(rawValue: "devices") }
            public static var certificates: Self { Self(rawValue: "certificates") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == ProfilesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type profiles
    public static var profiles: RelationKey<ProfilesGetInstance.Parameters.Fields, [ProfilesGetInstance.Parameters.FieldsProfiles]?> {
        .init(Relation(key: "fields[profiles]"))
    }
}

extension RelationKey where Group == ProfilesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type bundleIds
    public static var bundleIds: RelationKey<ProfilesGetInstance.Parameters.Fields, [ProfilesGetInstance.Parameters.FieldsBundleIds]?> {
        .init(Relation(key: "fields[bundleIds]"))
    }
}

extension RelationKey where Group == ProfilesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type devices
    public static var devices: RelationKey<ProfilesGetInstance.Parameters.Fields, [ProfilesGetInstance.Parameters.FieldsDevices]?> {
        .init(Relation(key: "fields[devices]"))
    }
}

extension RelationKey where Group == ProfilesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type certificates
    public static var certificates: RelationKey<ProfilesGetInstance.Parameters.Fields, [ProfilesGetInstance.Parameters.FieldsCertificates]?> {
        .init(Relation(key: "fields[certificates]"))
    }
}

extension RelationKey where Group == ProfilesGetInstance.Parameters.Limit {
    /// maximum number of related certificates returned (when they are included)
    public static var certificates: RelationKey<ProfilesGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[certificates]"))
    }
}

extension RelationKey where Group == ProfilesGetInstance.Parameters.Limit {
    /// maximum number of related devices returned (when they are included)
    public static var devices: RelationKey<ProfilesGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[devices]"))
    }
}
