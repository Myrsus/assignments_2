import Foundation

struct UsersAPI: Sendable {
    private let baseURL = URL(string: "https://jsonplaceholder.typicode.com/users")!

    func fetchUser(id: Int) async throws -> User {
        try Task.checkCancellation()

        let url = baseURL.appending(path: "\(id)")
        let (data, response) = try await URLSession.shared.data(from: url)

        try Task.checkCancellation()

        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(User.self, from: data)
    }

    func users(ids: [Int], cache: UsersCache) async throws -> [User] {
        try await withThrowingTaskGroup(of: User.self) { group in
            for id in ids {
                group.addTask {
                    try await cache.user(for: id) {
                        try await fetchUser(id: id)
                    }
                }
            }

            var loadedUsers: [User] = []
            for try await user in group {
                loadedUsers.append(user)
            }

            return loadedUsers.sorted { $0.id < $1.id }
        }
    }
}
