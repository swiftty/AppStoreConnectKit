import Foundation

public struct RetentionMessageVersionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension RetentionMessageVersionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionMessageVersions

        public var relationships: Relationships

        public init(
            type: `Type` = .retentionMessageVersions,
            relationships: Relationships
        ) {
            self.type = type
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case relationships
        }
    }
}

extension RetentionMessageVersionCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageVersions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var retentionMessage: RetentionMessage

        public var placement: Placement?

        public init(
            retentionMessage: RetentionMessage,
            placement: Placement? = nil
        ) {
            self.retentionMessage = retentionMessage
            self.placement = placement
        }

        private enum CodingKeys: String, CodingKey {
            case retentionMessage
            case placement
        }
    }
}

extension RetentionMessageVersionCreateRequest.DataValue.Relationships {
    public struct RetentionMessage: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Placement: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension RetentionMessageVersionCreateRequest.DataValue.Relationships.RetentionMessage {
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

extension RetentionMessageVersionCreateRequest.DataValue.Relationships.RetentionMessage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessages
    }
}

extension RetentionMessageVersionCreateRequest.DataValue.Relationships.Placement {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryPlacements

        public var id: String

        public init(
            type: `Type` = .appAssetLibraryPlacements,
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

extension RetentionMessageVersionCreateRequest.DataValue.Relationships.Placement.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
