import SwiftUI

struct ContentView: View {
    @State private var viewModel = ProfileViewModel()

    var body: some View {
        NavigationStack {
            ProfileControllerWrapper(
                profile: viewModel.profile,
                isFollowing: Binding(
                    get: { viewModel.isFollowing },
                    set: { viewModel.isFollowing = $0 }
                )
            )
            .ignoresSafeArea(.container, edges: .bottom)
            .navigationTitle("UIKit Profile")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Text(viewModel.isFollowing ? "Following" : "Not following")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
