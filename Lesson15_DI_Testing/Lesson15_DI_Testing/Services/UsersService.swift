import Foundation

protocol UsersService {
    func fetchUsers() async throws -> [User]
}

struct RealUsersService: UsersService {
    func fetchUsers() async throws -> [User] {
        let url = URL(string: "https://jsonplaceholder.typicode.com/users")!
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode([User].self, from: data)
    }
}

struct MockUsersService: UsersService {
    enum Result {
        case success([User])
        case failure(Error)
    }

    let result: Result

    func fetchUsers() async throws -> [User] {
        switch result {
        case .success(let users):
            return users
        case .failure(let error):
            throw error
        }
    }
}
