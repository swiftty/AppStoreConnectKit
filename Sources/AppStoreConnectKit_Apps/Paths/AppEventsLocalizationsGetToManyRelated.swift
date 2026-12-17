import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppEventsLocalizationsGetToManyRelated: Endpoint {
    public typealias Response = AppEventLocalizationsResponse

    public var path: String {
        return "/v1/appEvents/\(id)/localizations"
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
            URLQueryItem(name: "fields[appEventLocalizations]", value: parameters.fields[.appEventLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appEvents]", value: parameters.fields[.appEvents]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appEventScreenshots]", value: parameters.fields[.appEventScreenshots]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appEventVideoClips]", value: parameters.fields[.appEventVideoClips]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryPlacements]", value: parameters.fields[.appAssetLibraryPlacements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[appEventScreenshots]", value: parameters.limit[.appEventScreenshots].map { String($0) }),
            URLQueryItem(name: "limit[appEventVideoClips]", value: parameters.limit[.appEventVideoClips].map { String($0) }),
            URLQueryItem(name: "limit[placements]", value: parameters.limit[.placements].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppEventLocalizations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppEventLocalizationsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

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

        public struct FieldsAppEventScreenshots: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var assetToken: Self { Self(rawValue: "assetToken") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var appEventAssetType: Self { Self(rawValue: "appEventAssetType") }
            public static var appEventLocalization: Self { Self(rawValue: "appEventLocalization") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppEventVideoClips: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var previewFrameTimeCode: Self { Self(rawValue: "previewFrameTimeCode") }
            public static var videoUrl: Self { Self(rawValue: "videoUrl") }
            public static var previewFrameImage: Self { Self(rawValue: "previewFrameImage") }
            public static var previewImage: Self { Self(rawValue: "previewImage") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var videoDeliveryState: Self { Self(rawValue: "videoDeliveryState") }
            public static var appEventAssetType: Self { Self(rawValue: "appEventAssetType") }
            public static var appEventLocalization: Self { Self(rawValue: "appEventLocalization") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppAssetLibraryPlacements: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var mediaType: Self { Self(rawValue: "mediaType") }
            public static var placementType: Self { Self(rawValue: "placementType") }
            public static var placementGroup: Self { Self(rawValue: "placementGroup") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var state: Self { Self(rawValue: "state") }
            public static var stateDetails: Self { Self(rawValue: "stateDetails") }
            public static var image: Self { Self(rawValue: "image") }
            public static var video: Self { Self(rawValue: "video") }
            public static var appEventLocalization: Self { Self(rawValue: "appEventLocalization") }
            public static var appStoreVersionLocalization: Self { Self(rawValue: "appStoreVersionLocalization") }
            public static var appCustomProductPageLocalization: Self { Self(rawValue: "appCustomProductPageLocalization") }
            public static var appStoreVersionExperimentTreatmentLocalization: Self { Self(rawValue: "appStoreVersionExperimentTreatmentLocalization") }
            public static var retentionMessageVersion: Self { Self(rawValue: "retentionMessageVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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
    }
}

extension RelationKey where Group == AppEventsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appEventLocalizations
    public static var appEventLocalizations: RelationKey<AppEventsLocalizationsGetToManyRelated.Parameters.Fields, [AppEventsLocalizationsGetToManyRelated.Parameters.FieldsAppEventLocalizations]?> {
        .init(Relation(key: "fields[appEventLocalizations]"))
    }
}

extension RelationKey where Group == AppEventsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appEvents
    public static var appEvents: RelationKey<AppEventsLocalizationsGetToManyRelated.Parameters.Fields, [AppEventsLocalizationsGetToManyRelated.Parameters.FieldsAppEvents]?> {
        .init(Relation(key: "fields[appEvents]"))
    }
}

extension RelationKey where Group == AppEventsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appEventScreenshots
    public static var appEventScreenshots: RelationKey<AppEventsLocalizationsGetToManyRelated.Parameters.Fields, [AppEventsLocalizationsGetToManyRelated.Parameters.FieldsAppEventScreenshots]?> {
        .init(Relation(key: "fields[appEventScreenshots]"))
    }
}

extension RelationKey where Group == AppEventsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appEventVideoClips
    public static var appEventVideoClips: RelationKey<AppEventsLocalizationsGetToManyRelated.Parameters.Fields, [AppEventsLocalizationsGetToManyRelated.Parameters.FieldsAppEventVideoClips]?> {
        .init(Relation(key: "fields[appEventVideoClips]"))
    }
}

extension RelationKey where Group == AppEventsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryPlacements
    public static var appAssetLibraryPlacements: RelationKey<AppEventsLocalizationsGetToManyRelated.Parameters.Fields, [AppEventsLocalizationsGetToManyRelated.Parameters.FieldsAppAssetLibraryPlacements]?> {
        .init(Relation(key: "fields[appAssetLibraryPlacements]"))
    }
}

extension RelationKey where Group == AppEventsLocalizationsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related appEventScreenshots returned (when they are included)
    public static var appEventScreenshots: RelationKey<AppEventsLocalizationsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appEventScreenshots]"))
    }
}

extension RelationKey where Group == AppEventsLocalizationsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related appEventVideoClips returned (when they are included)
    public static var appEventVideoClips: RelationKey<AppEventsLocalizationsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appEventVideoClips]"))
    }
}

extension RelationKey where Group == AppEventsLocalizationsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related placements returned (when they are included)
    public static var placements: RelationKey<AppEventsLocalizationsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[placements]"))
    }
}
