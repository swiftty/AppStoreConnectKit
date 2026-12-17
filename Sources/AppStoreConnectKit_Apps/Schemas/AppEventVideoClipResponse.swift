import Foundation
import AppStoreConnectKit_Core

public struct AppEventVideoClipResponse: Hashable, Codable, Sendable {
    public var data: AppEventVideoClip

    public var included: [AppEventLocalization]?

    public var links: DocumentLinks

    public init(
        data: AppEventVideoClip,
        included: [AppEventLocalization]? = nil,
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
