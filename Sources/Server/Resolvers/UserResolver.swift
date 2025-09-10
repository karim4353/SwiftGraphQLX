import Foundation
import Runtime

public actor UserCache {
    var cached: [String: GQLValue] = [:]
    func get(_ id:String) -> GQLValue? { cached[id] }
    func set(_ id:String, _ v:GQLValue){ cached[id]=v }
}

public struct UserResolver {
    let cache = UserCache()
    public init(){ }
    public func resolveUser(vars: [String:GQLValue]) async throws -> GQLValue {
        if case .string(let id)? = vars["id"] {
            if let cached = await cache.get(id) { return cached }
            try await Task.sleep(nanoseconds: 50_000_000)
            let v: GQLValue = .object(["id":.string(id), "name":.string("User_\(id)")])
            await cache.set(id, v)
            return v
        }
        return .null
    }
}
