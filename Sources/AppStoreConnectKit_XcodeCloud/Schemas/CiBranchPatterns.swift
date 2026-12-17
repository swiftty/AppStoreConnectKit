import Foundation

public struct CiBranchPatterns: Hashable, Codable, Sendable {
    public var isAllMatch: Bool?

    public var patterns: [Patterns]?

    public init(
        isAllMatch: Bool? = nil,
        patterns: [Patterns]? = nil
    ) {
        self.isAllMatch = isAllMatch
        self.patterns = patterns
    }

    private enum CodingKeys: String, CodingKey {
        case isAllMatch
        case patterns
    }
}

extension CiBranchPatterns {
    public struct Patterns: Hashable, Codable, Sendable {
        public var pattern: String?

        public var isPrefix: Bool?

        public init(
            pattern: String? = nil,
            isPrefix: Bool? = nil
        ) {
            self.pattern = pattern
            self.isPrefix = isPrefix
        }

        private enum CodingKeys: String, CodingKey {
            case pattern
            case isPrefix
        }
    }
}
