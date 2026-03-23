import SwiftUI

struct LocationButton: View {
    let isActive: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: isActive ? "location.fill" : "location")
                    .font(.subheadline)
                Text("My Location")
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            .foregroundStyle(isActive ? .white : .primary)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(isActive ? Color.accentColor : Color.clear)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .accessibilityLabel("Use my current location")
        .accessibilityAddTraits(isActive ? .isSelected : [])
    }
}

#Preview("Active") {
    LocationButton(isActive: true) {}
        .padding()
}

#Preview("Inactive") {
    LocationButton(isActive: false) {}
        .padding()
}
