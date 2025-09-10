import Foundation
import Vapor
import Runtime
import Parser

public func configure(_ app: Application) throws {
    // load schema (naive)
    let schemaPath = app.directory.workingDirectory + "Examples/schema.graphql"
    let s = try String(contentsOfFile: schemaPath, encoding: .utf8)
    let types = try Parser.parseSchema(s)
    let registry = ResolverRegistry()
    // register example resolvers
    registry.register("users") { _ in
        // simulate async fetch
        try await Task.sleep(nanoseconds: 200_000_000)
        let user: GQLValue = .list([
            .object(["id":.string("1"),"name":.string("Alice")]),
            .object(["id":.string("2"),"name":.string("Bob")])
        ])
        return user
    }
    registry.register("user") { vars in
        try await Task.sleep(nanoseconds: 100_000_000)
        if case .string(let id)? = vars["id"] {
            return .object(["id":.string(id), "name":.string("User_\(id)")])
        }
        return .null
    }
    // expose /graphql
    app.routes.post("graphql") { req -> Response in
        struct GQLRequest: Content { var query: String; var variables: [String: String]? }
        let payload = try req.content.decode(GQLRequest.self)
        // convert vars
        var vars: [String:GQLValue] = [:]
        if let v = payload.variables { for (k,val) in v { vars[k] = .string(val) } }
        let executor = Executor(registry: registry)
        let (data, errors) = await executor.execute(query: payload.query, variables: vars)
        var body: [String:Any] = [:]
        if let d = data {
            // naive encode GQLValue -> JSON compatible
            func encodeVal(_ v: GQLValue) -> Any? {
                switch v {
                case .string(let s): return s
                case .int(let i): return i
                case .object(let o):
                    var dict: [String:Any] = [:]
                    for (k, vv) in o { dict[k] = encodeVal(vv) }
                    return dict
                case .list(let a): return a.compactMap { encodeVal($0) }
                case .null: return nil
                }
            }
            var djson: [String:Any] = [:]
            for (k,v) in d { djson[k] = encodeVal(v) }
            body["data"] = djson
        } else {
            body["data"] = NSNull()
        }
        if let e = errors { body["errors"] = e.map { ["message": $0.message] } }
        let res = Response(status: .ok)
        try res.content.encode(body)
        return res
    }

    // simple GraphiQL stub
    app.get("graphiql") { req -> Response in
        let html = """
        <html><body><h3>GraphiQL stub - send POST to /graphql</h3></body></html>
        """
        let res = Response(status: .ok)
        res.headers.replaceOrAdd(name: .contentType, value: "text/html; charset=utf-8")
        res.body = .init(string: html)
        return res
    }

    // port CLI support via environment variable
    if let portStr = Environment.get("PORT"), let port = Int(portStr) {
        app.http.server.configuration.port = port
    }
}
