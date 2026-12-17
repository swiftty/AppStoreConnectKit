import Foundation

public struct CiStartConditionFileMatcher: Hashable, Codable, Sendable {
    public var directory: String?

    public var fileExtension: String?

    public var fileName: String?

    public init(
        directory: String? = nil,
        fileExtension: String? = nil,
        fileName: String? = nil
    ) {
        self.directory = directory
        self.fileExtension = fileExtension
        self.fileName = fileName
    }

    private enum CodingKeys: String, CodingKey {
        case directory
        case fileExtension
        case fileName
    }
}
