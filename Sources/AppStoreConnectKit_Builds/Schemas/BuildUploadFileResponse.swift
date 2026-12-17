import Foundation
import AppStoreConnectKit_Core

public struct BuildUploadFileResponse: Hashable, Codable, Sendable {
    public var data: BuildUploadFile

    public var links: DocumentLinks

    public init(
        data: BuildUploadFile,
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
