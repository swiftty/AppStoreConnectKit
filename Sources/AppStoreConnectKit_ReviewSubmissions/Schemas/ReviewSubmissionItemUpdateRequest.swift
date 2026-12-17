import Foundation

public struct ReviewSubmissionItemUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension ReviewSubmissionItemUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .reviewSubmissionItems

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .reviewSubmissionItems,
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

extension ReviewSubmissionItemUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case reviewSubmissionItems
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var resolved: Bool?

        public var removed: Bool?

        public init(
            resolved: Bool? = nil,
            removed: Bool? = nil
        ) {
            self.resolved = resolved
            self.removed = removed
        }

        private enum CodingKeys: String, CodingKey {
            case resolved
            case removed
        }
    }
}
