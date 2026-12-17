import Foundation

public struct AppInfoLocalizationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppInfoLocalizationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appInfoLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appInfoLocalizations,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension AppInfoLocalizationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appInfoLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var subtitle: String?

        public var privacyPolicyUrl: String?

        public var privacyChoicesUrl: String?

        public var privacyPolicyText: String?

        public init(
            name: String? = nil,
            subtitle: String? = nil,
            privacyPolicyUrl: String? = nil,
            privacyChoicesUrl: String? = nil,
            privacyPolicyText: String? = nil
        ) {
            self.name = name
            self.subtitle = subtitle
            self.privacyPolicyUrl = privacyPolicyUrl
            self.privacyChoicesUrl = privacyChoicesUrl
            self.privacyPolicyText = privacyPolicyText
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case subtitle
            case privacyPolicyUrl
            case privacyChoicesUrl
            case privacyPolicyText
        }
    }
}
