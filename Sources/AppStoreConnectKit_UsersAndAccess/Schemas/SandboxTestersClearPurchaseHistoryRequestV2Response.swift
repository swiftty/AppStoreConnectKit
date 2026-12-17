import Foundation
import AppStoreConnectKit_Core

public struct SandboxTestersClearPurchaseHistoryRequestV2Response: Hashable, Codable, Sendable {
    public var data: SandboxTestersClearPurchaseHistoryRequestV2

    public var links: DocumentLinks

    public init(
        data: SandboxTestersClearPurchaseHistoryRequestV2,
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
