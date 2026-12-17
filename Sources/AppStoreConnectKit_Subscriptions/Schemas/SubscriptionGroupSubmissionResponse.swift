import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionGroupSubmissionResponse: Hashable, Codable, Sendable {
    public var data: SubscriptionGroupSubmission

    public var links: DocumentLinks

    public init(
        data: SubscriptionGroupSubmission,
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
