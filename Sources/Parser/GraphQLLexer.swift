import Foundation
// Minimal lexer - splits tokens by whitespace and punctuation for demo purposes.
public struct Lexer {
    public static func tokenize(_ s: String) -> [String] {
        let separators = CharacterSet.whitespacesAndNewlines.union(CharacterSet(charactersIn: "{}():![]\n\r,"))
        let parts = s.components(separatedBy: separators).filter { !$0.isEmpty }
        return parts
    }
}
