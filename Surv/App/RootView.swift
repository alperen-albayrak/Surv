import SwiftUI

enum AppTab: Hashable {
    case compass
    case weather
    case astronomy
    case beacons
    case tools
}

struct RootView: View {
    @EnvironmentObject private var store: AppStore
    @State private var selection: AppTab = .compass

    var body: some View {
        TabView(selection: $selection) {
            NavigationStack {
                CompassView()
            }
            .tabItem { Label("Navigate", systemImage: "location.north.circle.fill") }
            .tag(AppTab.compass)

            NavigationStack {
                WeatherView()
            }
            .tabItem { Label("Weather", systemImage: "cloud.sun.fill") }
            .tag(AppTab.weather)

            NavigationStack {
                AstronomyView()
            }
            .tabItem { Label("Sky", systemImage: "sparkles") }
            .tag(AppTab.astronomy)

            NavigationStack {
                BeaconsView(onNavigate: { selection = .compass })
            }
            .tabItem { Label("Beacons", systemImage: "mappin.and.ellipse") }
            .tag(AppTab.beacons)

            NavigationStack {
                ToolsView()
            }
            .tabItem { Label("Tools", systemImage: "square.grid.2x2.fill") }
            .tag(AppTab.tools)
        }
        .tint(SurvTheme.accent)
        .sheet(isPresented: Binding(
            get: { !store.hasSeenWelcome },
            set: { if !$0 { store.hasSeenWelcome = true } }
        )) {
            WelcomeView()
                .interactiveDismissDisabled()
        }
    }
}

private struct WelcomeView: View {
    @EnvironmentObject private var store: AppStore

    var body: some View {
        ZStack {
            SurvTheme.background.ignoresSafeArea()
            VStack(spacing: 24) {
                Spacer()
                Image(systemName: "mountain.2.fill")
                    .font(.system(size: 72, weight: .semibold))
                    .foregroundStyle(SurvTheme.accent)
                VStack(spacing: 8) {
                    Text("Surv")
                        .font(.largeTitle.bold())
                    Text("Offline field tools for the trail ahead")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }

                VStack(alignment: .leading, spacing: 18) {
                    WelcomeRow(icon: "location.north.fill", title: "Navigate", detail: "Use your heading and GPS to return to saved places.")
                    WelcomeRow(icon: "wifi.slash", title: "Works offline", detail: "Your location and field data stay on this device.")
                    WelcomeRow(icon: "exclamationmark.triangle.fill", title: "Carry a backup", detail: "Sensors and batteries can fail. Bring proper maps and equipment.")
                }
                .padding(.vertical, 12)

                Spacer()
                Button("Start exploring") {
                    store.hasSeenWelcome = true
                }
                .buttonStyle(PrimaryButtonStyle())
            }
            .padding(28)
        }
        .presentationDetents([.large])
    }
}

private struct WelcomeRow: View {
    let icon: String
    let title: String
    let detail: String

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(SurvTheme.accent)
                .frame(width: 32)
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.headline)
                Text(detail).font(.subheadline).foregroundStyle(.secondary)
            }
        }
    }
}
