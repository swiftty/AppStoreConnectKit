import Foundation

public struct BetaGroupBetaTestersLinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaGroupBetaTestersLinkagesRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaTesters

        public var id: String

        public init(
            type: `Type` = .betaTesters,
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

extension BetaGroupBetaTestersLinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaTesters
    }
}
