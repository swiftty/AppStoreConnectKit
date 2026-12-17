import Foundation
import AppStoreConnectKit_Core

public struct BackgroundAssetUploadFileResponse: Hashable, Codable, Sendable {
    public var data: BackgroundAssetUploadFile

    public var links: DocumentLinks

    public init(
        data: BackgroundAssetUploadFile,
        links: DocumentLinks
    ) {
        self.data = data
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
    }
}
