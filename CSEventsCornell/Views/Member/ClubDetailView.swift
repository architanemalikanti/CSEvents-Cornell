import SwiftUI

struct ClubDetailView: View {
    let club: Club
    @Environment(EventsViewModel.self) var eventsVM
    @Environment(AuthViewModel.self) var auth

    private var allClubEvents: [Event] {
        eventsVM.events(for: club.id)
    }

    private var upcomingEvents: [Event] {
        allClubEvents.filter { $0.date >= Date() }.sorted { $0.date < $1.date }
    }

    private var pastEvents: [Event] {
        allClubEvents.filter { $0.date < Date() }.sorted { $0.date > $1.date }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                // Header banner
                ZStack(alignment: .bottomLeading) {
                    Color(hex: club.accentHex)
                        .frame(maxWidth: .infinity)
                        .frame(height: 160)

                    HStack(alignment: .bottom) {
                        HStack(spacing: 14) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(.white.opacity(0.2))
                                    .frame(width: 64, height: 64)
                                Text(String(club.name.prefix(1)))
                                    .font(AppFont.extraBold(30))
                                    .foregroundColor(.white)
                            }
                            VStack(alignment: .leading, spacing: 4) {
                                Text(club.name)
                                    .font(AppFont.extraBold(22))
                                    .foregroundColor(.white)
                                Text("\(club.memberCount) members")
                                    .font(AppFont.thin(13))
                                    .foregroundColor(.white.opacity(0.85))
                            }
                        }
                        Spacer()
                        FollowButton(clubId: club.id, accentHex: club.accentHex)
                    }
                    .padding(20)
                    .padding(.bottom, 6)
                }

                VStack(alignment: .leading, spacing: 20) {

                    // Description
                    Text(club.description)
                        .font(AppFont.thin(15))
                        .foregroundColor(.secondary)
                        .lineSpacing(4)

                    // Tags
                    HStack(spacing: 8) {
                        ForEach(club.tags, id: \.self) { tag in
                            Text(tag)
                                .font(AppFont.medium(12))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(Color(hex: club.accentHex).opacity(0.1))
                                .foregroundColor(Color(hex: club.accentHex))
                                .clipShape(Capsule())
                        }
                    }

                    Divider()

                    // Upcoming events
                    eventSection(
                        title: "Upcoming",
                        icon: "calendar",
                        events: upcomingEvents,
                        emptyMessage: "No upcoming events scheduled."
                    )

                    if !pastEvents.isEmpty {
                        Divider()
                        eventSection(
                            title: "Past Events",
                            icon: "clock",
                            events: pastEvents,
                            emptyMessage: nil
                        )
                    }
                }
                .padding(20)
            }
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private func eventSection(title: String, icon: String, events: [Event], emptyMessage: String?) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(Color(hex: club.accentHex))
                Text(title)
                    .font(AppFont.semiBold(16))
            }

            if events.isEmpty, let msg = emptyMessage {
                Text(msg)
                    .font(AppFont.thin(14))
                    .foregroundColor(.secondary)
                    .padding(.vertical, 4)
            } else {
                ForEach(events) { event in
                    NavigationLink(destination: EventDetailView(event: event)) {
                        ClubEventCard(event: event, accentHex: club.accentHex)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

// MARK: - Compact event card for the club page
struct ClubEventCard: View {
    let event: Event
    let accentHex: String

    private var isPast: Bool { event.date < Date() }

    private var formattedDate: String {
        let f = DateFormatter()
        f.dateFormat = "MMM d · h:mm a"
        return f.string(from: event.date)
    }

    var body: some View {
        HStack(spacing: 12) {
            // Date badge
            VStack(spacing: 2) {
                Text(dayAbbrev)
                    .font(AppFont.bold(15))
                    .foregroundColor(isPast ? .secondary : Color(hex: accentHex))
                Text(dayNum)
                    .font(AppFont.thin(11))
                    .foregroundColor(.secondary)
            }
            .frame(width: 36)

            Rectangle()
                .fill(isPast ? Color(.systemGray4) : Color(hex: accentHex))
                .frame(width: 2, height: 40)
                .clipShape(Capsule())

            VStack(alignment: .leading, spacing: 3) {
                Text(event.title)
                    .font(AppFont.semiBold(14))
                    .foregroundColor(isPast ? .secondary : .primary)
                    .lineLimit(1)
                HStack(spacing: 4) {
                    Image(systemName: "mappin")
                        .font(.system(size: 10))
                    Text(event.location)
                        .font(AppFont.thin(12))
                }
                .foregroundColor(.secondary)
                .lineLimit(1)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text("\(event.attendeeCount)")
                    .font(AppFont.bold(14))
                    .foregroundColor(isPast ? .secondary : Color(hex: accentHex))
                Text("going")
                    .font(AppFont.thin(10))
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 6)
        .opacity(isPast ? 0.7 : 1)
    }

    private var dayAbbrev: String {
        let f = DateFormatter()
        f.dateFormat = "MMM"
        return f.string(from: event.date).uppercased()
    }

    private var dayNum: String {
        let f = DateFormatter()
        f.dateFormat = "d"
        return f.string(from: event.date)
    }
}

#Preview {
    NavigationStack {
        ClubDetailView(club: Club.all[0])
            .environment(EventsViewModel())
            .environment(AuthViewModel())
    }
}
