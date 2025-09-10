import Foundation

public enum Node {
    case schema([TypeDef])
    case query(String) // raw
}

public struct TypeDef {
    public let name: String
    public let fields: [Field]
    public init(name:String, fields:[Field]){ self.name=name; self.fields=fields }
}
public struct Field {
    public let name: String
    public let type: String
    public init(name:String, type:String){ self.name=name; self.type=type }
}
