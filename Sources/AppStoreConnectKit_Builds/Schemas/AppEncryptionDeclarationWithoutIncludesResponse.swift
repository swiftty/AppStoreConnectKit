import Foundation
import AppStoreConnectKit_Core

public struct AppEncryptionDeclarationWithoutIncludesResponse: Hashable, Codable, Sendable {
    public var data: AppEncryptionDeclaration

    public var links: DocumentLinks

    public init(
        data: AppEncryptionDeclaration,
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
