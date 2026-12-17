import Foundation
import AppStoreConnectKit_Core

public struct AppInfoLocalizationResponse: Hashable, Codable, Sendable {
    public var data: AppInfoLocalization

    public var included: [AppInfo]?

    public var links: DocumentLinks

    public init(
        data: AppInfoLocalization,
        included: [AppInfo]? = nil,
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
