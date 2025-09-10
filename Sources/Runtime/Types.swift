import Foundation

public enum GQLValue: Codable {
    case string(String)
    case int(Int)
    case object([String: GQLValue])
    case list([GQLValue])
    case null

    public init(from decoder: Decoder) throws {
        let c = try decoder.singleValueContainer()
        if let s = try? c.decode(String.self) { self = .string(s); return }
        if let i = try? c.decode(Int.self) { self = .int(i); return }
        if let o = try? c.decode([String: GQLValue].self) { self = .object(o); return }
        if let a = try? c.decode([GQLValue].self) { self = .list(a); return }
        self = .null
    }
    public func encode(to encoder: Encoder) throws {
        var c = encoder.singleValueContainer()
        switch self {
        case .string(let s): try c.encode(s)
        case .int(let i): try c.encode(i)
        case .object(let o): try c.encode(o)
        case .list(let a): try c.encode(a)
        case .null: try c.encodeNil()
        }
    }
}
