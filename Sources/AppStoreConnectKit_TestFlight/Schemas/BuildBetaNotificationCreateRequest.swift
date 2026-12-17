import Foundation

public struct BuildBetaNotificationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BuildBetaNotificationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .buildBetaNotifications

        public var relationships: Relationships

        public init(
            type: `Type` = .buildBetaNotifications,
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

extension BuildBetaNotificationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildBetaNotifications
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var build: Build

        public init(build: Build) {
            self.build = build
        }

        private enum CodingKeys: String, CodingKey {
            case build
        }
    }
}

extension BuildBetaNotificationCreateRequest.DataValue.Relationships {
    public struct Build: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BuildBetaNotificationCreateRequest.DataValue.Relationships.Build {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .builds

        public var id: String

        public init(
            type: `Type` = .builds,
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

extension BuildBetaNotificationCreateRequest.DataValue.Relationships.Build.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}
