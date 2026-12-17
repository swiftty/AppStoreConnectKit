import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppsAppEventsGetToManyRelated: Endpoint {
    public typealias Response = AppEventsResponse

    public var path: String {
        return "/v1/apps/\(id)/appEvents"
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
            URLQueryItem(name: "filter[eventState]", value: parameters.filter[.eventState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "fields[appEvents]", value: parameters.fields[.appEvents]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appEventLocalizations]", value: parameters.fields[.appEventLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[localizations]", value: parameters.limit[.localizations].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppEvents
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppEventsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(include: [Include]? = nil) {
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

        public struct FilterEventState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var draft: Self { Self(rawValue: "DRAFT") }
            public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
            public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
            public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
            public static var rejected: Self { Self(rawValue: "REJECTED") }
            public static var accepted: Self { Self(rawValue: "ACCEPTED") }
            public static var approved: Self { Self(rawValue: "APPROVED") }
            public static var published: Self { Self(rawValue: "PUBLISHED") }
            public static var past: Self { Self(rawValue: "PAST") }
            public static var archived: Self { Self(rawValue: "ARCHIVED") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppEvents: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var badge: Self { Self(rawValue: "badge") }
            public static var eventState: Self { Self(rawValue: "eventState") }
            public static var deepLink: Self { Self(rawValue: "deepLink") }
            public static var purchaseRequirement: Self { Self(rawValue: "purchaseRequirement") }
            public static var primaryLocale: Self { Self(rawValue: "primaryLocale") }
            public static var priority: Self { Self(rawValue: "priority") }
            public static var purpose: Self { Self(rawValue: "purpose") }
            public static var territorySchedules: Self { Self(rawValue: "territorySchedules") }
            public static var archivedTerritorySchedules: Self { Self(rawValue: "archivedTerritorySchedules") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppEventLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var name: Self { Self(rawValue: "name") }
            public static var shortDescription: Self { Self(rawValue: "shortDescription") }
            public static var longDescription: Self { Self(rawValue: "longDescription") }
            public static var appEvent: Self { Self(rawValue: "appEvent") }
            public static var appEventScreenshots: Self { Self(rawValue: "appEventScreenshots") }
            public static var appEventVideoClips: Self { Self(rawValue: "appEventVideoClips") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case localizations
        }
    }
}

extension RelationKey where Group == AppsAppEventsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'eventState'
    public static var eventState: RelationKey<AppsAppEventsGetToManyRelated.Parameters.Filter, [AppsAppEventsGetToManyRelated.Parameters.FilterEventState]?> {
        .init(Relation(key: "filter[eventState]"))
    }
}

extension RelationKey where Group == AppsAppEventsGetToManyRelated.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<AppsAppEventsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == AppsAppEventsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appEvents
    public static var appEvents: RelationKey<AppsAppEventsGetToManyRelated.Parameters.Fields, [AppsAppEventsGetToManyRelated.Parameters.FieldsAppEvents]?> {
        .init(Relation(key: "fields[appEvents]"))
    }
}

extension RelationKey where Group == AppsAppEventsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appEventLocalizations
    public static var appEventLocalizations: RelationKey<AppsAppEventsGetToManyRelated.Parameters.Fields, [AppsAppEventsGetToManyRelated.Parameters.FieldsAppEventLocalizations]?> {
        .init(Relation(key: "fields[appEventLocalizations]"))
    }
}

extension RelationKey where Group == AppsAppEventsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related localizations returned (when they are included)
    public static var localizations: RelationKey<AppsAppEventsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[localizations]"))
    }
}
