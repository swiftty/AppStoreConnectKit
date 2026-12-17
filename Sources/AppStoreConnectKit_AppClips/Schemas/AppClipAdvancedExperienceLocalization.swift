import Foundation
import AppStoreConnectKit_Core

public struct AppClipAdvancedExperienceLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .appClipAdvancedExperienceLocalizations

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appClipAdvancedExperienceLocalizations,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension AppClipAdvancedExperienceLocalization {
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
