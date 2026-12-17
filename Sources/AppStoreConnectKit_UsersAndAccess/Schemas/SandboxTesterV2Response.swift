import Foundation
import AppStoreConnectKit_Core

public struct SandboxTesterV2Response: Hashable, Codable, Sendable {
    public var data: SandboxTesterV2

    public var links: DocumentLinks

    public init(
        data: SandboxTesterV2,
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
