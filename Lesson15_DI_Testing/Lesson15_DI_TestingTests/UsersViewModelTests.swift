import XCTest
@testable import Lesson15_DI_Testing

@MainActor
final class UsersViewModelTests: XCTestCase {
    func testLoadUsersSuccess() async {
        let expectedUsers = [
            User(id: 1, name: "Alex", email: "alex@example.com"),
            User(id: 2, name: "Mila", email: "mila@example.com")
        ]
        let viewModel = UsersViewModel(
            service: MockUsersService(result: .success(expectedUsers))
        )

        await viewModel.loadUsers()

        XCTAssertEqual(viewModel.users, expectedUsers)
        XCTAssertNil(viewModel.errorText)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertFalse(viewModel.isEmptyState)
    }

    func testLoadUsersFailure() async {
        let viewModel = UsersViewModel(
            service: MockUsersService(result: .failure(URLError(.notConnectedToInternet)))
        )

        await viewModel.loadUsers()

        XCTAssertTrue(viewModel.users.isEmpty)
        XCTAssertNotNil(viewModel.errorText)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertFalse(viewModel.isEmptyState)
    }

    func testLoadUsersEmptyState() async {
        let viewModel = UsersViewModel(
            service: MockUsersService(result: .success([]))
        )

        await viewModel.loadUsers()

        XCTAssertTrue(viewModel.users.isEmpty)
        XCTAssertNil(viewModel.errorText)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertTrue(viewModel.isEmptyState)
    }
}
