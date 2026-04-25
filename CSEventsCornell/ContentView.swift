import SwiftUI

struct ContentView: View {
    @Environment(AuthViewModel.self) var auth

    var body: some View {
        Group {
            if auth.isSignedIn, let user = auth.currentUser {
                if user.role == .member {
                    MemberTabView()
                } else {
                    ClubTabView()
                }
            } else {
                WelcomeView()
            }
        }
        .animation(.easeInOut(duration: 0.25), value: auth.isSignedIn)
    }
}

#Preview {
    ContentView()
        .environment(AuthViewModel())
        .environment(EventsViewModel())
}
