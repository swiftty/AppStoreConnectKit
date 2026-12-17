import Foundation

public struct CiPullRequestStartCondition: Hashable, Codable, Sendable {
    public var source: CiBranchPatterns?

    public var destination: CiBranchPatterns?

    public var filesAndFoldersRule: CiFilesAndFoldersRule?

    public var autoCancel: Bool?

    public init(
        source: CiBranchPatterns? = nil,
        destination: CiBranchPatterns? = nil,
        filesAndFoldersRule: CiFilesAndFoldersRule? = nil,
        autoCancel: Bool? = nil
    ) {
        self.source = source
        self.destination = destination
        self.filesAndFoldersRule = filesAndFoldersRule
        self.autoCancel = autoCancel
    }

    private enum CodingKeys: String, CodingKey {
        case source
        case destination
        case filesAndFoldersRule
        case autoCancel
    }
}
