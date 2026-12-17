import XCTest
import AppStoreConnectKit

final class CursorTests: XCTestCase {
    func testCreatesCursorFromLink() throws {
        let link = try XCTUnwrap(Link(string: "https://api.appstoreconnect.apple.com/v1/appCategories?cursor=abc"))

        let cursor = Cursor<AppCategoriesGetCollection>(link: link)

        XCTAssertEqual(cursor.path, "/v1/appCategories")
    }

    func testCreatesOptionalCursorFromOptionalLink() throws {
        let link = try XCTUnwrap(Link(string: "https://api.appstoreconnect.apple.com/v1/appCategories?cursor=abc"))

        XCTAssertNotNil(Cursor<AppCategoriesGetCollection>(link: link))
        XCTAssertNil(Cursor<AppCategoriesGetCollection>(link: nil))
    }

    func testEndpointCreatesCursorFromLink() throws {
        let endpoint = AppCategoriesGetCollection()
        let link = try XCTUnwrap(Link(string: "https://api.appstoreconnect.apple.com/v1/appCategories?cursor=abc"))

        let cursor = try XCTUnwrap(endpoint.cursor(link))

        XCTAssertEqual(cursor.path, "/v1/appCategories")
    }

    func testLinkCodableUsesItsURLString() throws {
        let link = try XCTUnwrap(Link(string: "https://api.appstoreconnect.apple.com/v1/appCategories?cursor=abc"))

        let encoder = JSONEncoder()
        encoder.outputFormatting = [.withoutEscapingSlashes]
        let data = try encoder.encode(link)
        XCTAssertEqual(
            String(data: data, encoding: .utf8),
            #""https://api.appstoreconnect.apple.com/v1/appCategories?cursor=abc""#,
        )

        let decoded = try JSONDecoder().decode(Link.self, from: data)
        XCTAssertEqual(decoded, link)
    }

    func testPagedDocumentLinksDecodesLinks() throws {
        let json = """
            {
              "self": "https://api.appstoreconnect.apple.com/v1/appCategories",
              "next": "https://api.appstoreconnect.apple.com/v1/appCategories?cursor=abc"
            }
            """

        let links = try JSONDecoder().decode(PagedDocumentLinks.self, from: Data(json.utf8))

        XCTAssertEqual(links.`self`.url.path, "/v1/appCategories")
        XCTAssertEqual(links.next?.url.query, "cursor=abc")
    }
}
