import Foundation
import AppStoreConnectKit_Core

public struct AppEncryptionDeclarationAppEncryptionDeclarationDocumentLinkageResponse: Hashable, Codable, Sendable {
    public var data: DataValue

    public var links: DocumentLinks

    public init(
        data: DataValue,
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

extension AppEncryptionDeclarationAppEncryptionDeclarationDocumentLinkageResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appEncryptionDeclarationDocuments

        public var id: String

        public init(
            type: `Type` = .appEncryptionDeclarationDocuments,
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

extension AppEncryptionDeclarationAppEncryptionDeclarationDocumentLinkageResponse.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appEncryptionDeclarationDocuments
    }
}
