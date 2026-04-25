import SwiftUI

struct MemberTabView: View {
    var body: some View {
        TabView {
            EventFeedView()
                .tabItem {
                    Label("Events", systemImage: "calendar")
                }

            MyEventsView()
                .tabItem {
                    Label("Going", systemImage: "checkmark.circle.fill")
                }

            MemberProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
        }
        .tint(Color(hex: "B31B1B"))
    }
}

#Preview {
    MemberTabView()
        .environment(AuthViewModel())
        .environment(EventsViewModel())
}
