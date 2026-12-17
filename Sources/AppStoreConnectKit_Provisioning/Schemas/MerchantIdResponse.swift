import Foundation
import AppStoreConnectKit_Core

public struct MerchantIdResponse: Hashable, Codable, Sendable {
    public var data: MerchantId

    public var included: [Certificate]?

    public var links: DocumentLinks

    public init(
        data: MerchantId,
        included: [Certificate]? = nil,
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
