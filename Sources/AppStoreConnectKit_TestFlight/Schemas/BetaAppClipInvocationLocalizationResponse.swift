import Foundation
import AppStoreConnectKit_Core

public struct BetaAppClipInvocationLocalizationResponse: Hashable, Codable, Sendable {
    public var data: BetaAppClipInvocationLocalization

    public var links: DocumentLinks

    public init(
        data: BetaAppClipInvocationLocalization,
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
