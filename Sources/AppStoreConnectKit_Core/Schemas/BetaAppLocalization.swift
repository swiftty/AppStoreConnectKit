import Foundation

public struct BetaAppLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .betaAppLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaAppLocalizations,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension BetaAppLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var feedbackEmail: String?

        public var marketingUrl: String?

        public var privacyPolicyUrl: String?

        public var tvOsPrivacyPolicy: String?

        public var description: String?

        public var locale: String?

        public init(
            feedbackEmail: String? = nil,
            marketingUrl: String? = nil,
            privacyPolicyUrl: String? = nil,
            tvOsPrivacyPolicy: String? = nil,
            description: String? = nil,
            locale: String? = nil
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
        public var app: App?

        public init(app: App? = nil) {
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case app
        }
    }
}

extension BetaAppLocalization.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }
}

extension BetaAppLocalization.Relationships.App {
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

extension BetaAppLocalization.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
