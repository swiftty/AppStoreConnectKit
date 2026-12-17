import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementImage: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterAchievementImages

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterAchievementImages,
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

extension GameCenterAchievementImage {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementImages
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
        public var gameCenterAchievementLocalization: GameCenterAchievementLocalization?

        public init(gameCenterAchievementLocalization: GameCenterAchievementLocalization? = nil) {
            self.gameCenterAchievementLocalization = gameCenterAchievementLocalization
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterAchievementLocalization
        }
    }
}

extension GameCenterAchievementImage.Relationships {
    public struct GameCenterAchievementLocalization: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterAchievementImage.Relationships.GameCenterAchievementLocalization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementLocalizations

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievementLocalizations,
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

extension GameCenterAchievementImage.Relationships.GameCenterAchievementLocalization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementLocalizations
    }
}
