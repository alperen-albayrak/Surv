import SwiftUI

struct AboutView: View {
    var body: some View {
        List {
            Section {
                VStack(spacing: 12) {
                    Image(systemName: "mountain.2.fill")
                        .font(.system(size: 54))
                        .foregroundStyle(SurvTheme.accent)
                    Text("Surv").font(.title.bold())
                    Text("Native offline field tools for iPhone")
                        .font(.subheadline).foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
            }
            .listRowBackground(SurvTheme.surface)

            Section("Safety") {
                Label("Never rely on a phone as your only navigation or safety tool.", systemImage: "exclamationmark.triangle.fill")
                Label("Carry a paper map, compass, light, water, and appropriate emergency equipment.", systemImage: "backpack.fill")
                Label("Weather and distance estimates are decision aids, not guarantees.", systemImage: "cloud.sun.fill")
            }
            .listRowBackground(SurvTheme.surface)

            Section("Privacy") {
                Text("Surv does not require an account or network connection. Beacons, pressure history, and packing lists are stored locally on this device.")
            }
            .listRowBackground(SurvTheme.surface)

            Section("Acknowledgements") {
                Text("Product goals, feature selection, and interaction patterns are directly inspired by Trail Sense by Kyle Corry, used under the MIT License. Surv is an independent native iOS implementation and is not affiliated with the Trail Sense project.")
                Text("Trail Sense copyright © 2020–2024 Kyle Corry")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .listRowBackground(SurvTheme.surface)
        }
        .scrollContentBackground(.hidden)
        .navigationTitle("About Surv")
        .navigationBarTitleDisplayMode(.inline)
        .fieldBackground()
    }
}
