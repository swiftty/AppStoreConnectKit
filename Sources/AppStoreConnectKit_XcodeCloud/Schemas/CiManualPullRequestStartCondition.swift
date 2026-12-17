import Foundation

public struct CiManualPullRequestStartCondition: Hashable, Codable, Sendable {
    public var source: CiBranchPatterns?

    public var destination: CiBranchPatterns?

    public init(
        source: CiBranchPatterns? = nil,
        destination: CiBranchPatterns? = nil
    ) {
        self.source = source
        self.destination = destination
    }

    private enum CodingKeys: String, CodingKey {
        case source
        case destination
    }
}
