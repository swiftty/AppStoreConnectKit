import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingTestRequestInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterMatchmakingTestRequests

    public var id: String?

    public var attributes: Attributes?

    public var relationships: Relationships?

    public init(
        type: `Type` = .gameCenterMatchmakingTestRequests,
        id: String? = nil,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
    }
}

extension GameCenterMatchmakingTestRequestInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingTestRequests
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var requestName: String?

        public var secondsInQueue: Int?

        public var locale: Locale?

        public var location: Location?

        public var minPlayers: Int?

        public var maxPlayers: Int?

        public var playerCount: Int?

        public var bundleId: String?

        public var platform: Platform?

        public var appVersion: String?

        public init(
            requestName: String? = nil,
            secondsInQueue: Int? = nil,
            locale: Locale? = nil,
            location: Location? = nil,
            minPlayers: Int? = nil,
            maxPlayers: Int? = nil,
            playerCount: Int? = nil,
            bundleId: String? = nil,
            platform: Platform? = nil,
            appVersion: String? = nil
        ) {
            self.requestName = requestName
            self.secondsInQueue = secondsInQueue
            self.locale = locale
            self.location = location
            self.minPlayers = minPlayers
            self.maxPlayers = maxPlayers
            self.playerCount = playerCount
            self.bundleId = bundleId
            self.platform = platform
            self.appVersion = appVersion
        }

        private enum CodingKeys: String, CodingKey {
            case requestName
            case secondsInQueue
            case locale
            case location
            case minPlayers
            case maxPlayers
            case playerCount
            case bundleId
            case platform
            case appVersion
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var matchmakingPlayerProperties: MatchmakingPlayerProperties?

        public init(matchmakingPlayerProperties: MatchmakingPlayerProperties? = nil) {
            self.matchmakingPlayerProperties = matchmakingPlayerProperties
        }

        private enum CodingKeys: String, CodingKey {
            case matchmakingPlayerProperties
        }
    }
}

extension GameCenterMatchmakingTestRequestInlineCreate.Attributes {
    public struct Locale: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var arSa: Self { Self(rawValue: "AR-SA") }
        public static var caEs: Self { Self(rawValue: "CA-ES") }
        public static var csCz: Self { Self(rawValue: "CS-CZ") }
        public static var daDk: Self { Self(rawValue: "DA-DK") }
        public static var deDe: Self { Self(rawValue: "DE-DE") }
        public static var elGr: Self { Self(rawValue: "EL-GR") }
        public static var enAu: Self { Self(rawValue: "EN-AU") }
        public static var enGb: Self { Self(rawValue: "EN-GB") }
        public static var enUs: Self { Self(rawValue: "EN-US") }
        public static var enKy: Self { Self(rawValue: "EN-KY") }
        public static var esEs: Self { Self(rawValue: "ES-ES") }
        public static var esMx: Self { Self(rawValue: "ES-MX") }
        public static var fiFi: Self { Self(rawValue: "FI-FI") }
        public static var frCa: Self { Self(rawValue: "FR-CA") }
        public static var frFr: Self { Self(rawValue: "FR-FR") }
        public static var hiIn: Self { Self(rawValue: "HI-IN") }
        public static var hrHr: Self { Self(rawValue: "HR-HR") }
        public static var huHu: Self { Self(rawValue: "HU-HU") }
        public static var iDID: Self { Self(rawValue: "ID-ID") }
        public static var itIt: Self { Self(rawValue: "IT-IT") }
        public static var iwIl: Self { Self(rawValue: "IW-IL") }
        public static var jaJp: Self { Self(rawValue: "JA-JP") }
        public static var koKr: Self { Self(rawValue: "KO-KR") }
        public static var msMy: Self { Self(rawValue: "MS-MY") }
        public static var nlNl: Self { Self(rawValue: "NL-NL") }
        public static var noNo: Self { Self(rawValue: "NO-NO") }
        public static var plPl: Self { Self(rawValue: "PL-PL") }
        public static var ptBr: Self { Self(rawValue: "PT-BR") }
        public static var ptPt: Self { Self(rawValue: "PT-PT") }
        public static var roRo: Self { Self(rawValue: "RO-RO") }
        public static var ruRu: Self { Self(rawValue: "RU-RU") }
        public static var skSk: Self { Self(rawValue: "SK-SK") }
        public static var svSe: Self { Self(rawValue: "SV-SE") }
        public static var thTh: Self { Self(rawValue: "TH-TH") }
        public static var trTr: Self { Self(rawValue: "TR-TR") }
        public static var ukUa: Self { Self(rawValue: "UK-UA") }
        public static var zhCn: Self { Self(rawValue: "ZH-CN") }
        public static var zhTw: Self { Self(rawValue: "ZH-TW") }
        public static var zhHk: Self { Self(rawValue: "ZH-HK") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension GameCenterMatchmakingTestRequestInlineCreate.Relationships {
    public struct MatchmakingPlayerProperties: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterMatchmakingTestRequestInlineCreate.Relationships.MatchmakingPlayerProperties {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterMatchmakingTestPlayerProperties

        public var id: String

        public init(
            type: `Type` = .gameCenterMatchmakingTestPlayerProperties,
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

extension GameCenterMatchmakingTestRequestInlineCreate.Relationships.MatchmakingPlayerProperties.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterMatchmakingTestPlayerProperties
    }
}
