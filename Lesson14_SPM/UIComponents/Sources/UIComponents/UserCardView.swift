import SwiftUI

public struct UserCardView<Avatar: View>: View {
    private let name: String
    private let subtitle: String
    private let avatar: Avatar

    public init(name: String, subtitle: String, @ViewBuilder avatar: () -> Avatar) {
        self.name = name
        self.subtitle = subtitle
        self.avatar = avatar()
    }

    public var body: some View {
        HStack(spacing: 14) {
            avatar
                .frame(width: 64, height: 64)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 6) {
                Text(name)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }

            Spacer(minLength: 0)
        }
        .padding()
        .background(.background, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(.quaternary)
        }
    }
}
