import Foundation
import Observation

@MainActor
@Observable
final class UsersViewModel {
    var users: [User] = []
    var isLoading = false
    var statusText = "Нажмите Load, чтобы загрузить пользователей"
    var errorText: String?

    @ObservationIgnored private let api = UsersAPI()
    @ObservationIgnored private let cache = UsersCache()
    @ObservationIgnored private var loadingTask: Task<Void, Never>?

    func loadUsers() {
        loadingTask?.cancel()
        errorText = nil
        statusText = "Загрузка из API или actor-кэша..."
        isLoading = true

        loadingTask = Task { [api, cache] in
            do {
                let loadedUsers = try await api.users(ids: Array(1...8), cache: cache)

                guard !Task.isCancelled else { return }
                users = loadedUsers
                statusText = "Готово: \(loadedUsers.count) пользователей. Повторная загрузка использует кэш."
            } catch is CancellationError {
                statusText = "Загрузка отменена"
            } catch {
                errorText = error.localizedDescription
                statusText = "Ошибка загрузки"
            }

            isLoading = false
        }
    }

    func cancelLoading() {
        loadingTask?.cancel()
        loadingTask = nil
        isLoading = false
        statusText = "Загрузка отменена"
    }
}
