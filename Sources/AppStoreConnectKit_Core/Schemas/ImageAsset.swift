import Foundation

public struct ImageAsset: Hashable, Codable, Sendable {
    public var templateUrl: String?

    public var width: Int?

    public var height: Int?

    public init(
        templateUrl: String? = nil,
        width: Int? = nil,
        height: Int? = nil
    ) {
        self.templateUrl = templateUrl
        self.width = width
        self.height = height
    }

    private enum CodingKeys: String, CodingKey {
        case templateUrl
        case width
        case height
    }
}
