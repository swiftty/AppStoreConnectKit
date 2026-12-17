import Foundation

public struct ErrorSourcePointer: Hashable, Codable, Sendable {
    public var pointer: String

    public init(pointer: String) {
        self.pointer = pointer
    }

    private enum CodingKeys: String, CodingKey {
        case pointer
    }
}
