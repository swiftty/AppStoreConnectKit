import Foundation
import AppStoreConnectKit_Core

public struct BetaLicenseAgreementResponse: Hashable, Codable, Sendable {
    public var data: BetaLicenseAgreement

    public var included: [App]?

    public var links: DocumentLinks

    public init(
        data: BetaLicenseAgreement,
        included: [App]? = nil,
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
