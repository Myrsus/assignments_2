import SwiftUI

struct ContentView: View {
    @State private var viewModel = UsersViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                controlPanel

                List(viewModel.users) { user in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(user.name)
                            .font(.headline)
                        Text(user.email)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text("@\(user.username) | \(user.website)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 6)
                }
                .overlay {
                    if viewModel.users.isEmpty && !viewModel.isLoading {
                        ContentUnavailableView("Пользователи не загружены", systemImage: "person.3")
                    }
                }
            }
            .navigationTitle("Actor Cache")
            .padding(.top)
        }
    }

    private var controlPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Button {
                    viewModel.loadUsers()
                } label: {
                    Label("Load", systemImage: "arrow.down.circle")
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.isLoading)

                Button {
                    viewModel.cancelLoading()
                } label: {
                    Label("Cancel", systemImage: "xmark.circle")
                }
                .buttonStyle(.bordered)
                .disabled(!viewModel.isLoading)
            }

            if viewModel.isLoading {
                ProgressView()
            }

            Text(viewModel.statusText)
                .font(.footnote)
                .foregroundStyle(.secondary)

            if let errorText = viewModel.errorText {
                Text(errorText)
                    .font(.footnote)
                    .foregroundStyle(.red)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 8))
        .padding(.horizontal)
    }
}

#Preview {
    ContentView()
}
