import Foundation

public struct CiTestDestination: Hashable, Codable, Sendable {
    public var deviceTypeName: String?

    public var deviceTypeIdentifier: String?

    public var runtimeName: String?

    public var runtimeIdentifier: String?

    public var kind: CiTestDestinationKind?

    public init(
        deviceTypeName: String? = nil,
        deviceTypeIdentifier: String? = nil,
        runtimeName: String? = nil,
        runtimeIdentifier: String? = nil,
        kind: CiTestDestinationKind? = nil
    ) {
        self.deviceTypeName = deviceTypeName
        self.deviceTypeIdentifier = deviceTypeIdentifier
        self.runtimeName = runtimeName
        self.runtimeIdentifier = runtimeIdentifier
        self.kind = kind
    }

    private enum CodingKeys: String, CodingKey {
        case deviceTypeName
        case deviceTypeIdentifier
        case runtimeName
        case runtimeIdentifier
        case kind
    }
}
