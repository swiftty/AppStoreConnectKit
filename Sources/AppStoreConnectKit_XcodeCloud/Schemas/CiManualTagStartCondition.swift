import Foundation

public struct CiManualTagStartCondition: Hashable, Codable, Sendable {
    public var source: CiTagPatterns?

    public init(source: CiTagPatterns? = nil) {
        self.source = source
    }

    private enum CodingKeys: String, CodingKey {
        case source
    }
}
