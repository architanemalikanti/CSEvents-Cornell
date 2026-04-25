import SwiftUI

struct MyEventsView: View {
    @Environment(EventsViewModel.self) var eventsVM

    private var groupedEvents: [(weekLabel: String, weekStart: Date, events: [Event])] {
        let cal = Calendar.current
        let grouped = Dictionary(grouping: eventsVM.rsvpedEvents) { event -> Date in
            cal.dateInterval(of: .weekOfYear, for: event.date)?.start ?? event.date
        }
        return grouped
            .map { (weekStart, events) in
                (weekLabel: weekHeader(for: weekStart), weekStart: weekStart, events: events.sorted { $0.date < $1.date })
            }
            .sorted { $0.weekStart < $1.weekStart }
    }

    var body: some View {
        NavigationStack {
            Group {
                if eventsVM.rsvpedEvents.isEmpty {
                    VStack(spacing: 14) {
                        Spacer()
                        Image(systemName: "calendar.badge.plus")
                            .font(.system(size: 52))
                            .foregroundColor(.secondary)
                        Text("Nothing here yet")
                            .font(AppFont.semiBold(18))
                        Text("RSVP to events and they'll show up here.")
                            .font(AppFont.thin(14))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                        Spacer()
                    }
                } else {
                    ScrollView {
                        LazyVStack(alignment: .leading, spacing: 24, pinnedViews: .sectionHeaders) {
                            ForEach(groupedEvents, id: \.weekStart) { group in
                                Section {
                                    VStack(spacing: 12) {
                                        ForEach(group.events) { event in
                                            NavigationLink(destination: EventDetailView(event: event)) {
                                                EventCard(event: event)
                                            }
                                            .buttonStyle(.plain)
                                        }
                                    }
                                } header: {
                                    WeekHeader(label: group.weekLabel)
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 16)
                    }
                }
            }
            .navigationTitle("Going")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private func weekHeader(for weekStart: Date) -> String {
        let cal = Calendar.current
        let now = Date()
        let thisWeekStart = cal.dateInterval(of: .weekOfYear, for: now)?.start ?? now
        let nextWeekStart = cal.date(byAdding: .weekOfYear, value: 1, to: thisWeekStart)!

        if weekStart == thisWeekStart {
            return "This Week"
        } else if weekStart == nextWeekStart {
            return "Next Week"
        } else {
            let f = DateFormatter()
            f.dateFormat = "MMMM d"
            return "Week of \(f.string(from: weekStart))"
        }
    }
}

struct WeekHeader: View {
    let label: String

    var body: some View {
        Text(label)
            .font(AppFont.bold(13))
            .foregroundColor(.secondary)
            .kerning(0.5)
            .textCase(.uppercase)
            .padding(.top, 8)
            .padding(.bottom, 2)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    MyEventsView().environment(EventsViewModel())
}
