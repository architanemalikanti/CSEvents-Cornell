import SwiftUI

struct MemberProfileView: View {
    @Environment(AuthViewModel.self) var auth
    @Environment(EventsViewModel.self) var eventsVM
    @State private var showFollowing = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {

                    // Cover + avatar
                    ZStack(alignment: .bottomLeading) {
                        // Cover gradient
                        LinearGradient(
                            colors: [Color(hex: "B31B1B"), Color(hex: "7B0F0F")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: 130)

                        // Avatar overlapping cover
                        HStack(alignment: .bottom) {
                            ZStack {
                                Circle()
                                    .fill(Color(.systemBackground))
                                    .frame(width: 84, height: 84)
                                Circle()
                                    .fill(Color(hex: "B31B1B").opacity(0.15))
                                    .frame(width: 78, height: 78)
                                Text(String(auth.currentUser?.name.prefix(1) ?? "?"))
                                    .font(AppFont.extraBold(34))
                                    .foregroundColor(Color(hex: "B31B1B"))
                            }
                            .offset(y: 28)
                            .padding(.leading, 20)

                            Spacer()
                        }
                    }

                    // Info block
                    VStack(alignment: .leading, spacing: 0) {
                        // Spacer for avatar overflow
                        Spacer().frame(height: 36)

                        VStack(alignment: .leading, spacing: 6) {
                            Text(auth.currentUser?.name ?? "Member")
                                .font(AppFont.bold(22))

                            HStack(spacing: 8) {
                                if let major = auth.currentUser?.major, !major.isEmpty {
                                    Label(major, systemImage: "book.fill")
                                        .font(AppFont.thin(13))
                                        .foregroundColor(.secondary)
                                }
                                if let year = auth.currentUser?.year {
                                    Text("·")
                                        .foregroundColor(.secondary)
                                    Text(year.rawValue)
                                        .font(AppFont.medium(13))
                                        .foregroundColor(Color(hex: "B31B1B"))
                                }
                            }

                            Text(auth.currentUser?.email ?? "")
                                .font(AppFont.thin(13))
                                .foregroundColor(.secondary)
                        }
                        .padding(.horizontal, 20)

                        // Stats row
                        HStack(spacing: 0) {
                            StatCell(value: eventsVM.rsvpedEvents.count, label: "Going") {}

                            Divider().frame(height: 32)

                            StatCell(value: auth.followedClubIds.count, label: "Following") {
                                showFollowing = true
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        .padding(.bottom, 8)
                        .navigationDestination(isPresented: $showFollowing) {
                            FollowingView()
                        }

                        Divider()

                        // Settings list
                        VStack(spacing: 0) {
                            ProfileRow(icon: "envelope.fill", label: auth.currentUser?.email ?? "", tint: Color(hex: "1B3B8B"))
                            Divider().padding(.leading, 52)
                            if let major = auth.currentUser?.major, !major.isEmpty {
                                ProfileRow(icon: "book.fill", label: major, tint: Color(hex: "7B3FB8"))
                                Divider().padding(.leading, 52)
                            }
                            if let year = auth.currentUser?.year {
                                ProfileRow(icon: "graduationcap.fill", label: year.rawValue, tint: Color(hex: "B87B1B"))
                                Divider().padding(.leading, 52)
                            }
                        }
                        .padding(.top, 8)

                        // Sign out
                        Button(role: .destructive) {
                            auth.signOut()
                        } label: {
                            HStack(spacing: 10) {
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                                    .frame(width: 28)
                                Text("Sign Out")
                                    .font(AppFont.medium(15))
                            }
                            .foregroundColor(.red)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 16)
                        }
                    }
                    .background(Color(.systemBackground))
                }
            }
            .ignoresSafeArea(edges: .top)
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Subviews

struct StatCell: View {
    let value: Int
    let label: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 2) {
                Text("\(value)")
                    .font(AppFont.bold(22))
                    .foregroundColor(.primary)
                Text(label)
                    .font(AppFont.thin(12))
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
        }
        .buttonStyle(.plain)
    }
}

struct ProfileRow: View {
    let icon: String
    let label: String
    let tint: Color

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 7)
                    .fill(tint.opacity(0.12))
                    .frame(width: 32, height: 32)
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(tint)
            }
            Text(label)
                .font(AppFont.thin(15))
                .foregroundColor(.primary)
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
    }
}

#Preview {
    MemberProfileView()
        .environment(AuthViewModel())
        .environment(EventsViewModel())
}
