import Foundation
import AppStoreConnectKit_Core

public struct SandboxTestersClearPurchaseHistoryRequestV2: Hashable, Codable, Sendable {
    public var type: `Type` = .sandboxTestersClearPurchaseHistoryRequest

    public var id: String

    public var links: ResourceLinks?

    public init(
        type: `Type` = .sandboxTestersClearPurchaseHistoryRequest,
        id: String,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case links
    }
}

extension SandboxTestersClearPurchaseHistoryRequestV2 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case sandboxTestersClearPurchaseHistoryRequest
    }
}
