import SwiftUI
import Observation

@Observable
class AuthViewModel {
    var currentUser: AppUser?
    var isSignedIn = false
    var followedClubIds: Set<String> = []
    var clubBio: String = ""

    func signIn(email: String, password: String, role: UserRole) {
        currentUser = role == .member ? AppUser.mockMember : AppUser.mockClub
        isSignedIn = true
        if role == .club, let clubId = currentUser?.clubId {
            clubBio = Club.find(clubId)?.description ?? ""
        }
    }

    func signUp(name: String, email: String, password: String, role: UserRole,
                clubName: String = "", major: String = "", year: CornellYear = .freshman) {
        currentUser = AppUser(id: UUID().uuidString, name: name, email: email,
                              role: role, clubId: role == .club ? "club_new" : nil,
                              major: major, year: year)
        isSignedIn = true
        if role == .club {
            clubBio = clubName.isEmpty ? "" : "Welcome to \(clubName)! Tell members about your club."
        }
    }

    func signOut() {
        currentUser = nil
        isSignedIn = false
        followedClubIds = []
    }

    func toggleFollow(clubId: String) {
        if followedClubIds.contains(clubId) {
            followedClubIds.remove(clubId)
        } else {
            followedClubIds.insert(clubId)
        }
    }

    func isFollowing(clubId: String) -> Bool {
        followedClubIds.contains(clubId)
    }

    var followedClubs: [Club] {
        Club.all.filter { followedClubIds.contains($0.id) }
    }
}
