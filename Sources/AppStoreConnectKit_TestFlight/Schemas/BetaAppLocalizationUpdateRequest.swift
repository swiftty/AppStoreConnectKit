import Foundation

public struct BetaAppLocalizationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaAppLocalizationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .betaAppLocalizations,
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

extension BetaAppLocalizationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var feedbackEmail: String?

        public var marketingUrl: String?

        public var privacyPolicyUrl: String?

        public var tvOsPrivacyPolicy: String?

        public var description: String?

        public init(
            feedbackEmail: String? = nil,
            marketingUrl: String? = nil,
            privacyPolicyUrl: String? = nil,
            tvOsPrivacyPolicy: String? = nil,
            description: String? = nil
        ) {
            self.feedbackEmail = feedbackEmail
            self.marketingUrl = marketingUrl
            self.privacyPolicyUrl = privacyPolicyUrl
            self.tvOsPrivacyPolicy = tvOsPrivacyPolicy
            self.description = description
        }

        private enum CodingKeys: String, CodingKey {
            case feedbackEmail
            case marketingUrl
            case privacyPolicyUrl
            case tvOsPrivacyPolicy
            case description
        }
    }
}
