import Foundation

public struct PreviewFrameImage: Hashable, Codable, Sendable {
    public var image: ImageAsset?

    public var state: AppMediaPreviewFrameImageState?

    public init(
        image: ImageAsset? = nil,
        state: AppMediaPreviewFrameImageState? = nil
    ) {
        self.image = image
        self.state = state
    }

    private enum CodingKeys: String, CodingKey {
        case image
        case state
    }
}
