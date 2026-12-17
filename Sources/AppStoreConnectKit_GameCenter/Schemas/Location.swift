import Foundation

public struct Location: Hashable, Codable, Sendable {
    public var latitude: Double?

    public var longitude: Double?

    public init(
        latitude: Double? = nil,
        longitude: Double? = nil
    ) {
        self.latitude = latitude
        self.longitude = longitude
    }

    private enum CodingKeys: String, CodingKey {
        case latitude
        case longitude
    }
}
