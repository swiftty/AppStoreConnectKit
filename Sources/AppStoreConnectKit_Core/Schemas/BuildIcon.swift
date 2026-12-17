import Foundation

public struct BuildIcon: Hashable, Codable, Sendable {
    public var type: `Type` = .buildIcons

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .buildIcons,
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

extension BuildIcon {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildIcons
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var iconAsset: ImageAsset?

        public var iconType: IconAssetType?

        public var masked: Bool?

        public var name: String?

        public init(
            iconAsset: ImageAsset? = nil,
            iconType: IconAssetType? = nil,
            masked: Bool? = nil,
            name: String? = nil
        ) {
            self.iconAsset = iconAsset
            self.iconType = iconType
            self.masked = masked
            self.name = name
        }

        private enum CodingKeys: String, CodingKey {
            case iconAsset
            case iconType
            case masked
            case name
        }
    }
}
