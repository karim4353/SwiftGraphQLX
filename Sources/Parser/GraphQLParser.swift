import Foundation

// Extremely small recursive-descent-like parser for type definitions and simple queries.
// Grammar (subset):
// Document := Definition*
// Definition := 'type' Name '{' Field* '}'
// Field := Name ':' TypeName
public struct Parser {
    public static func parseSchema(_ s: String) throws -> [TypeDef] {
        let tokens = Lexer.tokenize(s)
        var i = 0
        var types: [TypeDef] = []
        func peek() -> String? { tokens.indices.contains(i) ? tokens[i] : nil }
        func consume() -> String { defer { i += 1 }; return tokens[i] }
        while let t = peek() {
            if t == "type" {
                _ = consume() // type
                guard let name = peek() else { break }
                _ = consume()
                // expect '{'
                while let p = peek(), p != "}" {
                    // parse field name
                    let fname = consume()
                    if peek() == ":" { _ = consume() }
                    guard let ftype = peek() else { break }
                    _ = consume()
                    let field = Field(name: fname, type: ftype)
                    // accumulate by type name below
                    // naive: add one-by-one
                    var existing = types.first { $0.name == name }
                    if existing == nil {
                        let tdef = TypeDef(name: name, fields: [field])
                        types.append(tdef)
                    } else {
                        // append field
                        if let idx = types.firstIndex(where: { $0.name == name }) {
                            var copy = types[idx]
                            copy.fields.append(field)
                            types[idx] = copy
                        }
                    }
                }
                if peek() == "}" { _ = consume() }
            } else {
                _ = consume()
            }
        }
        return types
    }
}
