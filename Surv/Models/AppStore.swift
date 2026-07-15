import Combine
import Foundation

@MainActor
final class AppStore: ObservableObject {
    @Published var beacons: [Beacon] {
        didSet { save(beacons, key: Keys.beacons) }
    }

    @Published var pressureHistory: [PressureSample] {
        didSet { save(pressureHistory, key: Keys.pressure) }
    }

    @Published var packingItems: [PackingItem] {
        didSet { save(packingItems, key: Keys.packing) }
    }

    @Published var activeBeaconID: UUID? {
        didSet { defaults.set(activeBeaconID?.uuidString, forKey: Keys.activeBeacon) }
    }

    @Published var hasSeenWelcome: Bool {
        didSet { defaults.set(hasSeenWelcome, forKey: Keys.welcome) }
    }

    private let defaults: UserDefaults
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    var activeBeacon: Beacon? {
        beacons.first { $0.id == activeBeaconID }
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        beacons = Self.load([Beacon].self, key: Keys.beacons, from: defaults) ?? []
        pressureHistory = Self.load([PressureSample].self, key: Keys.pressure, from: defaults) ?? []
        packingItems = Self.load([PackingItem].self, key: Keys.packing, from: defaults) ?? Self.defaultPackingItems
        activeBeaconID = defaults.string(forKey: Keys.activeBeacon).flatMap(UUID.init(uuidString:))
        hasSeenWelcome = defaults.bool(forKey: Keys.welcome)
    }

    func add(_ beacon: Beacon) {
        beacons.append(beacon)
    }

    func deleteBeacons(at offsets: IndexSet) {
        let deletedIDs = offsets.map { beacons[$0].id }
        for index in offsets.sorted(by: >) {
            beacons.remove(at: index)
        }
        if let activeBeaconID, deletedIDs.contains(activeBeaconID) {
            self.activeBeaconID = nil
        }
    }

    func recordPressure(_ value: Double, now: Date = Date()) {
        guard pressureHistory.last.map({ now.timeIntervalSince($0.date) >= 15 * 60 }) ?? true else {
            return
        }

        pressureHistory.append(PressureSample(date: now, hectopascals: value))
        let cutoff = now.addingTimeInterval(-48 * 60 * 60)
        pressureHistory.removeAll { $0.date < cutoff }
    }

    private func save<T: Encodable>(_ value: T, key: String) {
        guard let data = try? encoder.encode(value) else { return }
        defaults.set(data, forKey: key)
    }

    private static func load<T: Decodable>(_ type: T.Type, key: String, from defaults: UserDefaults) -> T? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }

    private enum Keys {
        static let beacons = "surv.beacons"
        static let pressure = "surv.pressure"
        static let packing = "surv.packing"
        static let activeBeacon = "surv.activeBeacon"
        static let welcome = "surv.hasSeenWelcome"
    }

    private static let defaultPackingItems = [
        PackingItem(name: "Water"),
        PackingItem(name: "Paper map and compass"),
        PackingItem(name: "First aid kit"),
        PackingItem(name: "Headlamp"),
        PackingItem(name: "Extra layer")
    ]
}
