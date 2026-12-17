import Foundation

public struct AlternativeDistributionPackageResponse: Hashable, Codable, Sendable {
    public var data: AlternativeDistributionPackage

    public var included: [AlternativeDistributionPackageVersion]?

    public var links: DocumentLinks

    public init(
        data: AlternativeDistributionPackage,
        included: [AlternativeDistributionPackageVersion]? = nil,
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
