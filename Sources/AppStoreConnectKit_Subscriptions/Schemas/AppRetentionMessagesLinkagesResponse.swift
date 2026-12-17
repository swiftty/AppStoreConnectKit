import Foundation
import AppStoreConnectKit_Core

public struct AppRetentionMessagesLinkagesResponse: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [DataValue],
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
        case meta
    }
}

extension AppRetentionMessagesLinkagesResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionMessages

        public var id: String

        public init(
            type: `Type` = .retentionMessages,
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

extension AppRetentionMessagesLinkagesResponse.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessages
    }
}
