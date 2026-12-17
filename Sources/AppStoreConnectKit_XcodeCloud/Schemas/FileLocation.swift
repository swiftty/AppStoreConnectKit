import Foundation

public struct FileLocation: Hashable, Codable, Sendable {
    public var path: String?

    public var lineNumber: Int?

    public init(
        path: String? = nil,
        lineNumber: Int? = nil
    ) {
        self.path = path
        self.lineNumber = lineNumber
    }

    private enum CodingKeys: String, CodingKey {
        case path
        case lineNumber
    }
}
