import Foundation
import AppStoreConnectKit_Core

public struct BetaCrashLog: Hashable, Codable, Sendable {
    public var type: `Type` = .betaCrashLogs

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaCrashLogs,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension BetaCrashLog {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaCrashLogs
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var logText: String?

        public init(logText: String? = nil) {
            self.logText = logText
        }

        private enum CodingKeys: String, CodingKey {
            case logText
        }
    }
}
