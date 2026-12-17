import Foundation
import AppStoreConnectKit_Core

public struct AppEncryptionDeclarationDocumentResponse: Hashable, Codable, Sendable {
    public var data: AppEncryptionDeclarationDocument

    public var links: DocumentLinks

    public init(
        data: AppEncryptionDeclarationDocument,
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
