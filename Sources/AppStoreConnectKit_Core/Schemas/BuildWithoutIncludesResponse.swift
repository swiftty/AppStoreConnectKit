import Foundation

public struct BuildWithoutIncludesResponse: Hashable, Codable, Sendable {
    public var data: Build

    public var links: DocumentLinks

    public init(
        data: Build,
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
