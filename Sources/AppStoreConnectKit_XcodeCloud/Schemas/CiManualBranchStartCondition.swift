import Foundation

public struct CiManualBranchStartCondition: Hashable, Codable, Sendable {
    public var source: CiBranchPatterns?

    public init(source: CiBranchPatterns? = nil) {
        self.source = source
    }

    private enum CodingKeys: String, CodingKey {
        case source
    }
}
