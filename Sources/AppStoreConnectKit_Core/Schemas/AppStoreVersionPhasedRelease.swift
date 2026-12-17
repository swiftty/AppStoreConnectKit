import Foundation

public struct AppStoreVersionPhasedRelease: Hashable, Codable, Sendable {
    public var type: `Type` = .appStoreVersionPhasedReleases

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appStoreVersionPhasedReleases,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension AppStoreVersionPhasedRelease {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionPhasedReleases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var phasedReleaseState: PhasedReleaseState?

        public var startDate: String?

        public var totalPauseDuration: Int?

        public var currentDayNumber: Int?

        public init(
            phasedReleaseState: PhasedReleaseState? = nil,
            startDate: String? = nil,
            totalPauseDuration: Int? = nil,
            currentDayNumber: Int? = nil
        ) {
            self.phasedReleaseState = phasedReleaseState
            self.startDate = startDate
            self.totalPauseDuration = totalPauseDuration
            self.currentDayNumber = currentDayNumber
        }

        private enum CodingKeys: String, CodingKey {
            case phasedReleaseState
            case startDate
            case totalPauseDuration
            case currentDayNumber
        }
    }
}
