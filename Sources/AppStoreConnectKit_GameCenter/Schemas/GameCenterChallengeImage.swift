import Foundation
import AppStoreConnectKit_Core

public struct GameCenterChallengeImage: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterChallengeImages

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterChallengeImages,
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

extension GameCenterChallengeImage {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeImages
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
}
