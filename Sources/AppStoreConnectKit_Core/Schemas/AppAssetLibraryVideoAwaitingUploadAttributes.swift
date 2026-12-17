import Foundation

public struct AppAssetLibraryVideoAwaitingUploadAttributes: Hashable, Codable, Sendable {
    public var category: AppAssetLibraryAssetCategory?

    public var createdDate: String?

    public var lastModifiedDate: String?

    public var fileName: String?

    public var fileSize: Int?

    public var previewFrameImage: PreviewFrameImage?

    public var previewFrameTimeCode: String?

    public var referenceName: String?

    public var specId: String?

    public var state: AppAssetLibraryAssetState

    public var stateDetails: [StateDetail]?

    public var videoAsset: URL?

    public var uploadOperations: [UploadOperation]?

    public init(
        category: AppAssetLibraryAssetCategory? = nil,
        createdDate: String? = nil,
        lastModifiedDate: String? = nil,
        fileName: String? = nil,
        fileSize: Int? = nil,
        previewFrameImage: PreviewFrameImage? = nil,
        previewFrameTimeCode: String? = nil,
        referenceName: String? = nil,
        specId: String? = nil,
        state: AppAssetLibraryAssetState,
        stateDetails: [StateDetail]? = nil,
        videoAsset: URL? = nil,
        uploadOperations: [UploadOperation]? = nil
    ) {
        self.category = category
        self.createdDate = createdDate
        self.lastModifiedDate = lastModifiedDate
        self.fileName = fileName
        self.fileSize = fileSize
        self.previewFrameImage = previewFrameImage
        self.previewFrameTimeCode = previewFrameTimeCode
        self.referenceName = referenceName
        self.specId = specId
        self.state = state
        self.stateDetails = stateDetails
        self.videoAsset = videoAsset
        self.uploadOperations = uploadOperations
    }

    private enum CodingKeys: String, CodingKey {
        case category
        case createdDate
        case lastModifiedDate
        case fileName
        case fileSize
        case previewFrameImage
        case previewFrameTimeCode
        case referenceName
        case specId
        case state
        case stateDetails
        case videoAsset
        case uploadOperations
    }
}
