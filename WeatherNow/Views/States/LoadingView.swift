import SwiftUI

struct LoadingView: View {
    var body: some View {
        VStack(spacing: 24) {
            CurrentWeatherCard(current: WeatherData.mock.current)
            ForecastSection(forecast: WeatherData.mock.forecast)
        }
        .redacted(reason: .placeholder)
        .shimmer()
        .accessibilityLabel("Loading weather data")
    }
}

// MARK: - Shimmer

private struct ShimmerModifier: ViewModifier {
    @State private var phase: CGFloat = -1

    func body(content: Content) -> some View {
        content.overlay(
            GeometryReader { geo in
                let w = geo.size.width
                LinearGradient(
                    stops: [
                        .init(color: .clear, location: 0),
                        .init(color: .white.opacity(0.28), location: 0.5),
                        .init(color: .clear, location: 1)
                    ],
                    startPoint: .leading,
                    endPoint: .trailing
                )
                .frame(width: w * 2)
                .offset(x: phase * w * 2)
            }
            .clipped()
            .allowsHitTesting(false)
        )
        .onAppear {
            withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                phase = 1
            }
        }
    }
}

private extension View {
    func shimmer() -> some View {
        modifier(ShimmerModifier())
    }
}

// MARK: - Preview

#Preview {
    ScrollView {
        LoadingView()
            .padding(.horizontal, 20)
    }
}
