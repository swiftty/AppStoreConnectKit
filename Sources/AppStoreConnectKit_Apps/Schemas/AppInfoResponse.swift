import Foundation
import AppStoreConnectKit_Core

public struct AppInfoResponse: Hashable, Codable, Sendable {
    public var data: AppInfo

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: AppInfo,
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

extension AppInfoResponse {
    public enum Included: Hashable, Codable, Sendable {
        case ageRatingDeclaration(AgeRatingDeclaration)

        case appCategory(AppCategory)

        case appInfoLocalization(AppInfoLocalization)

        case app(App)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .ageRatingDeclaration(try AgeRatingDeclaration(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appCategory(try AppCategory(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appInfoLocalization(try AppInfoLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .app(try App(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .ageRatingDeclaration(let value):
                try value.encode(to: encoder)
            case .appCategory(let value):
                try value.encode(to: encoder)
            case .appInfoLocalization(let value):
                try value.encode(to: encoder)
            case .app(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
