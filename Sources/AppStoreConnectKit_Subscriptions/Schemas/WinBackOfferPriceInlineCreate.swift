import Foundation

public struct WinBackOfferPriceInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .winBackOfferPrices

    public var id: String?

    public init(
        type: `Type` = .winBackOfferPrices,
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

extension WinBackOfferPriceInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case winBackOfferPrices
    }
}
