import Foundation
import AppStoreConnectKit_Core

public struct BetaGroupsResponse: Hashable, Codable, Sendable {
    public var data: [BetaGroup]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [BetaGroup],
        included: [Included]? = nil,
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.included = included
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
        case meta
    }
}

extension BetaGroupsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case app(App)

        case betaRecruitmentCriterion(BetaRecruitmentCriterion)

        case betaTester(BetaTester)

        case build(Build)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .app(try App(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .betaRecruitmentCriterion(try BetaRecruitmentCriterion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .betaTester(try BetaTester(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .build(try Build(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .app(let value):
                try value.encode(to: encoder)
            case .betaRecruitmentCriterion(let value):
                try value.encode(to: encoder)
            case .betaTester(let value):
                try value.encode(to: encoder)
            case .build(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
