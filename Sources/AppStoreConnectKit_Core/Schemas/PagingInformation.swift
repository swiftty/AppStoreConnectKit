import Foundation

public struct PagingInformation: Hashable, Codable, Sendable {
    public var paging: Paging

    public init(paging: Paging) {
        self.paging = paging
    }

    private enum CodingKeys: String, CodingKey {
        case paging
    }
}

extension PagingInformation {
    public struct Paging: Hashable, Codable, Sendable {
        public var total: Int?

        public var limit: Int

        public var nextCursor: String?

        public init(
            total: Int? = nil,
            limit: Int,
            nextCursor: String? = nil
        ) {
            self.total = total
            self.limit = limit
            self.nextCursor = nextCursor
        }

        private enum CodingKeys: String, CodingKey {
            case total
            case limit
            case nextCursor
        }
    }
}
