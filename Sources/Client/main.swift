import Foundation

@main
struct ClientApp {
    static func main() async throws {
        print("Client example: calling local server...")
        let url = URL(string: "http://127.0.0.1:8080/graphql")!
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        let payload = ["query": "query { users { id name } }"] // simple query
        req.httpBody = try JSONSerialization.data(withJSONObject: payload, options: [])
        let (data, _) = try await URLSession.shared.data(for: req)
        if let s = String(data: data, encoding: .utf8) {
            print("Response:\n\(s)")
        }
    }
}
