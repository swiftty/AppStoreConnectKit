import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct PassTypeIdsGetCollection: Endpoint {
    public typealias Response = PassTypeIdsResponse

    public var path: String {
        return "/v1/passTypeIds"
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
            URLQueryItem(name: "filter[identifier]", value: parameters.filter[.identifier]?.joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[passTypeIds]", value: parameters.fields[.passTypeIds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[certificates]", value: parameters.fields[.certificates]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[certificates]", value: parameters.limit[.certificates].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of PassTypeIds
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(PassTypeIdsResponse.self, from: data)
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

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var nameDesc: Self { Self(rawValue: "-name") }
            public static var identifier: Self { Self(rawValue: "identifier") }
            public static var identifierDesc: Self { Self(rawValue: "-identifier") }
            public static var id: Self { Self(rawValue: "id") }
            public static var iDDesc: Self { Self(rawValue: "-id") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsPassTypeIds: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var identifier: Self { Self(rawValue: "identifier") }
            public static var certificates: Self { Self(rawValue: "certificates") }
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

        public enum Include: String, Hashable, Codable, Sendable {
            case certificates
        }
    }
}

extension RelationKey where Group == PassTypeIdsGetCollection.Parameters.Filter {
    /// filter by attribute 'name'
    public static var name: RelationKey<PassTypeIdsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[name]"))
    }
}

extension RelationKey where Group == PassTypeIdsGetCollection.Parameters.Filter {
    /// filter by attribute 'identifier'
    public static var identifier: RelationKey<PassTypeIdsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[identifier]"))
    }
}

extension RelationKey where Group == PassTypeIdsGetCollection.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<PassTypeIdsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == PassTypeIdsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type passTypeIds
    public static var passTypeIds: RelationKey<PassTypeIdsGetCollection.Parameters.Fields, [PassTypeIdsGetCollection.Parameters.FieldsPassTypeIds]?> {
        .init(Relation(key: "fields[passTypeIds]"))
    }
}

extension RelationKey where Group == PassTypeIdsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type certificates
    public static var certificates: RelationKey<PassTypeIdsGetCollection.Parameters.Fields, [PassTypeIdsGetCollection.Parameters.FieldsCertificates]?> {
        .init(Relation(key: "fields[certificates]"))
    }
}

extension RelationKey where Group == PassTypeIdsGetCollection.Parameters.LimitValue {
    /// maximum number of related certificates returned (when they are included)
    public static var certificates: RelationKey<PassTypeIdsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[certificates]"))
    }
}
