import Foundation
import AppStoreConnectKit_Core

public struct BetaLicenseAgreementWithoutIncludesResponse: Hashable, Codable, Sendable {
    public var data: BetaLicenseAgreement

    public var links: DocumentLinks

    public init(
        data: BetaLicenseAgreement,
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
