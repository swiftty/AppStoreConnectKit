import Foundation
import AppStoreConnectKit_Core

public struct AppCiProductLinkageResponse: Hashable, Codable, Sendable {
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

extension AppCiProductLinkageResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ciProducts

        public var id: String

        public init(
            type: `Type` = .ciProducts,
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

extension AppCiProductLinkageResponse.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciProducts
    }
}
