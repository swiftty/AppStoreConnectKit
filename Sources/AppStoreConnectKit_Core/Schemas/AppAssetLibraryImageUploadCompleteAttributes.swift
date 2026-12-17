import Foundation

public struct AppAssetLibraryImageUploadCompleteAttributes: Hashable, Codable, Sendable {
    public var category: AppAssetLibraryAssetCategory?

    public var createdDate: String?

    public var lastModifiedDate: String?

    public var fileName: String?

    public var fileSize: Int?

    public var imageAsset: ImageAsset?

    public var referenceName: String?

    public var specId: String?

    public var state: AppAssetLibraryAssetState

    public var stateDetails: [StateDetail]?

    public var uploadOperations: [UploadOperation]?

    public init(
        category: AppAssetLibraryAssetCategory? = nil,
        createdDate: String? = nil,
        lastModifiedDate: String? = nil,
        fileName: String? = nil,
        fileSize: Int? = nil,
        imageAsset: ImageAsset? = nil,
        referenceName: String? = nil,
        specId: String? = nil,
        state: AppAssetLibraryAssetState,
        stateDetails: [StateDetail]? = nil,
        uploadOperations: [UploadOperation]? = nil
    ) {
        self.category = category
        self.createdDate = createdDate
        self.lastModifiedDate = lastModifiedDate
        self.fileName = fileName
        self.fileSize = fileSize
        self.imageAsset = imageAsset
        self.referenceName = referenceName
        self.specId = specId
        self.state = state
        self.stateDetails = stateDetails
        self.uploadOperations = uploadOperations
    }

    private enum CodingKeys: String, CodingKey {
        case category
        case createdDate
        case lastModifiedDate
        case fileName
        case fileSize
        case imageAsset
        case referenceName
        case specId
        case state
        case stateDetails
        case uploadOperations
    }
}
