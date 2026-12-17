import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKit_Core

/// Uploads the parts of an asset (a screenshot, a preview, an attachment, ...)
/// to App Store Connect.
///
/// A reservation made through an App Store Connect endpoint returns
/// ``UploadOperation`` values that describe how to upload the asset. Pass them
/// to ``upload(_:data:)`` or ``upload(_:fileURL:)`` to upload every part, then
/// commit the reservation with the checksum from ``md5(of:)`` or
/// ``md5(ofFileAt:)``.
///
/// The whole workflow is also available as one transaction:
///
/// ```swift
/// let uploader = AssetUploader(configure: { request in
///     request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
/// })
///
/// try await uploader.transaction(data: pngData) { transaction in
///     let reservation = try await transaction.reserve {
///         AppScreenshotsCreateInstance(parameters: ...)
///     }
///     try await transaction.upload(
///         reservation.data.attributes?.uploadOperations ?? []
///     )
///     try await transaction.commit { checksum in
///         AppScreenshotsUpdateInstance(id: reservation.data.id, parameters: ...)
///     }
/// }
/// ```
public struct AssetUploader: Sendable {
    /// Performs a request and returns its body and response.
    typealias Perform = @Sendable (URLRequest) async throws -> (Data, URLResponse)

    /// Performs the upload requests.
    let perform: Perform

    /// The base URL of the App Store Connect API.
    let baseURL: URL

    /// Configures a request before it is sent, e.g. to set an
    /// authorization header.
    let configure: @Sendable (inout URLRequest) throws -> Void

    /// Creates an uploader that performs requests with `perform`.
    public init(
        perform: @escaping @Sendable (URLRequest) async throws -> (Data, URLResponse) = {
            try await URLSession.shared.data(for: $0)
        },
        baseURL: URL = URL(string: "https://api.appstoreconnect.apple.com/")!,
        configure: @escaping @Sendable (inout URLRequest) throws -> Void = { _ in
        }
    ) {
        self.perform = perform
        self.baseURL = baseURL
        self.configure = configure
    }

    /// Uploads `data` with `operations`.
    ///
    /// Each operation uploads the byte range it describes, so the parts are
    /// uploaded one after another.
    ///
    /// ```swift
    /// try await uploader.upload(
    ///     reservation.data.attributes?.uploadOperations ?? [],
    ///     data: pngData
    /// )
    /// ```
    public func upload<Operation: AssetUploadOperation>(
        _ operations: [Operation],
        data: Data
    ) async throws {
        for operation in operations {
            let offset = operation.offset ?? 0
            let length = operation.length ?? data.count - offset
            guard offset >= 0, length >= 0, offset <= data.count,
                length <= data.count - offset
            else {
                throw AssetUploadError.invalidRange(offset: offset, length: length, count: data.count)
            }
            try await upload(operation, data: data.subdata(in: offset ..< offset + length))
        }
    }

    /// Uploads the contents of the file at `fileURL` with `operations`.
    ///
    /// Each operation uploads the byte range it describes, read from the file
    /// when the part is uploaded, so the whole file is never loaded at once.
    ///
    /// ```swift
    /// try await uploader.upload(operations, fileURL: fileURL)
    /// ```
    public func upload<Operation: AssetUploadOperation>(
        _ operations: [Operation],
        fileURL: URL
    ) async throws {
        let handle = try FileHandle(forReadingFrom: fileURL)
        defer {
            try? handle.close()
        }
        let fileSize = Int(try handle.seekToEnd())
        for operation in operations {
            let offset = operation.offset ?? 0
            let length = operation.length ?? fileSize - offset
            guard offset >= 0, length >= 0, offset <= fileSize,
                length <= fileSize - offset
            else {
                throw AssetUploadError.invalidRange(offset: offset, length: length, count: fileSize)
            }
            try handle.seek(toOffset: UInt64(offset))
            guard let part = try handle.read(upToCount: length), part.count == length else {
                throw AssetUploadError.unexpectedEndOfFile(expected: length)
            }
            try await upload(operation, data: part)
        }
    }

    /// Uploads `data` with a single `operation`.
    private func upload(_ operation: some AssetUploadOperation, data: Data) async throws {
        guard let string = operation.url, let url = URL(string: string) else {
            throw AssetUploadError.invalidURL(operation.url)
        }
        var request = URLRequest(url: url)
        request.httpMethod = operation.method ?? "PUT"
        request.httpBody = data
        for header in operation.requestHeaders ?? [] {
            guard let name = header.name, let value = header.value else {
                continue
            }
            request.setValue(value, forHTTPHeaderField: name)
        }
        let (body, response) = try await perform(request)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw AssetUploadError.invalidResponse
        }
        guard (200 ..< 300).contains(httpResponse.statusCode) else {
            throw AssetUploadError.unexpectedStatusCode(
                httpResponse.statusCode,
                responseBody: String(data: body, encoding: .utf8),
            )
        }
    }
}
/// An upload operation that describes how to upload a part of an asset.
///
/// ``UploadOperation`` and ``DeliveryFileUploadOperation`` both describe the
/// parts of an asset upload.
public protocol AssetUploadOperation: Sendable {
    /// The HTTP method of the upload request.
    var method: String? { get }
    /// The URL to upload the part to.
    var url: String? { get }
    /// The length of the part in bytes.
    var length: Int? { get }
    /// The byte offset of the part in the asset.
    var offset: Int? { get }
    /// The headers to send with the upload request.
    var requestHeaders: [HttpHeader]? { get }
}

extension UploadOperation: AssetUploadOperation {}
extension DeliveryFileUploadOperation: AssetUploadOperation {}
extension AssetUploader {
    /// Sends the endpoint returned by `makeEndpoint` and returns its response.
    ///
    /// The request is configured with ``configure`` before it is sent, so
    /// this is also where an `Authorization` header is set.
    ///
    /// ```swift
    /// let screenshot = try await uploader.send {
    ///     AppScreenshotsGetInstance(id: id)
    /// }
    /// ```
    public func send<E: Endpoint>(
        _ makeEndpoint: @Sendable () throws -> E
    ) async throws -> E.Response {
        let endpoint = try makeEndpoint()
        guard var request = try URLRequest(endpoint: endpoint, baseURL: baseURL) else {
            throw AssetUploadError.invalidRequest(endpoint.path)
        }
        try configure(&request)
        let (data, response) = try await perform(request)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw AssetUploadError.invalidResponse
        }
        return try endpoint.response(from: data, urlResponse: httpResponse)
    }
}
extension AssetUploader {
    /// Runs `body` as one asset upload transaction.
    ///
    /// The transaction shares this uploader's configuration and tracks
    /// the asset data, so its `commit` gets the checksum of the asset.
    ///
    /// ```swift
    /// try await uploader.transaction(data: pngData) { transaction in
    ///     let reservation = try await transaction.reserve { createEndpoint }
    ///     try await transaction.upload(
    ///         reservation.data.attributes?.uploadOperations ?? []
    ///     )
    ///     try await transaction.commit { checksum in
    ///         updateEndpoint(checksum: checksum)
    ///     }
    /// }
    /// ```
    public func transaction<Result>(
        data: Data,
        _ body: @Sendable (Transaction) async throws -> Result
    ) async throws -> Result {
        try await body(Transaction(uploader: self, data: data))
    }
}
extension AssetUploader {
    /// The steps of one asset upload.
    public struct Transaction: Sendable {
        /// The uploader that performs requests.
        let uploader: AssetUploader

        /// The asset being uploaded.
        let data: Data

        /// Creates a transaction of `data` performed by `uploader`.
        init(uploader: AssetUploader, data: Data) {
            self.uploader = uploader
            self.data = data
        }

        /// Makes an asset reservation with a create endpoint.
        ///
        /// ```swift
        /// let reservation = try await transaction.reserve {
        ///     AppScreenshotsCreateInstance(parameters: ...)
        /// }
        /// let id = reservation.data.id
        /// let operations = reservation.data.attributes?.uploadOperations ?? []
        /// ```
        public func reserve<E: Endpoint>(
            _ makeEndpoint: @Sendable () throws -> E
        ) async throws -> E.Response {
            try await uploader.send(makeEndpoint)
        }

        /// Uploads the asset with the reservation's upload operations.
        ///
        /// ```swift
        /// try await transaction.upload(operations)
        /// ```
        public func upload<Operation: AssetUploadOperation>(
            _ operations: [Operation]
        ) async throws {
            try await uploader.upload(operations, data: data)
        }
    }
}
extension AssetUploader.Transaction {
    /// Commits the reservation with the checksum of the asset.
    ///
    /// - Parameter makeEndpoint: Builds the update endpoint from the
    ///   `sourceFileChecksum` of the asset.
    ///
    /// ```swift
    /// try await transaction.commit { checksum in
    ///     AppScreenshotsUpdateInstance(
    ///         id: id,
    ///         parameters: AppScreenshotUpdateRequest(
    ///             data: .init(
    ///                 type: .appScreenshots,
    ///                 id: id,
    ///                 attributes: .init(sourceFileChecksum: checksum, uploaded: true)
    ///             )
    ///         )
    ///     )
    /// }
    /// ```
    public func commit<E: Endpoint>(
        _ makeEndpoint: @Sendable (String) throws -> E
    ) async throws -> E.Response {
        try await uploader.send { try makeEndpoint(AssetUploader.md5(of: data)) }
    }
}
extension AssetUploader {
    /// The `sourceFileChecksum` of `data` to send when committing a reservation.
    ///
    /// ```swift
    /// let checksum = AssetUploader.md5(of: pngData)
    /// ```
    public static func md5(of data: Data) -> String {
        var md5 = MD5()
        md5.update(data)
        return md5.finalize()
    }

    /// The `sourceFileChecksum` of the file at `fileURL` to send when
    /// committing a reservation.
    ///
    /// ```swift
    /// let checksum = try AssetUploader.md5(ofFileAt: fileURL)
    /// ```
    public static func md5(ofFileAt fileURL: URL) throws -> String {
        let handle = try FileHandle(forReadingFrom: fileURL)
        defer {
            try? handle.close()
        }
        var md5 = MD5()
        while let chunk = try handle.read(upToCount: 64 * 1024), !chunk.isEmpty {
            md5.update(chunk)
        }
        return md5.finalize()
    }
}
/// An error raised while uploading an asset.
public enum AssetUploadError: Error, CustomStringConvertible {
    /// The upload operation does not contain a valid URL.
    case invalidURL(String?)
    /// The byte range of an upload operation is outside of the asset.
    case invalidRange(offset: Int, length: Int, count: Int)
    /// The asset ended before the upload operation's byte range was read.
    case unexpectedEndOfFile(expected: Int)
    /// The upload request did not return an HTTP response.
    case invalidResponse
    /// The endpoint did not produce a request.
    case invalidRequest(String)
    /// The upload request returned an unexpected status code.
    case unexpectedStatusCode(Int, responseBody: String?)

    public var description: String {
        switch self {
        case .invalidURL(let url):
            return "invalid upload URL: \(url ?? "nil")"
        case .invalidRange(let offset, let length, let count):
            return "invalid upload range \(offset)..<\(offset + length) for \(count) bytes"
        case .unexpectedEndOfFile(let expected):
            return "unexpected end of file while reading \(expected) bytes"
        case .invalidResponse:
            return "the upload request did not return an HTTP response"
        case .invalidRequest(let path):
            return "the endpoint \(path) did not produce a request"
        case .unexpectedStatusCode(let statusCode, let responseBody):
            return "unexpected status code \(statusCode): \(responseBody ?? "")"
        }
    }
}
/// An incremental MD5 implementation, used for the `sourceFileChecksum` of a
/// committed reservation.
///
/// `InlineArray` is used for the tables where the platform provides it.
private struct MD5 {
    private var a: UInt32 = 0x6745_2301
    private var b: UInt32 = 0xefcd_ab89
    private var c: UInt32 = 0x98ba_dcfe
    private var d: UInt32 = 0x1032_5476

    private var buffer: [UInt8] = []
    private var byteCount: UInt64 = 0

    @available(macOS 26.0, iOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
    private static let shifts: InlineArray<64, UInt32> = [
        7, 12, 17, 22, 7, 12, 17, 22,
        7, 12, 17, 22, 7, 12, 17, 22,
        5, 9, 14, 20, 5, 9, 14, 20,
        5, 9, 14, 20, 5, 9, 14, 20,
        4, 11, 16, 23, 4, 11, 16, 23,
        4, 11, 16, 23, 4, 11, 16, 23,
        6, 10, 15, 21, 6, 10, 15, 21,
        6, 10, 15, 21, 6, 10, 15, 21,
    ]

    @available(macOS 26.0, iOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
    private static let constants: InlineArray<64, UInt32> = [
        0xd76aa478, 0xe8c7b756, 0x242070db, 0xc1bdceee, 0xf57c0faf, 0x4787c62a, 0xa8304613, 0xfd469501,
        0x698098d8, 0x8b44f7af, 0xffff5bb1, 0x895cd7be, 0x6b901122, 0xfd987193, 0xa679438e, 0x49b40821,
        0xf61e2562, 0xc040b340, 0x265e5a51, 0xe9b6c7aa, 0xd62f105d, 0x02441453, 0xd8a1e681, 0xe7d3fbc8,
        0x21e1cde6, 0xc33707d6, 0xf4d50d87, 0x455a14ed, 0xa9e3e905, 0xfcefa3f8, 0x676f02d9, 0x8d2a4c8a,
        0xfffa3942, 0x8771f681, 0x6d9d6122, 0xfde5380c, 0xa4beea44, 0x4bdecfa9, 0xf6bb4b60, 0xbebfbc70,
        0x289b7ec6, 0xeaa127fa, 0xd4ef3085, 0x04881d05, 0xd9d4d039, 0xe6db99e5, 0x1fa27cf8, 0xc4ac5665,
        0xf4292244, 0x432aff97, 0xab9423a7, 0xfc93a039, 0x655b59c3, 0x8f0ccc92, 0xffeff47d, 0x85845dd1,
        0x6fa87e4f, 0xfe2ce6e0, 0xa3014314, 0x4e0811a1, 0xf7537e82, 0xbd3af235, 0x2ad7d2bb, 0xeb86d391,
    ]

    private static let fallbackShifts: [UInt32] = [
        7, 12, 17, 22, 7, 12, 17, 22,
        7, 12, 17, 22, 7, 12, 17, 22,
        5, 9, 14, 20, 5, 9, 14, 20,
        5, 9, 14, 20, 5, 9, 14, 20,
        4, 11, 16, 23, 4, 11, 16, 23,
        4, 11, 16, 23, 4, 11, 16, 23,
        6, 10, 15, 21, 6, 10, 15, 21,
        6, 10, 15, 21, 6, 10, 15, 21,
    ]

    private static let fallbackConstants: [UInt32] = [
        0xd76aa478, 0xe8c7b756, 0x242070db, 0xc1bdceee, 0xf57c0faf, 0x4787c62a, 0xa8304613, 0xfd469501,
        0x698098d8, 0x8b44f7af, 0xffff5bb1, 0x895cd7be, 0x6b901122, 0xfd987193, 0xa679438e, 0x49b40821,
        0xf61e2562, 0xc040b340, 0x265e5a51, 0xe9b6c7aa, 0xd62f105d, 0x02441453, 0xd8a1e681, 0xe7d3fbc8,
        0x21e1cde6, 0xc33707d6, 0xf4d50d87, 0x455a14ed, 0xa9e3e905, 0xfcefa3f8, 0x676f02d9, 0x8d2a4c8a,
        0xfffa3942, 0x8771f681, 0x6d9d6122, 0xfde5380c, 0xa4beea44, 0x4bdecfa9, 0xf6bb4b60, 0xbebfbc70,
        0x289b7ec6, 0xeaa127fa, 0xd4ef3085, 0x04881d05, 0xd9d4d039, 0xe6db99e5, 0x1fa27cf8, 0xc4ac5665,
        0xf4292244, 0x432aff97, 0xab9423a7, 0xfc93a039, 0x655b59c3, 0x8f0ccc92, 0xffeff47d, 0x85845dd1,
        0x6fa87e4f, 0xfe2ce6e0, 0xa3014314, 0x4e0811a1, 0xf7537e82, 0xbd3af235, 0x2ad7d2bb, 0xeb86d391,
    ]

    /// Feeds `data` into the hash.
    mutating func update(_ data: Data) {
        byteCount &+= UInt64(data.count)
        buffer.append(contentsOf: data)
        var offset = 0
        while buffer.count - offset >= 64 {
            process(Array(buffer[offset ..< offset + 64]))
            offset += 64
        }
        if offset > 0 {
            buffer.removeFirst(offset)
        }
    }

    /// Pads the message and returns the digest as lowercase hexadecimal.
    mutating func finalize() -> String {
        let bitCount = byteCount &* 8
        buffer.append(0x80)
        while buffer.count % 64 != 56 {
            buffer.append(0)
        }
        for index in 0 ..< 8 {
            buffer.append(UInt8(truncatingIfNeeded: bitCount >> (8 * UInt64(index))))
        }
        var offset = 0
        while offset < buffer.count {
            process(Array(buffer[offset ..< offset + 64]))
            offset += 64
        }
        buffer.removeAll()
        return [a, b, c, d].map { word in
            (0 ..< 4).map { index in
                String(format: "%02x", UInt8(truncatingIfNeeded: word >> (8 * UInt32(index))))
            } .joined()
        } .joined()
    }

    private mutating func process(_ block: [UInt8]) {
        if #available(macOS 26.0, iOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *) {
            process(
                block,
                shifts: { Self.shifts[$0] },
                constants: { Self.constants[$0] }
            )
        } else {
            process(
                block,
                shifts: { Self.fallbackShifts[$0] },
                constants: { Self.fallbackConstants[$0] }
            )
        }
    }

    private mutating func process(
        _ block: [UInt8],
        shifts: (Int) -> UInt32,
        constants: (Int) -> UInt32
    ) {
        var words = [UInt32](repeating: 0, count: 16)
        for index in 0 ..< 16 {
            let start = index * 4
            words[index] =
                UInt32(block[start])
                | UInt32(block[start + 1]) << 8
                | UInt32(block[start + 2]) << 16
                | UInt32(block[start + 3]) << 24
        }

        var aa = a
        var bb = b
        var cc = c
        var dd = d

        for index in 0 ..< 64 {
            let f: UInt32
            let g: Int
            switch index {
            case 0 ..< 16:
                f = (bb & cc) | (~bb & dd)
                g = index
            case 16 ..< 32:
                f = (dd & bb) | (~dd & cc)
                g = (5 * index + 1) % 16
            case 32 ..< 48:
                f = bb ^ cc ^ dd
                g = (3 * index + 5) % 16
            default:
                f = cc ^ (bb | ~dd)
                g = (7 * index) % 16
            }
            let sum = aa &+ f &+ constants(index) &+ words[g]
            let shift = shifts(index)
            let rotated = (sum << shift) | (sum >> (32 - shift))
            aa = dd
            dd = cc
            cc = bb
            bb = bb &+ rotated
        }

        a = a &+ aa
        b = b &+ bb
        c = c &+ cc
        d = d &+ dd
    }
}
