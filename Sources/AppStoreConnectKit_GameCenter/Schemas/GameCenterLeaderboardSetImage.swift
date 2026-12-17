import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetImage: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterLeaderboardSetImages

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterLeaderboardSetImages,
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

extension GameCenterLeaderboardSetImage {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetImages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int?

        public var fileName: String?

        public var imageAsset: ImageAsset?

        public var uploadOperations: [UploadOperation]?

        public var assetDeliveryState: AppMediaAssetState?

        public init(
            fileSize: Int? = nil,
            fileName: String? = nil,
            imageAsset: ImageAsset? = nil,
            uploadOperations: [UploadOperation]? = nil,
            assetDeliveryState: AppMediaAssetState? = nil
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
            self.imageAsset = imageAsset
            self.uploadOperations = uploadOperations
            self.assetDeliveryState = assetDeliveryState
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
            case imageAsset
            case uploadOperations
            case assetDeliveryState
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterLeaderboardSetLocalization: GameCenterLeaderboardSetLocalization?

        public init(gameCenterLeaderboardSetLocalization: GameCenterLeaderboardSetLocalization? = nil) {
            self.gameCenterLeaderboardSetLocalization = gameCenterLeaderboardSetLocalization
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterLeaderboardSetLocalization
        }
    }
}

extension GameCenterLeaderboardSetImage.Relationships {
    public struct GameCenterLeaderboardSetLocalization: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardSetImage.Relationships.GameCenterLeaderboardSetLocalization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSetLocalizations

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardSetLocalizations,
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

extension GameCenterLeaderboardSetImage.Relationships.GameCenterLeaderboardSetLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetLocalizations
    }
}
