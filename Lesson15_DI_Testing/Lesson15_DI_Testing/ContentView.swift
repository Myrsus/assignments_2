import SwiftUI

struct ContentView: View {
    @State private var viewModel: UsersViewModel

    init() {
        _viewModel = State(initialValue: UsersViewModel(service: RealUsersService()))
    }

    init(viewModel: UsersViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Button {
                        Task {
                            await viewModel.loadUsers()
                        }
                    } label: {
                        Label("Load Users", systemImage: "person.3.sequence")
                    }
                    .disabled(viewModel.isLoading)

                    if viewModel.isLoading {
                        ProgressView("Loading users")
                    }
                }

                if let errorText = viewModel.errorText {
                    Section("Error") {
                        Text(errorText)
                            .foregroundStyle(.red)
                    }
                }

                Section("Users") {
                    if viewModel.isEmptyState {
                        ContentUnavailableView("No users", systemImage: "person.slash")
                    } else {
                        ForEach(viewModel.users) { user in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(user.name)
                                    .font(.headline)
                                Text(user.email)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
            }
            .navigationTitle("DI + Testing")
        }
    }
}

#Preview("Success") {
    ContentView(
        viewModel: UsersViewModel(
            service: MockUsersService(
                result: .success([
                    User(id: 1, name: "Preview User", email: "preview@example.com")
                ])
            )
        )
    )
}
