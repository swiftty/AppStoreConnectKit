import Foundation

public struct BetaTesterBetaGroupsLinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaTesterBetaGroupsLinkagesRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaGroups

        public var id: String

        public init(
            type: `Type` = .betaGroups,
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

extension BetaTesterBetaGroupsLinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaGroups
    }
}
