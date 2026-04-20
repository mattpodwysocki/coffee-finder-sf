import SwiftUI
import MapboxMaps

@main
struct CoffeFinderApp: App {
    init() {
        MapboxOptions.accessToken = Config.mapboxToken
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
