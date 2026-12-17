import Foundation

public struct RoutingAppCoverageUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension RoutingAppCoverageUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .routingAppCoverages

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .routingAppCoverages,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension RoutingAppCoverageUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case routingAppCoverages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var sourceFileChecksum: String?

        public var uploaded: Bool?

        public init(
            sourceFileChecksum: String? = nil,
            uploaded: Bool? = nil
        ) {
            self.sourceFileChecksum = sourceFileChecksum
            self.uploaded = uploaded
        }

        private enum CodingKeys: String, CodingKey {
            case sourceFileChecksum
            case uploaded
        }
    }
}
