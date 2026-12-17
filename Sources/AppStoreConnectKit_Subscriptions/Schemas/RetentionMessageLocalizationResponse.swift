import Foundation
import AppStoreConnectKit_Core

public struct RetentionMessageLocalizationResponse: Hashable, Codable, Sendable {
    public var data: RetentionMessageLocalization

    public var included: [RetentionMessageVersion]?

    public var links: DocumentLinks

    public init(
        data: RetentionMessageLocalization,
        included: [RetentionMessageVersion]? = nil,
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
