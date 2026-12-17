import Foundation

public struct CiBranchStartCondition: Hashable, Codable, Sendable {
    public var source: CiBranchPatterns?

    public var filesAndFoldersRule: CiFilesAndFoldersRule?

    public var autoCancel: Bool?

    public init(
        source: CiBranchPatterns? = nil,
        filesAndFoldersRule: CiFilesAndFoldersRule? = nil,
        autoCancel: Bool? = nil
    ) {
        self.source = source
        self.filesAndFoldersRule = filesAndFoldersRule
        self.autoCancel = autoCancel
    }

    private enum CodingKeys: String, CodingKey {
        case source
        case filesAndFoldersRule
        case autoCancel
    }
}
