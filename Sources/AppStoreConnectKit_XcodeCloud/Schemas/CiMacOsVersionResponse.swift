import Foundation
import AppStoreConnectKit_Core

public struct CiMacOsVersionResponse: Hashable, Codable, Sendable {
    public var data: CiMacOsVersion

    public var included: [CiXcodeVersion]?

    public var links: DocumentLinks

    public init(
        data: CiMacOsVersion,
        included: [CiXcodeVersion]? = nil,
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
