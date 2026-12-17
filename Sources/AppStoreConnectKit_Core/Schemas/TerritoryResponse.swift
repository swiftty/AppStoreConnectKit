import Foundation

public struct TerritoryResponse: Hashable, Codable, Sendable {
    public var data: Territory

    public var links: DocumentLinks

    public init(
        data: Territory,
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
