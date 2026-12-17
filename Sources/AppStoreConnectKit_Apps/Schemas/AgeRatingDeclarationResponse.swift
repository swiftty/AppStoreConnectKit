import Foundation
import AppStoreConnectKit_Core

public struct AgeRatingDeclarationResponse: Hashable, Codable, Sendable {
    public var data: AgeRatingDeclaration

    public var links: DocumentLinks

    public init(
        data: AgeRatingDeclaration,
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
