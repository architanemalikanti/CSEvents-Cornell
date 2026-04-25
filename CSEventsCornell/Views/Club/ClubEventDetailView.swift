import SwiftUI

struct ClubEventDetailView: View {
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

    private var isPast: Bool { event.date < Date() }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                // Hero header
                ZStack(alignment: .bottomLeading) {
                    Color(hex: event.accentHex)
                        .opacity(isPast ? 0.6 : 1)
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

                    // Date + Location
                    VStack(alignment: .leading, spacing: 12) {
                        Label(formattedDate, systemImage: "calendar")
                            .font(AppFont.thin(15))
                        Label(event.location, systemImage: "mappin.and.ellipse")
                            .font(AppFont.thin(15))
                    }

                    Divider()

                    // Turnout card
                    VStack(alignment: .leading, spacing: 10) {
                        Text(isPast ? "Turnout" : "RSVPs")
                            .font(AppFont.semiBold(15))

                        HStack(alignment: .bottom, spacing: 6) {
                            Text("\(currentEvent.attendeeCount)")
                                .font(AppFont.extraBold(48))
                                .foregroundColor(Color(hex: event.accentHex))
                            Text(currentEvent.attendeeCount == 1 ? "person" : "people")
                                .font(AppFont.medium(18))
                                .foregroundColor(.secondary)
                                .padding(.bottom, 8)
                        }

                        HStack(spacing: 8) {
                            Image(systemName: isPast ? "checkmark.circle.fill" : "person.2.fill")
                                .foregroundColor(Color(hex: event.accentHex))
                            Text(isPast
                                 ? "attended this event"
                                 : "have RSVP'd to attend")
                                .font(AppFont.thin(15))
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(18)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(hex: event.accentHex).opacity(0.07))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    Divider()

                    // Description
                    VStack(alignment: .leading, spacing: 8) {
                        Text("About")
                            .font(AppFont.semiBold(15))
                        Text(event.description)
                            .font(AppFont.thin(15))
                            .foregroundColor(.secondary)
                            .lineSpacing(4)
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
        ClubEventDetailView(event: Event.mockEvents()[0])
            .environment(EventsViewModel())
    }
}
