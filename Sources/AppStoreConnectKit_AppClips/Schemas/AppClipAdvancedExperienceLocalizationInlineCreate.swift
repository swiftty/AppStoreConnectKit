import Foundation

public struct AppClipAdvancedExperienceLocalizationInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .appClipAdvancedExperienceLocalizations

    public var id: String?

    public var attributes: Attributes?

    public init(
        type: `Type` = .appClipAdvancedExperienceLocalizations,
        id: String? = nil,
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

extension AppClipAdvancedExperienceLocalizationInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appClipAdvancedExperienceLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var language: AppClipAdvancedExperienceLanguage?

        public var title: String?

        public var subtitle: String?

        public init(
            language: AppClipAdvancedExperienceLanguage? = nil,
            title: String? = nil,
            subtitle: String? = nil
        ) {
            self.language = language
            self.title = title
            self.subtitle = subtitle
        }

        private enum CodingKeys: String, CodingKey {
            case language
            case title
            case subtitle
        }
    }
}
