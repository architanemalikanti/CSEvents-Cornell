import SwiftUI

struct ClubDashboardView: View {
    @Environment(AuthViewModel.self) var auth
    @Environment(EventsViewModel.self) var eventsVM

    private var clubEvents: [Event] {
        guard let clubId = auth.currentUser?.clubId else { return [] }
        return eventsVM.events(for: clubId)
    }

    private var upcomingEvents: [Event] {
        clubEvents.filter { $0.date >= Date() }.sorted { $0.date < $1.date }
    }

    private var pastEvents: [Event] {
        clubEvents.filter { $0.date < Date() }.sorted { $0.date > $1.date }
    }

    private var accent: Color {
        let clubId = auth.currentUser?.clubId ?? ""
        return Color(hex: Club.find(clubId)?.accentHex ?? "B31B1B")
    }

    var body: some View {
        NavigationStack {
            Group {
                if clubEvents.isEmpty {
                    VStack(spacing: 14) {
                        Spacer()
                        Image(systemName: "calendar.badge.plus")
                            .font(.system(size: 52))
                            .foregroundColor(.secondary)
                        Text("No events posted yet")
                            .font(AppFont.semiBold(18))
                        Text("Use the Post tab to add your first event.")
                            .font(AppFont.thin(14))
                            .foregroundColor(.secondary)
                        Spacer()
                    }
                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 0) {

                            if !upcomingEvents.isEmpty {
                                SectionHeader(label: "Upcoming Events")
                                    .padding(.top, 16)
                                    .padding(.bottom, 8)

                                VStack(spacing: 12) {
                                    ForEach(upcomingEvents) { event in
                                        NavigationLink(destination: ClubEventDetailView(event: event)) {
                                            ClubEventRow(event: event)
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }

                            if !pastEvents.isEmpty {
                                SectionHeader(label: "Past Events")
                                    .padding(.top, upcomingEvents.isEmpty ? 16 : 28)
                                    .padding(.bottom, 8)

                                VStack(spacing: 12) {
                                    ForEach(pastEvents) { event in
                                        NavigationLink(destination: ClubEventDetailView(event: event)) {
                                            ClubEventRow(event: event, isPast: true)
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 24)
                    }
                }
            }
            .navigationTitle("My Events")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - Section Header

struct SectionHeader: View {
    let label: String

    var body: some View {
        Text(label)
            .font(AppFont.bold(13))
            .foregroundColor(.secondary)
            .kerning(0.4)
            .textCase(.uppercase)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

// MARK: - Event Row

struct ClubEventRow: View {
    let event: Event
    var isPast: Bool = false

    private var formattedDate: String {
        let f = DateFormatter()
        f.dateFormat = "MMM d, h:mm a"
        return f.string(from: event.date)
    }

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color(hex: event.accentHex).opacity(isPast ? 0.08 : 0.15))
                    .frame(width: 52, height: 52)
                Image(systemName: event.category.icon)
                    .font(.system(size: 22))
                    .foregroundColor(Color(hex: event.accentHex).opacity(isPast ? 0.5 : 1))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(event.title)
                    .font(AppFont.semiBold(15))
                    .foregroundColor(isPast ? .secondary : .primary)
                    .lineLimit(1)
                Text(formattedDate)
                    .font(AppFont.thin(13))
                    .foregroundColor(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text("\(event.attendeeCount)")
                    .font(AppFont.extraBold(20))
                    .foregroundColor(Color(hex: event.accentHex).opacity(isPast ? 0.5 : 1))
                Text("going")
                    .font(AppFont.thin(11))
                    .foregroundColor(.secondary)
            }
        }
        .padding(14)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 2)
    }
}

#Preview {
    ClubDashboardView()
        .environment(AuthViewModel())
        .environment(EventsViewModel())
}
