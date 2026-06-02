import Foundation

struct User: Decodable, Equatable, Identifiable {
    let id: Int
    let name: String
    let email: String
}
