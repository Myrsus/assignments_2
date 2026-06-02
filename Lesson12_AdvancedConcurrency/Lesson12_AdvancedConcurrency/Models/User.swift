import Foundation

struct User: Decodable, Identifiable, Equatable, Sendable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String
    let website: String
}
