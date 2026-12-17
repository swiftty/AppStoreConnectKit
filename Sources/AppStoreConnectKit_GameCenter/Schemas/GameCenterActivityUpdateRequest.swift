import Foundation
import AppStoreConnectKit_Core

public struct GameCenterActivityUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterActivityUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivities

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterActivities,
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

extension GameCenterActivityUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivities
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public var playStyle: PlayStyle?

        public var minimumPlayersCount: Int?

        public var maximumPlayersCount: Int?

        public var supportsPartyCode: Bool?

        public var archived: Bool?

        public var properties: StringToStringMap?

        public init(
            referenceName: String? = nil,
            playStyle: PlayStyle? = nil,
            minimumPlayersCount: Int? = nil,
            maximumPlayersCount: Int? = nil,
            supportsPartyCode: Bool? = nil,
            archived: Bool? = nil,
            properties: StringToStringMap? = nil
        ) {
            self.referenceName = referenceName
            self.playStyle = playStyle
            self.minimumPlayersCount = minimumPlayersCount
            self.maximumPlayersCount = maximumPlayersCount
            self.supportsPartyCode = supportsPartyCode
            self.archived = archived
            self.properties = properties
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case playStyle
            case minimumPlayersCount
            case maximumPlayersCount
            case supportsPartyCode
            case archived
            case properties
        }
    }
}

extension GameCenterActivityUpdateRequest.DataValue.Attributes {
    public struct PlayStyle: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var asynchronous: Self { Self(rawValue: "ASYNCHRONOUS") }
        public static var synchronous: Self { Self(rawValue: "SYNCHRONOUS") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
