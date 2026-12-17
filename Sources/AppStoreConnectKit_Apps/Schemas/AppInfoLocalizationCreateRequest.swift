import Foundation

public struct AppInfoLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppInfoLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appInfoLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appInfoLocalizations,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension AppInfoLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appInfoLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String

        public var name: String

        public var subtitle: String?

        public var privacyPolicyUrl: String?

        public var privacyChoicesUrl: String?

        public var privacyPolicyText: String?

        public init(
            locale: String,
            name: String,
            subtitle: String? = nil,
            privacyPolicyUrl: String? = nil,
            privacyChoicesUrl: String? = nil,
            privacyPolicyText: String? = nil
        ) {
            self.locale = locale
            self.name = name
            self.subtitle = subtitle
            self.privacyPolicyUrl = privacyPolicyUrl
            self.privacyChoicesUrl = privacyChoicesUrl
            self.privacyPolicyText = privacyPolicyText
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case name
            case subtitle
            case privacyPolicyUrl
            case privacyChoicesUrl
            case privacyPolicyText
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appInfo: AppInfo

        public init(appInfo: AppInfo) {
            self.appInfo = appInfo
        }

        private enum CodingKeys: String, CodingKey {
            case appInfo
        }
    }
}

extension AppInfoLocalizationCreateRequest.DataValue.Relationships {
    public struct AppInfo: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppInfoLocalizationCreateRequest.DataValue.Relationships.AppInfo {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appInfos

        public var id: String

        public init(
            type: `Type` = .appInfos,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension AppInfoLocalizationCreateRequest.DataValue.Relationships.AppInfo.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appInfos
    }
}
