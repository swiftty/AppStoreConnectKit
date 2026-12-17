import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionRoutingAppCoverageLinkageResponse: Hashable, Codable, Sendable {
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

extension AppStoreVersionRoutingAppCoverageLinkageResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .routingAppCoverages

        public var id: String

        public init(
            type: `Type` = .routingAppCoverages,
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

extension AppStoreVersionRoutingAppCoverageLinkageResponse.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case routingAppCoverages
    }
}
