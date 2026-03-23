import SwiftUI

/// Shared layout for all non-loaded states: an icon badge, a title,
/// descriptive text, and an optional primary action button.
struct StatusCardView: View {
    let symbol: String
    let title: LocalizedStringKey
    let message: LocalizedStringKey
    var action: Action? = nil

    struct Action {
        let label: LocalizedStringKey
        let systemImage: String
        let handler: () -> Void
    }

    @State private var appeared = false

    var body: some View {
        GlassCard {
            VStack(spacing: 24) {
                iconBadge
                textBlock
                if let action { actionButton(action) }
            }
            .padding(.vertical, 8)
        }
        .opacity(appeared ? 1 : 0)
        .offset(y: appeared ? 0 : 16)
        .onAppear {
            withAnimation(.spring(duration: 0.45, bounce: 0.2)) {
                appeared = true
            }
        }
        .accessibilityElement(children: .combine)
    }

    // MARK: - Subviews

    private var iconBadge: some View {
        ZStack {
            Circle()
                .fill(.secondary.opacity(0.1))
                .frame(width: 72, height: 72)
            Image(systemName: symbol)
                .font(.system(size: 28, weight: .light))
                .foregroundStyle(.secondary)
        }
        .accessibilityHidden(true)
    }

    private var textBlock: some View {
        VStack(spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundStyle(.primary)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
    }

    private func actionButton(_ action: Action) -> some View {
        Button(action: action.handler) {
            Label(action.label, systemImage: action.systemImage)
                .font(.subheadline.weight(.semibold))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 13)
                .background(Color.accentColor)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .accessibilityLabel(Text(action.label))
    }
}

// MARK: - Previews

#Preview("With action") {
    StatusCardView(
        symbol: "cloud.bolt",
        title: "Couldn't Load Weather",
        message: "The network connection was lost.",
        action: .init(label: "Try Again", systemImage: "arrow.clockwise") {}
    )
    .padding()
}

#Preview("Without action") {
    StatusCardView(
        symbol: "sun.haze",
        title: "No Forecast Available",
        message: "Weather data for this location isn't available right now."
    )
    .padding()
}
