import Foundation

public struct GameCenterChallengeImageCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterChallengeImageCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallengeImages

        public var attributes: Attributes

        public var relationships: Relationships?

        public init(
            type: `Type` = .gameCenterChallengeImages,
            attributes: Attributes,
            relationships: Relationships? = nil
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension GameCenterChallengeImageCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeImages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var fileSize: Int

        public var fileName: String

        public init(
            fileSize: Int,
            fileName: String
        ) {
            self.fileSize = fileSize
            self.fileName = fileName
        }

        private enum CodingKeys: String, CodingKey {
            case fileSize
            case fileName
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var localization: Localization?

        public var version: Version?

        public init(
            localization: Localization? = nil,
            version: Version? = nil
        ) {
            self.localization = localization
            self.version = version
        }

        private enum CodingKeys: String, CodingKey {
            case localization
            case version
        }
    }
}

extension GameCenterChallengeImageCreateRequest.DataValue.Relationships {
    public struct Localization: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Version: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterChallengeImageCreateRequest.DataValue.Relationships.Localization {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallengeLocalizations

        public var id: String

        public init(
            type: `Type` = .gameCenterChallengeLocalizations,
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

extension GameCenterChallengeImageCreateRequest.DataValue.Relationships.Localization.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeLocalizations
    }
}

extension GameCenterChallengeImageCreateRequest.DataValue.Relationships.Version {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallengeVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterChallengeVersions,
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

extension GameCenterChallengeImageCreateRequest.DataValue.Relationships.Version.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeVersions
    }
}
