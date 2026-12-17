import Foundation
import AppStoreConnectKit_Core

public struct DeviceFamilyOsVersionFilter: Hashable, Codable, Sendable {
    public var deviceFamily: DeviceFamily?

    public var minimumOsInclusive: String?

    public var maximumOsInclusive: String?

    public init(
        deviceFamily: DeviceFamily? = nil,
        minimumOsInclusive: String? = nil,
        maximumOsInclusive: String? = nil
    ) {
        self.deviceFamily = deviceFamily
        self.minimumOsInclusive = minimumOsInclusive
        self.maximumOsInclusive = maximumOsInclusive
    }

    private enum CodingKeys: String, CodingKey {
        case deviceFamily
        case minimumOsInclusive
        case maximumOsInclusive
    }
}
