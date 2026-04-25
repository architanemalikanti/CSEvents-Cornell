import SwiftUI

// MARK: - Reusable follow button used on ClubDetailView
struct FollowButton: View {
    let clubId: String
    let accentHex: String
    @Environment(AuthViewModel.self) var auth

    private var isFollowing: Bool { auth.isFollowing(clubId: clubId) }

    var body: some View {
        Button {
            withAnimation(.spring(response: 0.3)) {
                auth.toggleFollow(clubId: clubId)
            }
        } label: {
            HStack(spacing: 5) {
                Image(systemName: isFollowing ? "checkmark" : "plus")
                    .font(.system(size: 12, weight: .bold))
                Text(isFollowing ? "Following" : "Follow")
                    .font(AppFont.semiBold(13))
            }
            .foregroundColor(isFollowing ? Color(hex: accentHex) : .white)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                isFollowing
                    ? Color.white.opacity(0.2)
                    : Color.white.opacity(0.25)
            )
            .clipShape(Capsule())
            .overlay(
                Capsule()
                    .stroke(Color.white.opacity(isFollowing ? 0.6 : 0), lineWidth: 1.5)
            )
        }
    }
}

// MARK: - Clubs the member is following
struct FollowingView: View {
    @Environment(AuthViewModel.self) var auth
    @Environment(EventsViewModel.self) var eventsVM

    var body: some View {
        Group {
            if auth.followedClubs.isEmpty {
                VStack(spacing: 14) {
                    Spacer()
                    Image(systemName: "person.3")
                        .font(.system(size: 48))
                        .foregroundColor(.secondary)
                    Text("Not following anyone yet")
                        .font(AppFont.semiBold(18))
                    Text("Visit a club page and tap Follow.")
                        .font(AppFont.thin(14))
                        .foregroundColor(.secondary)
                    Spacer()
                }
            } else {
                List {
                    ForEach(auth.followedClubs) { club in
                        NavigationLink(destination: ClubDetailView(club: club)) {
                            HStack(spacing: 14) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color(hex: club.accentHex))
                                        .frame(width: 44, height: 44)
                                    Text(String(club.name.prefix(1)))
                                        .font(AppFont.bold(20))
                                        .foregroundColor(.white)
                                }
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(club.name)
                                        .font(AppFont.semiBold(15))
                                    Text("\(upcomingCount(for: club.id)) upcoming event\(upcomingCount(for: club.id) == 1 ? "" : "s")")
                                        .font(AppFont.thin(13))
                                        .foregroundColor(.secondary)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
            }
        }
        .navigationTitle("Following")
        .navigationBarTitleDisplayMode(.large)
    }

    private func upcomingCount(for clubId: String) -> Int {
        eventsVM.events(for: clubId).filter { $0.date >= Date() }.count
    }
}

#Preview {
    NavigationStack {
        FollowingView()
            .environment(AuthViewModel())
            .environment(EventsViewModel())
    }
}
