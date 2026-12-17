import Foundation

public struct RetentionOfferPriceInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .retentionOfferPrices

    public var id: String?

    public init(
        type: `Type` = .retentionOfferPrices,
        id: String? = nil
    ) {
        self.type = type
        self.id = id
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
    }
}

extension RetentionOfferPriceInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionOfferPrices
    }
}
