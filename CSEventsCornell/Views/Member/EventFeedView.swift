import SwiftUI

struct EventFeedView: View {
    @Environment(EventsViewModel.self) var events

    var body: some View {
        @Bindable var events = events
        return NavigationStack {
            VStack(spacing: 0) {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.secondary)
                    TextField("Search events or clubs...", text: $events.searchText)
                        .font(AppFont.thin(15))
                }
                .padding(12)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal, 16)
                .padding(.bottom, 10)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(EventCategory.allCases) { cat in
                            Button {
                                events.selectedCategory = cat
                            } label: {
                                CategoryPill(category: cat, isSelected: events.selectedCategory == cat)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 16)
                }
                .padding(.bottom, 10)

                Divider()

                if events.filteredEvents.isEmpty {
                    Spacer()
                    VStack(spacing: 12) {
                        Image(systemName: "calendar.badge.exclamationmark")
                            .font(.system(size: 48))
                            .foregroundColor(.secondary)
                        Text("No events found")
                            .font(AppFont.semiBold(17))
                        Text("Try a different category or search term.")
                            .font(AppFont.thin(14))
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 14) {
                            ForEach(events.filteredEvents) { event in
                                NavigationLink(destination: EventDetailView(event: event)) {
                                    EventCard(event: event)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(16)
                    }
                }
            }
            .navigationTitle("CS Events")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    EventFeedView().environment(EventsViewModel())
}
