import SwiftUI

struct EventDetailView: View {
    let event: Event
    @Environment(EventsViewModel.self) var eventsVM

    private var currentEvent: Event {
        eventsVM.events.first { $0.id == event.id } ?? event
    }

    private var formattedDate: String {
        let f = DateFormatter()
        f.dateFormat = "EEEE, MMMM d · h:mm a"
        return f.string(from: event.date)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                ZStack(alignment: .bottomLeading) {
                    Color(hex: event.accentHex)
                        .frame(height: 180)
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(spacing: 5) {
                            Image(systemName: event.category.icon)
                                .font(.system(size: 11, weight: .semibold))
                            Text(event.category.rawValue)
                                .font(AppFont.semiBold(12))
                        }
                        .padding(.horizontal, 10).padding(.vertical, 5)
                        .background(.white.opacity(0.2))
                        .foregroundColor(.white)
                        .clipShape(Capsule())

                        Text(event.title)
                            .font(AppFont.extraBold(26))
                            .foregroundColor(.white)
                    }
                    .padding(20)
                    .padding(.bottom, 8)
                }

                VStack(alignment: .leading, spacing: 22) {
                    if let club = Club.find(event.clubId) {
                        NavigationLink(destination: ClubDetailView(club: club)) {
                            HStack(spacing: 10) {
                                ZStack {
                                    Circle()
                                        .fill(Color(hex: event.accentHex))
                                        .frame(width: 36, height: 36)
                                    Text(String(event.clubName.prefix(1)))
                                        .font(AppFont.bold(15))
                                        .foregroundColor(.white)
                                }
                                VStack(alignment: .leading, spacing: 1) {
                                    Text(event.clubName)
                                        .font(AppFont.semiBold(15))
                                        .foregroundColor(.primary)
                                    Text("View club page")
                                        .font(AppFont.thin(12))
                                        .foregroundColor(Color(hex: event.accentHex))
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.system(size: 12, weight: .semibold))
                                    .foregroundColor(.secondary)
                            }
                        }
                        .buttonStyle(.plain)
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 12) {
                        Label(formattedDate, systemImage: "calendar")
                            .font(AppFont.thin(15))
                        Label(event.location, systemImage: "mappin.and.ellipse")
                            .font(AppFont.thin(15))
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 8) {
                        Text("About")
                            .font(AppFont.semiBold(15))
                        Text(event.description)
                            .font(AppFont.thin(15))
                            .foregroundColor(.secondary)
                            .lineSpacing(4)
                    }

                    Divider()

                    HStack(spacing: 6) {
                        Image(systemName: "person.2.fill")
                            .foregroundColor(Color(hex: event.accentHex))
                        Text("\(currentEvent.attendeeCount) people are going")
                            .font(AppFont.medium(15))
                    }

                    Button {
                        eventsVM.toggleRSVP(for: event)
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: currentEvent.isRSVPed ? "checkmark.circle.fill" : "plus.circle.fill")
                            Text(currentEvent.isRSVPed ? "You're Going!" : "RSVP to Attend")
                        }
                        .font(AppFont.semiBold(17))
                        .foregroundColor(currentEvent.isRSVPed ? Color(hex: "1B8B4F") : .white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(currentEvent.isRSVPed ? Color(hex: "1B8B4F").opacity(0.12) : Color(hex: event.accentHex))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .animation(.spring(response: 0.3), value: currentEvent.isRSVPed)
                    }
                }
                .padding(20)
            }
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        EventDetailView(event: Event.mockEvents()[0])
            .environment(EventsViewModel())
    }
}
