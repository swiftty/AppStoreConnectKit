import Foundation
import AppStoreConnectKit_Core

public struct ProfileResponse: Hashable, Codable, Sendable {
    public var data: Profile

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: Profile,
        included: [Included]? = nil,
        links: DocumentLinks
    ) {
        self.data = data
        self.included = included
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
    }
}

extension ProfileResponse {
    public enum Included: Hashable, Codable, Sendable {
        case bundleId(BundleId)

        case certificate(Certificate)

        case device(Device)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .bundleId(try BundleId(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .certificate(try Certificate(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .device(try Device(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .bundleId(let value):
                try value.encode(to: encoder)
            case .certificate(let value):
                try value.encode(to: encoder)
            case .device(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
