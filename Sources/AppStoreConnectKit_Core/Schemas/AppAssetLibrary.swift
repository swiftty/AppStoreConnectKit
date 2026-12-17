import Foundation

public struct AppAssetLibrary: Hashable, Codable, Sendable {
    public var type: `Type` = .appAssetLibraries

    public var id: String

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appAssetLibraries,
        id: String,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case relationships
        case links
    }
}

extension AppAssetLibrary {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraries
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var images: Images?

        public var videos: Videos?

        public init(
            images: Images? = nil,
            videos: Videos? = nil
        ) {
            self.images = images
            self.videos = videos
        }

        private enum CodingKeys: String, CodingKey {
            case images
            case videos
        }
    }
}

extension AppAssetLibrary.Relationships {
    public struct Images: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct Videos: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}
