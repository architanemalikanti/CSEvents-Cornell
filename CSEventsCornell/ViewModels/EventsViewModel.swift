import SwiftUI
import Observation

@Observable
class EventsViewModel {
    var events: [Event] = Event.mockEvents()
    var selectedCategory: EventCategory = .all
    var searchText: String = ""

    var filteredEvents: [Event] {
        events
            .filter { selectedCategory == .all || $0.category == selectedCategory }
            .filter { searchText.isEmpty ||
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.clubName.localizedCaseInsensitiveContains(searchText)
            }
            .sorted { $0.date < $1.date }
    }

    var rsvpedEvents: [Event] {
        events.filter { $0.isRSVPed }.sorted { $0.date < $1.date }
    }

    func events(for clubId: String) -> [Event] {
        events.filter { $0.clubId == clubId }.sorted { $0.date < $1.date }
    }

    func toggleRSVP(for event: Event) {
        guard let i = events.firstIndex(where: { $0.id == event.id }) else { return }
        events[i].isRSVPed.toggle()
        events[i].attendeeCount += events[i].isRSVPed ? 1 : -1
    }

    func addEvent(_ event: Event) {
        events.append(event)
    }
}
