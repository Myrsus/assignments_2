import SwiftUI
import UIKit

struct ProfileControllerWrapper: UIViewControllerRepresentable {
    let profile: Profile
    @Binding var isFollowing: Bool

    func makeUIViewController(context: Context) -> ProfileViewController {
        let controller = ProfileViewController()
        controller.onFollowChanged = { isFollowing in
            self.isFollowing = isFollowing
        }
        controller.configure(profile: profile, isFollowing: isFollowing)
        return controller
    }

    func updateUIViewController(_ uiViewController: ProfileViewController, context: Context) {
        uiViewController.onFollowChanged = { isFollowing in
            self.isFollowing = isFollowing
        }
        uiViewController.configure(profile: profile, isFollowing: isFollowing)
    }
}
