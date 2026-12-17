import Foundation

public struct AppAssetLibraryImageUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppAssetLibraryImageUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryImages

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appAssetLibraryImages,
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

extension AppAssetLibraryImageUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryImages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var archived: Bool?

        public var referenceName: String?

        public var uploaded: Bool?

        public init(
            archived: Bool? = nil,
            referenceName: String? = nil,
            uploaded: Bool? = nil
        ) {
            self.archived = archived
            self.referenceName = referenceName
            self.uploaded = uploaded
        }

        private enum CodingKeys: String, CodingKey {
            case archived
            case referenceName
            case uploaded
        }
    }
}
