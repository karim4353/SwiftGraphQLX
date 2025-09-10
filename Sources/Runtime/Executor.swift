import Foundation

// Very small executor that invokes resolver closures in parallel using TaskGroup.
// Resolvers are simple functions (dictionary keyed).
public typealias Resolver = ( [String: GQLValue] ) async throws -> GQLValue

public actor ResolverRegistry {
    var map: [String: Resolver] = [:]
    public init() {}
    public func register(_ name: String, _ r: @escaping Resolver){ map[name]=r }
    public func resolver(for name:String) -> Resolver? { map[name] }
}

public struct Executor {
    public let registry: ResolverRegistry
    public init(registry: ResolverRegistry){ self.registry = registry }

    public func execute(query: String, variables: [String: GQLValue]) async -> (data: [String: GQLValue]?, errors: [GraphQLError]?) {
        // naive: find top-level field tokens and run resolvers for each in parallel
        let parts = query.components(separatedBy: CharacterSet.whitespacesAndNewlines)
        var toRun: [String] = []
        for p in parts where !p.isEmpty {
            // very naive detection of field names
            if p.first?.isLowercase == true { toRun.append(p.trimmingCharacters(in: CharacterSet(charactersIn: "{}()\n\r,"))) }
        }
        var data: [String: GQLValue] = [:]
        await withTaskGroup(of: (String, GQLValue?).self) { tg in
            for f in toRun {
                tg.addTask {
                    if let r = await self.registry.resolver(for: f) {
                        do {
                            let v = try await r(variables)
                            return (f, v)
                        } catch {
                            return (f, nil)
                        }
                    }
                    return (f, nil)
                }
            }
            for await res in tg {
                if let val = res.1 { data[res.0] = val }
            }
        }
        return (data.isEmpty ? nil : data, nil)
    }
}
