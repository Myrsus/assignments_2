import Observation

@Observable
final class ProfileViewModel {
    var profile = Profile(
        name: "Ivan Metalnikov",
        email: "ivan.ios@example.com",
        role: "iOS Student",
        avatarSystemName: "person.crop.circle.fill"
    )

    var isFollowing = false
}
