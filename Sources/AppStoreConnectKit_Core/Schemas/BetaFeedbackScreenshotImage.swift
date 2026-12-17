import Foundation

public struct BetaFeedbackScreenshotImage: Hashable, Codable, Sendable {
    public var url: String?

    public var width: Int?

    public var height: Int?

    public var expirationDate: String?

    public init(
        url: String? = nil,
        width: Int? = nil,
        height: Int? = nil,
        expirationDate: String? = nil
    ) {
        self.url = url
        self.width = width
        self.height = height
        self.expirationDate = expirationDate
    }

    private enum CodingKeys: String, CodingKey {
        case url
        case width
        case height
        case expirationDate
    }
}
