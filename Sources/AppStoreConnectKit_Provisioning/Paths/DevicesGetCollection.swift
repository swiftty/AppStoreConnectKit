import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct DevicesGetCollection: Endpoint {
    public typealias Response = DevicesResponse

    public var path: String {
        return "/v1/devices"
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
            URLQueryItem(name: "filter[platform]", value: parameters.filter[.platform]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[udid]", value: parameters.filter[.udid]?.joined(separator: ",")),
            URLQueryItem(name: "filter[status]", value: parameters.filter[.status]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[devices]", value: parameters.fields[.devices]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of Devices
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(DevicesResponse.self, from: data)
        case 400, 401, 403, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        /// comma-separated list of sort expressions; resources will be sorted as specified
        public var sort: [Sort]?

        /// maximum resources per page
        public var limit: Int?

        public init(
            sort: [Sort]? = nil,
            limit: Int? = nil
        ) {
            self.sort = sort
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

        public struct FilterPlatform: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var iOS: Self { Self(rawValue: "IOS") }
            public static var macOS: Self { Self(rawValue: "MAC_OS") }
            public static var universal: Self { Self(rawValue: "UNIVERSAL") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterStatus: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var enabled: Self { Self(rawValue: "ENABLED") }
            public static var disabled: Self { Self(rawValue: "DISABLED") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var nameDesc: Self { Self(rawValue: "-name") }
            public static var platform: Self { Self(rawValue: "platform") }
            public static var platformDesc: Self { Self(rawValue: "-platform") }
            public static var udid: Self { Self(rawValue: "udid") }
            public static var udidDesc: Self { Self(rawValue: "-udid") }
            public static var status: Self { Self(rawValue: "status") }
            public static var statusDesc: Self { Self(rawValue: "-status") }
            public static var id: Self { Self(rawValue: "id") }
            public static var iDDesc: Self { Self(rawValue: "-id") }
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
    }
}

extension RelationKey where Group == DevicesGetCollection.Parameters.Filter {
    /// filter by attribute 'name'
    public static var name: RelationKey<DevicesGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[name]"))
    }
}

extension RelationKey where Group == DevicesGetCollection.Parameters.Filter {
    /// filter by attribute 'platform'
    public static var platform: RelationKey<DevicesGetCollection.Parameters.Filter, [DevicesGetCollection.Parameters.FilterPlatform]?> {
        .init(Relation(key: "filter[platform]"))
    }
}

extension RelationKey where Group == DevicesGetCollection.Parameters.Filter {
    /// filter by attribute 'udid'
    public static var udid: RelationKey<DevicesGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[udid]"))
    }
}

extension RelationKey where Group == DevicesGetCollection.Parameters.Filter {
    /// filter by attribute 'status'
    public static var status: RelationKey<DevicesGetCollection.Parameters.Filter, [DevicesGetCollection.Parameters.FilterStatus]?> {
        .init(Relation(key: "filter[status]"))
    }
}

extension RelationKey where Group == DevicesGetCollection.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<DevicesGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == DevicesGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type devices
    public static var devices: RelationKey<DevicesGetCollection.Parameters.Fields, [DevicesGetCollection.Parameters.FieldsDevices]?> {
        .init(Relation(key: "fields[devices]"))
    }
}
