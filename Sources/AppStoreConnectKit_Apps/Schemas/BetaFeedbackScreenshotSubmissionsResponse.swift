import Foundation
import AppStoreConnectKit_Core

public struct BetaFeedbackScreenshotSubmissionsResponse: Hashable, Codable, Sendable {
    public var data: [BetaFeedbackScreenshotSubmission]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [BetaFeedbackScreenshotSubmission],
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

extension BetaFeedbackScreenshotSubmissionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case betaTester(BetaTester)

        case build(Build)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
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
            case .betaTester(let value):
                try value.encode(to: encoder)
            case .build(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
