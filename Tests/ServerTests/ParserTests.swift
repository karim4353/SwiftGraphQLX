import XCTest
@testable import Parser

final class ParserTests: XCTestCase {
    func testSimpleSchema() throws {
        let s = """
        type User { id: ID name: String }
        """
        let types = try Parser.parseSchema(s)
        XCTAssert(types.contains { $0.name == "User" })
    }
}
