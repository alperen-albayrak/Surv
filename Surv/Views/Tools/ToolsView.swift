import SwiftUI

struct ToolsView: View {
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                SectionHeading(
                    title: "Field kit",
                    subtitle: "Small tools that keep working away from service"
                )

                LazyVGrid(columns: columns, spacing: 14) {
                    ToolLink(title: "Flashlight", subtitle: "Torch & SOS", icon: "flashlight.on.fill") {
                        FlashlightView()
                    }
                    ToolLink(title: "Bubble Level", subtitle: "Pitch & roll", icon: "level.fill") {
                        LevelView()
                    }
                    ToolLink(title: "Lightning", subtitle: "Strike distance", icon: "cloud.bolt.rain.fill") {
                        LightningDistanceView()
                    }
                    ToolLink(title: "Water Timer", subtitle: "Boil guidance", icon: "timer") {
                        WaterBoilTimerView()
                    }
                    ToolLink(title: "Packing List", subtitle: "Trip checklist", icon: "checklist") {
                        PackingListView()
                    }
                    ToolLink(title: "Pedometer", subtitle: "Today’s steps", icon: "figure.walk") {
                        PedometerView()
                    }
                    ToolLink(title: "Convert", subtitle: "Field units", icon: "arrow.left.arrow.right") {
                        UnitConverterView()
                    }
                    ToolLink(title: "About Surv", subtitle: "Safety & credits", icon: "info.circle.fill") {
                        AboutView()
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Tools")
        .fieldBackground()
    }
}

private struct ToolLink<Destination: View>: View {
    let title: String
    let subtitle: String
    let icon: String
    let destination: Destination

    init(title: String, subtitle: String, icon: String, @ViewBuilder destination: () -> Destination) {
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.destination = destination()
    }

    var body: some View {
        NavigationLink(destination: destination) {
            VStack(alignment: .leading, spacing: 12) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(SurvTheme.sky)
                Spacer(minLength: 2)
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(16)
            .frame(maxWidth: .infinity, minHeight: 135, alignment: .leading)
            .background(SurvTheme.surface, in: RoundedRectangle(cornerRadius: 20))
        }
        .buttonStyle(.plain)
    }
}
