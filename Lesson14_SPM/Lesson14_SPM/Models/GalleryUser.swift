import Foundation

struct GalleryUser: Identifiable {
    let id: Int
    let name: String
    let role: String

    var avatarURL: URL? {
        URL(string: "https://i.pravatar.cc/240?img=\(id)")
    }
}
