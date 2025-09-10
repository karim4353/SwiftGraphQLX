import Foundation

public struct GraphQLError: Error, Codable {
    public let message: String
    public let locations: [(line:Int, column:Int)]?
    public init(_ message: String, locations: [(Int,Int)]? = nil) {
        self.message = message; self.locations = locations
    }
}
