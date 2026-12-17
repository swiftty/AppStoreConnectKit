import Foundation

public struct BetaAppLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaAppLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .betaAppLocalizations,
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

extension BetaAppLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var feedbackEmail: String?

        public var marketingUrl: String?

        public var privacyPolicyUrl: String?

        public var tvOsPrivacyPolicy: String?

        public var description: String?

        public var locale: String

        public init(
            feedbackEmail: String? = nil,
            marketingUrl: String? = nil,
            privacyPolicyUrl: String? = nil,
            tvOsPrivacyPolicy: String? = nil,
            description: String? = nil,
            locale: String
        ) {
            self.feedbackEmail = feedbackEmail
            self.marketingUrl = marketingUrl
            self.privacyPolicyUrl = privacyPolicyUrl
            self.tvOsPrivacyPolicy = tvOsPrivacyPolicy
            self.description = description
            self.locale = locale
        }

        private enum CodingKeys: String, CodingKey {
            case feedbackEmail
            case marketingUrl
            case privacyPolicyUrl
            case tvOsPrivacyPolicy
            case description
            case locale
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public init(app: App) {
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case app
        }
    }
}

extension BetaAppLocalizationCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BetaAppLocalizationCreateRequest.DataValue.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension BetaAppLocalizationCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
