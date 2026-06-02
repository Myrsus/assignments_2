import SwiftUI

public struct LoadingView: View {
    private let title: String

    public init(_ title: String = "Loading") {
        self.title = title
    }

    public var body: some View {
        VStack(spacing: 10) {
            ProgressView()
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, minHeight: 96)
    }
}
