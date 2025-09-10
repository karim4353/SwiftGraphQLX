import Foundation
import Parser

public struct SchemaLoader {
    public static func load(path: String) throws -> [TypeDef] {
        let s = try String(contentsOfFile: path, encoding: .utf8)
        return try Parser.parseSchema(s)
    }
}
