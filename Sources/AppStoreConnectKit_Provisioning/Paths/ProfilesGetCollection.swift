import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct ProfilesGetCollection: Endpoint {
    public typealias Response = ProfilesResponse

    public var path: String {
        return "/v1/profiles"
    }

    public var parameters: Parameters = Parameters()

    public init(parameters: Parameters = Parameters()) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[name]", value: parameters.filter[.name]?.joined(separator: ",")),
            URLQueryItem(name: "filter[profileType]", value: parameters.filter[.profileType]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[profileState]", value: parameters.filter[.profileState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[profiles]", value: parameters.fields[.profiles]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[bundleIds]", value: parameters.fields[.bundleIds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[devices]", value: parameters.fields[.devices]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[certificates]", value: parameters.fields[.certificates]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[certificates]", value: parameters.limit[.certificates].map { String($0) }),
            URLQueryItem(name: "limit[devices]", value: parameters.limit[.devices].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of Profiles
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(ProfilesResponse.self, from: data)
        case 400, 401, 403, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

        /// comma-separated list of sort expressions; resources will be sorted as specified
        public var sort: [Sort]?

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            sort: [Sort]? = nil,
            include: [Include]? = nil
        ) {
            self.sort = sort
            self.include = include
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

        public struct FilterProfileType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var iOSAppDevelopment: Self { Self(rawValue: "IOS_APP_DEVELOPMENT") }
            public static var iOSAppStore: Self { Self(rawValue: "IOS_APP_STORE") }
            public static var iOSAppAdhoc: Self { Self(rawValue: "IOS_APP_ADHOC") }
            public static var iOSAppInhouse: Self { Self(rawValue: "IOS_APP_INHOUSE") }
            public static var macAppDevelopment: Self { Self(rawValue: "MAC_APP_DEVELOPMENT") }
            public static var macAppStore: Self { Self(rawValue: "MAC_APP_STORE") }
            public static var macAppDirect: Self { Self(rawValue: "MAC_APP_DIRECT") }
            public static var tvOSAppDevelopment: Self { Self(rawValue: "TVOS_APP_DEVELOPMENT") }
            public static var tvOSAppStore: Self { Self(rawValue: "TVOS_APP_STORE") }
            public static var tvOSAppAdhoc: Self { Self(rawValue: "TVOS_APP_ADHOC") }
            public static var tvOSAppInhouse: Self { Self(rawValue: "TVOS_APP_INHOUSE") }
            public static var macCatalystAppDevelopment: Self { Self(rawValue: "MAC_CATALYST_APP_DEVELOPMENT") }
            public static var macCatalystAppStore: Self { Self(rawValue: "MAC_CATALYST_APP_STORE") }
            public static var macCatalystAppDirect: Self { Self(rawValue: "MAC_CATALYST_APP_DIRECT") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterProfileState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var active: Self { Self(rawValue: "ACTIVE") }
            public static var invalid: Self { Self(rawValue: "INVALID") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var nameDesc: Self { Self(rawValue: "-name") }
            public static var profileType: Self { Self(rawValue: "profileType") }
            public static var profileTypeDesc: Self { Self(rawValue: "-profileType") }
            public static var profileState: Self { Self(rawValue: "profileState") }
            public static var profileStateDesc: Self { Self(rawValue: "-profileState") }
            public static var id: Self { Self(rawValue: "id") }
            public static var iDDesc: Self { Self(rawValue: "-id") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

extension RelationKey where Group == ProfilesGetCollection.Parameters.Filter {
    /// filter by attribute 'name'
    public static var name: RelationKey<ProfilesGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[name]"))
    }
}

extension RelationKey where Group == ProfilesGetCollection.Parameters.Filter {
    /// filter by attribute 'profileType'
    public static var profileType: RelationKey<ProfilesGetCollection.Parameters.Filter, [ProfilesGetCollection.Parameters.FilterProfileType]?> {
        .init(Relation(key: "filter[profileType]"))
    }
}

extension RelationKey where Group == ProfilesGetCollection.Parameters.Filter {
    /// filter by attribute 'profileState'
    public static var profileState: RelationKey<ProfilesGetCollection.Parameters.Filter, [ProfilesGetCollection.Parameters.FilterProfileState]?> {
        .init(Relation(key: "filter[profileState]"))
    }
}

extension RelationKey where Group == ProfilesGetCollection.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<ProfilesGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == ProfilesGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type profiles
    public static var profiles: RelationKey<ProfilesGetCollection.Parameters.Fields, [ProfilesGetCollection.Parameters.FieldsProfiles]?> {
        .init(Relation(key: "fields[profiles]"))
    }
}

extension RelationKey where Group == ProfilesGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type bundleIds
    public static var bundleIds: RelationKey<ProfilesGetCollection.Parameters.Fields, [ProfilesGetCollection.Parameters.FieldsBundleIds]?> {
        .init(Relation(key: "fields[bundleIds]"))
    }
}

extension RelationKey where Group == ProfilesGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type devices
    public static var devices: RelationKey<ProfilesGetCollection.Parameters.Fields, [ProfilesGetCollection.Parameters.FieldsDevices]?> {
        .init(Relation(key: "fields[devices]"))
    }
}

extension RelationKey where Group == ProfilesGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type certificates
    public static var certificates: RelationKey<ProfilesGetCollection.Parameters.Fields, [ProfilesGetCollection.Parameters.FieldsCertificates]?> {
        .init(Relation(key: "fields[certificates]"))
    }
}

extension RelationKey where Group == ProfilesGetCollection.Parameters.LimitValue {
    /// maximum number of related certificates returned (when they are included)
    public static var certificates: RelationKey<ProfilesGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[certificates]"))
    }
}

extension RelationKey where Group == ProfilesGetCollection.Parameters.LimitValue {
    /// maximum number of related devices returned (when they are included)
    public static var devices: RelationKey<ProfilesGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[devices]"))
    }
}
