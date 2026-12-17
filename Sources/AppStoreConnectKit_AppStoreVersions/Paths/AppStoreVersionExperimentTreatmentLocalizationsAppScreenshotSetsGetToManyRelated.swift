import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated: Endpoint {
    public typealias Response = AppScreenshotSetsResponse

    public var path: String {
        return "/v1/appStoreVersionExperimentTreatmentLocalizations/\(id)/appScreenshotSets"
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
            URLQueryItem(name: "filter[screenshotDisplayType]", value: parameters.filter[.screenshotDisplayType]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[appStoreVersionLocalization]", value: parameters.filter[.appStoreVersionLocalization]?.joined(separator: ",")),
            URLQueryItem(name: "filter[appCustomProductPageLocalization]", value: parameters.filter[.appCustomProductPageLocalization]?.joined(separator: ",")),
            URLQueryItem(name: "fields[appScreenshotSets]", value: parameters.fields[.appScreenshotSets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionLocalizations]", value: parameters.fields[.appStoreVersionLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appCustomProductPageLocalizations]", value: parameters.fields[.appCustomProductPageLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionExperimentTreatmentLocalizations]", value: parameters.fields[.appStoreVersionExperimentTreatmentLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appScreenshots]", value: parameters.fields[.appScreenshots]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[appScreenshots]", value: parameters.limit[.appScreenshots].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppScreenshotSets
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppScreenshotSetsResponse.self, from: data)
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

        public struct FilterScreenshotDisplayType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appIphone67: Self { Self(rawValue: "APP_IPHONE_67") }
            public static var appIphone61: Self { Self(rawValue: "APP_IPHONE_61") }
            public static var appIphone65: Self { Self(rawValue: "APP_IPHONE_65") }
            public static var appIphone58: Self { Self(rawValue: "APP_IPHONE_58") }
            public static var appIphone55: Self { Self(rawValue: "APP_IPHONE_55") }
            public static var appIphone47: Self { Self(rawValue: "APP_IPHONE_47") }
            public static var appIphone40: Self { Self(rawValue: "APP_IPHONE_40") }
            public static var appIphone35: Self { Self(rawValue: "APP_IPHONE_35") }
            public static var appIpadPro3gen129: Self { Self(rawValue: "APP_IPAD_PRO_3GEN_129") }
            public static var appIpadPro3gen11: Self { Self(rawValue: "APP_IPAD_PRO_3GEN_11") }
            public static var appIpadPro129: Self { Self(rawValue: "APP_IPAD_PRO_129") }
            public static var appIpad105: Self { Self(rawValue: "APP_IPAD_105") }
            public static var appIpad97: Self { Self(rawValue: "APP_IPAD_97") }
            public static var appDesktop: Self { Self(rawValue: "APP_DESKTOP") }
            public static var appWatchUltra: Self { Self(rawValue: "APP_WATCH_ULTRA") }
            public static var appWatchSeries10: Self { Self(rawValue: "APP_WATCH_SERIES_10") }
            public static var appWatchSeries7: Self { Self(rawValue: "APP_WATCH_SERIES_7") }
            public static var appWatchSeries4: Self { Self(rawValue: "APP_WATCH_SERIES_4") }
            public static var appWatchSeries3: Self { Self(rawValue: "APP_WATCH_SERIES_3") }
            public static var appAppleTv: Self { Self(rawValue: "APP_APPLE_TV") }
            public static var appAppleVisionPro: Self { Self(rawValue: "APP_APPLE_VISION_PRO") }
            public static var imessageAppIphone67: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_67") }
            public static var imessageAppIphone61: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_61") }
            public static var imessageAppIphone65: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_65") }
            public static var imessageAppIphone58: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_58") }
            public static var imessageAppIphone55: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_55") }
            public static var imessageAppIphone47: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_47") }
            public static var imessageAppIphone40: Self { Self(rawValue: "IMESSAGE_APP_IPHONE_40") }
            public static var imessageAppIpadPro3gen129: Self { Self(rawValue: "IMESSAGE_APP_IPAD_PRO_3GEN_129") }
            public static var imessageAppIpadPro3gen11: Self { Self(rawValue: "IMESSAGE_APP_IPAD_PRO_3GEN_11") }
            public static var imessageAppIpadPro129: Self { Self(rawValue: "IMESSAGE_APP_IPAD_PRO_129") }
            public static var imessageAppIpad105: Self { Self(rawValue: "IMESSAGE_APP_IPAD_105") }
            public static var imessageAppIpad97: Self { Self(rawValue: "IMESSAGE_APP_IPAD_97") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppScreenshotSets: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var screenshotDisplayType: Self { Self(rawValue: "screenshotDisplayType") }
            public static var appStoreVersionLocalization: Self { Self(rawValue: "appStoreVersionLocalization") }
            public static var appCustomProductPageLocalization: Self { Self(rawValue: "appCustomProductPageLocalization") }
            public static var appStoreVersionExperimentTreatmentLocalization: Self { Self(rawValue: "appStoreVersionExperimentTreatmentLocalization") }
            public static var appScreenshots: Self { Self(rawValue: "appScreenshots") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreVersionLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var description: Self { Self(rawValue: "description") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var keywords: Self { Self(rawValue: "keywords") }
            public static var marketingUrl: Self { Self(rawValue: "marketingUrl") }
            public static var promotionalText: Self { Self(rawValue: "promotionalText") }
            public static var supportUrl: Self { Self(rawValue: "supportUrl") }
            public static var whatsNew: Self { Self(rawValue: "whatsNew") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var appScreenshotSets: Self { Self(rawValue: "appScreenshotSets") }
            public static var appPreviewSets: Self { Self(rawValue: "appPreviewSets") }
            public static var searchKeywords: Self { Self(rawValue: "searchKeywords") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppCustomProductPageLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var promotionalText: Self { Self(rawValue: "promotionalText") }
            public static var appCustomProductPageVersion: Self { Self(rawValue: "appCustomProductPageVersion") }
            public static var appScreenshotSets: Self { Self(rawValue: "appScreenshotSets") }
            public static var appPreviewSets: Self { Self(rawValue: "appPreviewSets") }
            public static var searchKeywords: Self { Self(rawValue: "searchKeywords") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreVersionExperimentTreatmentLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var appStoreVersionExperimentTreatment: Self { Self(rawValue: "appStoreVersionExperimentTreatment") }
            public static var appScreenshotSets: Self { Self(rawValue: "appScreenshotSets") }
            public static var appPreviewSets: Self { Self(rawValue: "appPreviewSets") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppScreenshots: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var assetToken: Self { Self(rawValue: "assetToken") }
            public static var assetType: Self { Self(rawValue: "assetType") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var appScreenshotSet: Self { Self(rawValue: "appScreenshotSet") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appStoreVersionLocalization: Self { Self(rawValue: "appStoreVersionLocalization") }
            public static var appCustomProductPageLocalization: Self { Self(rawValue: "appCustomProductPageLocalization") }
            public static var appStoreVersionExperimentTreatmentLocalization: Self { Self(rawValue: "appStoreVersionExperimentTreatmentLocalization") }
            public static var appScreenshots: Self { Self(rawValue: "appScreenshots") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'screenshotDisplayType'
    public static var screenshotDisplayType: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Filter, [AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.FilterScreenshotDisplayType]?> {
        .init(Relation(key: "filter[screenshotDisplayType]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'appStoreVersionLocalization'
    public static var appStoreVersionLocalization: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[appStoreVersionLocalization]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'appCustomProductPageLocalization'
    public static var appCustomProductPageLocalization: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[appCustomProductPageLocalization]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appScreenshotSets
    public static var appScreenshotSets: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.FieldsAppScreenshotSets]?> {
        .init(Relation(key: "fields[appScreenshotSets]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionLocalizations
    public static var appStoreVersionLocalizations: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.FieldsAppStoreVersionLocalizations]?> {
        .init(Relation(key: "fields[appStoreVersionLocalizations]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appCustomProductPageLocalizations
    public static var appCustomProductPageLocalizations: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.FieldsAppCustomProductPageLocalizations]?> {
        .init(Relation(key: "fields[appCustomProductPageLocalizations]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperimentTreatmentLocalizations
    public static var appStoreVersionExperimentTreatmentLocalizations: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.FieldsAppStoreVersionExperimentTreatmentLocalizations]?> {
        .init(Relation(key: "fields[appStoreVersionExperimentTreatmentLocalizations]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appScreenshots
    public static var appScreenshots: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.FieldsAppScreenshots]?> {
        .init(Relation(key: "fields[appScreenshots]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related appScreenshots returned (when they are included)
    public static var appScreenshots: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsAppScreenshotSetsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appScreenshots]"))
    }
}
