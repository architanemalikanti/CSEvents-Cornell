import SwiftUI

struct ClubTabView: View {
    var body: some View {
        TabView {
            ClubDashboardView()
                .tabItem {
                    Label("My Events", systemImage: "calendar")
                }

            CreateEventView()
                .tabItem {
                    Label("Post Event", systemImage: "plus.circle.fill")
                }

            ClubProfileView()
                .tabItem {
                    Label("Profile", systemImage: "building.2.fill")
                }
        }
        .tint(Color(hex: "B31B1B"))
    }
}

#Preview {
    ClubTabView()
        .environment(AuthViewModel())
        .environment(EventsViewModel())
}
