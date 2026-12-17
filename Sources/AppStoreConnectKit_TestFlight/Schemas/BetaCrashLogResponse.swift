import Foundation
import AppStoreConnectKit_Core

public struct BetaCrashLogResponse: Hashable, Codable, Sendable {
    public var data: BetaCrashLog

    public var links: DocumentLinks

    public init(
        data: BetaCrashLog,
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
