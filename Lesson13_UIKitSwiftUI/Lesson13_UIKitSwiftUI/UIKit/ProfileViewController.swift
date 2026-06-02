import UIKit

final class ProfileViewController: UIViewController {
    var onFollowChanged: ((Bool) -> Void)?

    private let cardView = UIView()
    private let avatarImageView = UIImageView()
    private let nameLabel = UILabel()
    private let emailLabel = UILabel()
    private let roleLabel = UILabel()
    private let followButton = UIButton(type: .system)

    private var isFollowing = false

    override func viewDidLoad() {
        super.viewDidLoad()
        configureView()
        configureCard()
        configureAvatar()
        configureLabels()
        configureButton()
        configureLayout()
        updateFollowButton()
    }

    func configure(profile: Profile, isFollowing: Bool) {
        self.isFollowing = isFollowing

        if isViewLoaded {
            avatarImageView.image = UIImage(systemName: profile.avatarSystemName)
            nameLabel.text = profile.name
            emailLabel.text = profile.email
            roleLabel.text = profile.role
            updateFollowButton()
        }
    }

    @objc private func followTapped() {
        isFollowing.toggle()
        updateFollowButton()
        onFollowChanged?(isFollowing)
    }

    private func configureView() {
        view.backgroundColor = .systemGroupedBackground
    }

    private func configureCard() {
        cardView.translatesAutoresizingMaskIntoConstraints = false
        cardView.backgroundColor = .secondarySystemGroupedBackground
        cardView.layer.cornerRadius = 8
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOpacity = 0.08
        cardView.layer.shadowRadius = 12
        cardView.layer.shadowOffset = CGSize(width: 0, height: 6)
        view.addSubview(cardView)
    }

    private func configureAvatar() {
        avatarImageView.translatesAutoresizingMaskIntoConstraints = false
        avatarImageView.contentMode = .scaleAspectFit
        avatarImageView.tintColor = .systemBlue
        cardView.addSubview(avatarImageView)
    }

    private func configureLabels() {
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.font = .preferredFont(forTextStyle: .title2)
        nameLabel.textAlignment = .center
        nameLabel.adjustsFontForContentSizeCategory = true

        emailLabel.translatesAutoresizingMaskIntoConstraints = false
        emailLabel.font = .preferredFont(forTextStyle: .subheadline)
        emailLabel.textColor = .secondaryLabel
        emailLabel.textAlignment = .center
        emailLabel.adjustsFontForContentSizeCategory = true

        roleLabel.translatesAutoresizingMaskIntoConstraints = false
        roleLabel.font = .preferredFont(forTextStyle: .footnote)
        roleLabel.textColor = .tertiaryLabel
        roleLabel.textAlignment = .center
        roleLabel.adjustsFontForContentSizeCategory = true

        cardView.addSubview(nameLabel)
        cardView.addSubview(emailLabel)
        cardView.addSubview(roleLabel)
    }

    private func configureButton() {
        followButton.translatesAutoresizingMaskIntoConstraints = false
        followButton.titleLabel?.font = .preferredFont(forTextStyle: .headline)
        followButton.layer.cornerRadius = 8
        followButton.addTarget(self, action: #selector(followTapped), for: .touchUpInside)
        cardView.addSubview(followButton)
    }

    private func configureLayout() {
        NSLayoutConstraint.activate([
            cardView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),
            cardView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24),
            cardView.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            avatarImageView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 28),
            avatarImageView.centerXAnchor.constraint(equalTo: cardView.centerXAnchor),
            avatarImageView.widthAnchor.constraint(equalToConstant: 96),
            avatarImageView.heightAnchor.constraint(equalTo: avatarImageView.widthAnchor),

            nameLabel.topAnchor.constraint(equalTo: avatarImageView.bottomAnchor, constant: 18),
            nameLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            nameLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),

            emailLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 8),
            emailLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            emailLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),

            roleLabel.topAnchor.constraint(equalTo: emailLabel.bottomAnchor, constant: 8),
            roleLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            roleLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),

            followButton.topAnchor.constraint(equalTo: roleLabel.bottomAnchor, constant: 24),
            followButton.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            followButton.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            followButton.heightAnchor.constraint(equalToConstant: 48),
            followButton.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -24)
        ])
    }

    private func updateFollowButton() {
        var configuration = UIButton.Configuration.filled()
        configuration.title = isFollowing ? "Following" : "Follow"
        configuration.image = UIImage(systemName: isFollowing ? "checkmark" : "plus")
        configuration.imagePadding = 8
        configuration.baseBackgroundColor = isFollowing ? .systemGreen : .systemBlue
        followButton.configuration = configuration
    }
}
