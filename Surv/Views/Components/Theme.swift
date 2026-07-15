import SwiftUI

enum SurvTheme {
    static let background = Color(red: 0.035, green: 0.047, blue: 0.059)
    static let surface = Color(red: 0.105, green: 0.125, blue: 0.153)
    static let elevated = Color(red: 0.155, green: 0.18, blue: 0.22)
    static let accent = Color(red: 1.0, green: 0.48, blue: 0.10)
    static let sky = Color(red: 0.57, green: 0.72, blue: 0.98)
    static let success = Color(red: 0.35, green: 0.72, blue: 0.46)
}

struct FieldCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(SurvTheme.surface, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

struct MetricView: View {
    let icon: String
    let value: String
    let label: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(SurvTheme.sky)
                .frame(width: 28)
            VStack(alignment: .leading, spacing: 1) {
                Text(value)
                    .font(.headline.monospacedDigit())
                Text(label)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct SectionHeading: View {
    let title: String
    var subtitle: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title).font(.title2.bold())
            if let subtitle {
                Text(subtitle).font(.subheadline).foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(.black)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(SurvTheme.accent.opacity(configuration.isPressed ? 0.7 : 1), in: RoundedRectangle(cornerRadius: 14))
    }
}

struct SensorUnavailableView: View {
    let icon: String
    let title: String
    let detail: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 36))
                .foregroundStyle(SurvTheme.accent)
            Text(title).font(.headline)
            Text(detail)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            if let actionTitle, let action {
                Button(actionTitle, action: action)
                    .buttonStyle(.borderedProminent)
                    .tint(SurvTheme.accent)
                    .foregroundStyle(.black)
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(SurvTheme.surface, in: RoundedRectangle(cornerRadius: 20))
    }
}

extension View {
    func fieldBackground() -> some View {
        background(SurvTheme.background.ignoresSafeArea())
    }
}
