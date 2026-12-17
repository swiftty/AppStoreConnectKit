import Foundation
import AppStoreConnectKit_Core

public struct BetaBuildLocalizationResponse: Hashable, Codable, Sendable {
    public var data: BetaBuildLocalization

    public var included: [Build]?

    public var links: DocumentLinks

    public init(
        data: BetaBuildLocalization,
        included: [Build]? = nil,
        links: DocumentLinks
    ) {
        self.data = data
        self.included = included
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
    }
}
