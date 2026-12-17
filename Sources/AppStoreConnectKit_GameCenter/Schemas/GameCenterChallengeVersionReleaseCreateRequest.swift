import Foundation

public struct GameCenterChallengeVersionReleaseCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterChallengeVersionReleaseCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallengeVersionReleases

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterChallengeVersionReleases,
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

extension GameCenterChallengeVersionReleaseCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeVersionReleases
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterDetail: GameCenterDetail

        public var version: Version

        public init(
            gameCenterDetail: GameCenterDetail,
            version: Version
        ) {
            self.gameCenterDetail = gameCenterDetail
            self.version = version
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterDetail
            case version
        }
    }
}

extension GameCenterChallengeVersionReleaseCreateRequest.DataValue.Relationships {
    public struct GameCenterDetail: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Version: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterChallengeVersionReleaseCreateRequest.DataValue.Relationships.GameCenterDetail {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterDetails

        public var id: String

        public init(
            type: `Type` = .gameCenterDetails,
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

extension GameCenterChallengeVersionReleaseCreateRequest.DataValue.Relationships.GameCenterDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }
}

extension GameCenterChallengeVersionReleaseCreateRequest.DataValue.Relationships.Version {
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

extension GameCenterChallengeVersionReleaseCreateRequest.DataValue.Relationships.Version.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeVersions
    }
}
