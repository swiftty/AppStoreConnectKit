import Foundation

public struct CiTagStartCondition: Hashable, Codable, Sendable {
    public var source: CiTagPatterns?

    public var filesAndFoldersRule: CiFilesAndFoldersRule?

    public var autoCancel: Bool?

    public init(
        source: CiTagPatterns? = nil,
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
