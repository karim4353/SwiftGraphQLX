import Foundation
public struct SimpleGraphQLClient {
    public let endpoint: URL
    public init(endpoint: URL){ self.endpoint = endpoint }
    public func run(query: String, variables: [String:String] = [:]) async throws -> Data {
        var req = URLRequest(url: endpoint)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        let payload: [String:Any] = ["query": query, "variables": variables]
        req.httpBody = try JSONSerialization.data(withJSONObject: payload, options: [])
        let (data, _) = try await URLSession.shared.data(for: req)
        return data
    }
}
