import Foundation
import Observation

@MainActor
@Observable
final class UsersViewModel {
    var users: [User] = []
    var isLoading = false
    var errorText: String?
    var isEmptyState = true

    @ObservationIgnored private let service: any UsersService

    init(service: any UsersService) {
        self.service = service
    }

    func loadUsers() async {
        isLoading = true
        errorText = nil
        isEmptyState = false

        do {
            let loadedUsers = try await service.fetchUsers()
            users = loadedUsers
            isEmptyState = loadedUsers.isEmpty
        } catch {
            users = []
            errorText = error.localizedDescription
            isEmptyState = false
        }

        isLoading = false
    }
}
