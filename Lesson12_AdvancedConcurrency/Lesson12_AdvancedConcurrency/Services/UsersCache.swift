import Foundation

actor UsersCache {
    private var users: [Int: User] = [:]
    private var activeRequests: [Int: Task<User, Error>] = [:]

    func user(for id: Int) -> User? {
        users[id]
    }

    func save(_ user: User) {
        users[user.id] = user
    }

    func user(for id: Int, loader: @escaping @Sendable () async throws -> User) async throws -> User {
        if let cachedUser = users[id] {
            return cachedUser
        }

        if let request = activeRequests[id] {
            return try await request.value
        }

        let request = Task {
            try Task.checkCancellation()
            return try await loader()
        }

        activeRequests[id] = request

        do {
            let loadedUser = try await request.value
            save(loadedUser)
            activeRequests[id] = nil
            return loadedUser
        } catch {
            activeRequests[id] = nil
            throw error
        }
    }

    func clear() {
        users.removeAll()
        activeRequests.removeAll()
    }
}
