import Foundation
import AppStoreConnectKit_Core

public struct AppScreenshotResponse: Hashable, Codable, Sendable {
    public var data: AppScreenshot

    public var included: [AppScreenshotSet]?

    public var links: DocumentLinks

    public init(
        data: AppScreenshot,
        included: [AppScreenshotSet]? = nil,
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
