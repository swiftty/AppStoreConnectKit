import Foundation

public struct AppPromotedPurchasesLinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppPromotedPurchasesLinkagesRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .promotedPurchases

        public var id: String

        public init(
            type: `Type` = .promotedPurchases,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension AppPromotedPurchasesLinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case promotedPurchases
    }
}
