import CoreLocation
import Foundation

struct Beacon: Codable, Identifiable, Hashable {
    enum Kind: String, Codable, CaseIterable, Identifiable {
        case camp
        case car
        case water
        case trail
        case viewpoint
        case warning
        case custom

        var id: String { rawValue }

        var title: String {
            switch self {
            case .camp: return "Camp"
            case .car: return "Vehicle"
            case .water: return "Water"
            case .trail: return "Trail"
            case .viewpoint: return "Viewpoint"
            case .warning: return "Warning"
            case .custom: return "Other"
            }
        }

        var symbol: String {
            switch self {
            case .camp: return "tent.fill"
            case .car: return "car.fill"
            case .water: return "drop.fill"
            case .trail: return "figure.hiking"
            case .viewpoint: return "binoculars.fill"
            case .warning: return "exclamationmark.triangle.fill"
            case .custom: return "mappin"
            }
        }
    }

    let id: UUID
    var name: String
    var latitude: Double
    var longitude: Double
    var elevation: Double?
    var note: String
    var kind: Kind
    let createdAt: Date

    init(
        id: UUID = UUID(),
        name: String,
        latitude: Double,
        longitude: Double,
        elevation: Double? = nil,
        note: String = "",
        kind: Kind = .custom,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.latitude = latitude
        self.longitude = longitude
        self.elevation = elevation
        self.note = note
        self.kind = kind
        self.createdAt = createdAt
    }

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

struct PressureSample: Codable, Identifiable, Hashable {
    let id: UUID
    let date: Date
    let hectopascals: Double

    init(id: UUID = UUID(), date: Date = Date(), hectopascals: Double) {
        self.id = id
        self.date = date
        self.hectopascals = hectopascals
    }
}

struct PackingItem: Codable, Identifiable, Hashable {
    let id: UUID
    var name: String
    var isPacked: Bool

    init(id: UUID = UUID(), name: String, isPacked: Bool = false) {
        self.id = id
        self.name = name
        self.isPacked = isPacked
    }
}
