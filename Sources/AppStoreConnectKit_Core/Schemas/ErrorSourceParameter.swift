import Foundation

public struct ErrorSourceParameter: Hashable, Codable, Sendable {
    public var parameter: String

    public init(parameter: String) {
        self.parameter = parameter
    }

    private enum CodingKeys: String, CodingKey {
        case parameter
    }
}
