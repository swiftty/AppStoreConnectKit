import Foundation

public struct GameCenterVersionState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
    public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
    public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
    public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
    public static var developerRejected: Self { Self(rawValue: "DEVELOPER_REJECTED") }
    public static var rejected: Self { Self(rawValue: "REJECTED") }
    public static var accepted: Self { Self(rawValue: "ACCEPTED") }
    public static var pendingRelease: Self { Self(rawValue: "PENDING_RELEASE") }
    public static var live: Self { Self(rawValue: "LIVE") }
    public static var replacedWithNewVersion: Self { Self(rawValue: "REPLACED_WITH_NEW_VERSION") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
