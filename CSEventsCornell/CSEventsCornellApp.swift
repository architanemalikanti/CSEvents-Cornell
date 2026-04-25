import SwiftUI

@main
struct CSEventsCornellApp: App {
    @State private var auth = AuthViewModel()
    @State private var eventsVM = EventsViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(auth)
                .environment(eventsVM)
                .dmSansDefault()
        }
    }
}
