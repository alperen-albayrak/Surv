import CoreLocation
import SwiftUI

struct BeaconsView: View {
    @EnvironmentObject private var store: AppStore
    @EnvironmentObject private var sensors: SensorService
    @State private var showingAdd = false
    let onNavigate: () -> Void

    var body: some View {
        Group {
            if store.beacons.isEmpty {
                ContentUnavailableView {
                    Label("No beacons", systemImage: "mappin.slash")
                } description: {
                    Text("Save a camp, vehicle, water source, or any place you need to find again.")
                } actions: {
                    Button("Add beacon") { showingAdd = true }
                        .buttonStyle(.borderedProminent)
                        .tint(SurvTheme.accent)
                        .foregroundStyle(.black)
                }
            } else {
                List {
                    Section {
                        ForEach(store.beacons) { beacon in
                            BeaconRow(
                                beacon: beacon,
                                currentLocation: sensors.location,
                                isActive: store.activeBeaconID == beacon.id,
                                navigate: {
                                    store.activeBeaconID = beacon.id
                                    onNavigate()
                                }
                            )
                            .listRowBackground(SurvTheme.surface)
                        }
                        .onDelete(perform: store.deleteBeacons)
                    } footer: {
                        Text("Beacons and coordinates are stored only on this device.")
                    }
                }
                .scrollContentBackground(.hidden)
            }
        }
        .navigationTitle("Beacons")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { showingAdd = true } label: {
                    Label("Add beacon", systemImage: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAdd) {
            NavigationStack {
                AddBeaconView(initialLocation: sensors.location)
            }
        }
        .fieldBackground()
    }
}

private struct BeaconRow: View {
    let beacon: Beacon
    let currentLocation: CLLocation?
    let isActive: Bool
    let navigate: () -> Void

    private var distance: String? {
        currentLocation.map { OutdoorMath.formatDistance(OutdoorMath.distance(from: $0.coordinate, to: beacon.coordinate)) }
    }

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: beacon.kind.symbol)
                .font(.title2)
                .foregroundStyle(isActive ? SurvTheme.accent : SurvTheme.sky)
                .frame(width: 38, height: 38)
                .background(SurvTheme.elevated, in: RoundedRectangle(cornerRadius: 11))
            VStack(alignment: .leading, spacing: 3) {
                Text(beacon.name).font(.headline)
                HStack(spacing: 6) {
                    Text(beacon.kind.title)
                    if let distance {
                        Text("·")
                        Text(distance)
                    }
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }
            Spacer()
            Button(isActive ? "Active" : "Navigate", action: navigate)
                .font(.subheadline.weight(.semibold))
                .buttonStyle(.bordered)
                .tint(isActive ? SurvTheme.accent : SurvTheme.sky)
        }
        .padding(.vertical, 6)
    }
}

struct AddBeaconView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: AppStore
    @State private var name = ""
    @State private var note = ""
    @State private var kind: Beacon.Kind = .camp
    @State private var latitude: Double
    @State private var longitude: Double
    @State private var elevation: Double?

    init(initialLocation: CLLocation?) {
        _latitude = State(initialValue: initialLocation?.coordinate.latitude ?? 0)
        _longitude = State(initialValue: initialLocation?.coordinate.longitude ?? 0)
        _elevation = State(initialValue: initialLocation?.altitude)
    }

    var body: some View {
        Form {
            Section("Place") {
                TextField("Name", text: $name)
                Picker("Type", selection: $kind) {
                    ForEach(Beacon.Kind.allCases) { kind in
                        Label(kind.title, systemImage: kind.symbol).tag(kind)
                    }
                }
                TextField("Notes", text: $note, axis: .vertical)
                    .lineLimit(2...5)
            }
            Section("Coordinates") {
                LabeledContent("Latitude") {
                    TextField("Latitude", value: $latitude, format: .number.precision(.fractionLength(5)))
                        .keyboardType(.numbersAndPunctuation)
                        .multilineTextAlignment(.trailing)
                }
                LabeledContent("Longitude") {
                    TextField("Longitude", value: $longitude, format: .number.precision(.fractionLength(5)))
                        .keyboardType(.numbersAndPunctuation)
                        .multilineTextAlignment(.trailing)
                }
            }
        }
        .navigationTitle("New Beacon")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    store.add(Beacon(
                        name: name.trimmingCharacters(in: .whitespacesAndNewlines),
                        latitude: latitude,
                        longitude: longitude,
                        elevation: elevation,
                        note: note.trimmingCharacters(in: .whitespacesAndNewlines),
                        kind: kind
                    ))
                    dismiss()
                }
                .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || !(-90...90).contains(latitude) || !(-180...180).contains(longitude))
            }
        }
    }
}
