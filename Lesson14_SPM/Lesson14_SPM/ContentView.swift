import Kingfisher
import SwiftUI
import UIComponents

struct ContentView: View {
    @State private var viewModel = GalleryViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(viewModel.users) { user in
                        UserCardView(name: user.name, subtitle: user.role) {
                            KFImage(user.avatarURL)
                                .placeholder {
                                    LoadingView("Image")
                                }
                                .fade(duration: 0.2)
                                .resizable()
                                .scaledToFill()
                        }
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Local package component")
                            .font(.headline)
                        Text("This preview uses AsyncImageView from UIComponents.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        AsyncImageView(url: viewModel.users.first?.avatarURL)
                            .frame(height: 180)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(.background, in: RoundedRectangle(cornerRadius: 8))
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(.quaternary)
                    }
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("SPM Gallery")
        }
    }
}

#Preview {
    ContentView()
}
