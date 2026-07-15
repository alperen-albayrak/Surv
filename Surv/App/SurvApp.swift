import SwiftUI

@main
struct SurvApp: App {
    @StateObject private var store = AppStore()
    @StateObject private var sensors = SensorService()
    @StateObject private var torch = TorchService()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
                .environmentObject(sensors)
                .environmentObject(torch)
                .preferredColorScheme(.dark)
                .task {
                    sensors.start()
                }
                .onReceive(sensors.$pressure.compactMap { $0 }) { pressure in
                    store.recordPressure(pressure)
                }
        }
    }
}
