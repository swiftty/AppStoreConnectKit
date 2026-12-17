import Foundation

public struct AppAssetLibraryVideoUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppAssetLibraryVideoUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryVideos

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appAssetLibraryVideos,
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

extension AppAssetLibraryVideoUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryVideos
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var archived: Bool?

        public var previewFrameTimeCode: String?

        public var referenceName: String?

        public var uploaded: Bool?

        public init(
            archived: Bool? = nil,
            previewFrameTimeCode: String? = nil,
            referenceName: String? = nil,
            uploaded: Bool? = nil
        ) {
            self.archived = archived
            self.previewFrameTimeCode = previewFrameTimeCode
            self.referenceName = referenceName
            self.uploaded = uploaded
        }

        private enum CodingKeys: String, CodingKey {
            case archived
            case previewFrameTimeCode
            case referenceName
            case uploaded
        }
    }
}
