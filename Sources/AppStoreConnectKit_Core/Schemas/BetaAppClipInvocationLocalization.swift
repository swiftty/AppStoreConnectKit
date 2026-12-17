import Foundation

public struct BetaAppClipInvocationLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .betaAppClipInvocationLocalizations

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaAppClipInvocationLocalizations,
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

extension BetaAppClipInvocationLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppClipInvocationLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var title: String?

        public var locale: String?

        public init(
            title: String? = nil,
            locale: String? = nil
        ) {
            self.title = title
            self.locale = locale
        }

        private enum CodingKeys: String, CodingKey {
            case title
            case locale
        }
    }
}
