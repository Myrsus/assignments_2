import Observation

@Observable
final class GalleryViewModel {
    var users = [
        GalleryUser(id: 12, name: "Mila Stone", role: "SwiftUI Developer"),
        GalleryUser(id: 28, name: "Alex Carter", role: "iOS Engineer"),
        GalleryUser(id: 44, name: "Nina Blake", role: "Product Designer"),
        GalleryUser(id: 52, name: "Roman Lee", role: "Mobile QA")
    ]
}
