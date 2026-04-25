import SwiftUI

struct CreateEventView: View {
    @Environment(AuthViewModel.self) var auth
    @Environment(EventsViewModel.self) var eventsVM

    @State private var title = ""
    @State private var description = ""
    @State private var location = ""
    @State private var startDate = Date().addingTimeInterval(86400)
    @State private var endDate = Date().addingTimeInterval(86400 + 7200)
    @State private var selectedCategory: EventCategory = .techTalk
    @State private var showSuccess = false
    @State private var postedTitle = ""

    private var club: Club? { Club.find(auth.currentUser?.clubId ?? "") }
    private var accent: Color { Color(hex: club?.accentHex ?? "B31B1B") }
    private var canPost: Bool { !title.trimmingCharacters(in: .whitespaces).isEmpty && !location.trimmingCharacters(in: .whitespaces).isEmpty }

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 0) {

                        // Cover placeholder
                        ZStack {
                            LinearGradient(
                                colors: [accent.opacity(0.18), accent.opacity(0.07)],
                                startPoint: .topLeading, endPoint: .bottomTrailing
                            )
                            VStack(spacing: 6) {
                                Image(systemName: "photo.badge.plus")
                                    .font(.system(size: 26, weight: .medium))
                                    .foregroundColor(accent)
                                Text("Add cover photo")
                                    .font(AppFont.medium(13))
                                    .foregroundColor(accent)
                            }
                        }
                        .frame(height: 100)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .padding(.horizontal, 20)
                        .padding(.top, 16)

                        // Event name
                        TextField("Event Name", text: $title)
                            .font(AppFont.bold(26))
                            .padding(.horizontal, 20)
                            .padding(.top, 20)
                            .padding(.bottom, 16)

                        // Start / End time card
                        VStack(spacing: 0) {
                            HStack(spacing: 12) {
                                Image(systemName: "circle.fill")
                                    .font(.system(size: 9))
                                    .foregroundColor(accent)
                                    .frame(width: 16)
                                Text("Start")
                                    .font(AppFont.medium(15))
                                Spacer()
                                DatePicker("", selection: $startDate, displayedComponents: [.date, .hourAndMinute])
                                    .labelsHidden()
                                    .datePickerStyle(.compact)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 14)

                            Divider().padding(.leading, 44)

                            HStack(spacing: 12) {
                                Image(systemName: "circle")
                                    .font(.system(size: 9))
                                    .foregroundColor(.secondary)
                                    .frame(width: 16)
                                Text("End")
                                    .font(AppFont.medium(15))
                                Spacer()
                                DatePicker("", selection: $endDate, displayedComponents: [.date, .hourAndMinute])
                                    .labelsHidden()
                                    .datePickerStyle(.compact)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 14)
                        }
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 1)
                        .padding(.horizontal, 20)

                        // Location + Description card
                        VStack(spacing: 0) {
                            HStack(spacing: 14) {
                                Image(systemName: "mappin.and.ellipse")
                                    .font(.system(size: 15))
                                    .foregroundColor(.secondary)
                                    .frame(width: 20)
                                TextField("Choose Location", text: $location)
                                    .font(AppFont.thin(15))
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 14)

                            Divider().padding(.leading, 50)

                            HStack(alignment: .top, spacing: 14) {
                                Image(systemName: "text.alignleft")
                                    .font(.system(size: 15))
                                    .foregroundColor(.secondary)
                                    .frame(width: 20)
                                    .padding(.top, 1)
                                TextField("Add Description", text: $description, axis: .vertical)
                                    .font(AppFont.thin(15))
                                    .lineLimit(3...7)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 14)
                        }
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 1)
                        .padding(.horizontal, 20)
                        .padding(.top, 10)

                        // Category card
                        VStack(alignment: .leading, spacing: 0) {
                            Text("Category")
                                .font(AppFont.medium(13))
                                .foregroundColor(.secondary)
                                .padding(.horizontal, 16)
                                .padding(.top, 14)
                                .padding(.bottom, 10)

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 8) {
                                    ForEach(EventCategory.allCases.filter { $0 != .all }) { cat in
                                        Button {
                                            withAnimation(.spring(response: 0.25)) {
                                                selectedCategory = cat
                                            }
                                        } label: {
                                            HStack(spacing: 5) {
                                                Image(systemName: cat.icon)
                                                    .font(.system(size: 11, weight: .medium))
                                                Text(cat.rawValue)
                                                    .font(AppFont.medium(13))
                                            }
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 8)
                                            .background(selectedCategory == cat ? cat.color : Color(.systemGray5))
                                            .foregroundColor(selectedCategory == cat ? .white : .primary)
                                            .clipShape(Capsule())
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                                .padding(.horizontal, 16)
                            }
                            .padding(.bottom, 14)
                        }
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 1)
                        .padding(.horizontal, 20)
                        .padding(.top, 10)

                        // Post button
                        Button {
                            postEvent()
                        } label: {
                            Text("Post Event")
                                .font(AppFont.semiBold(17))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(canPost ? accent : Color(.systemGray3))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                                .animation(.easeInOut(duration: 0.2), value: canPost)
                        }
                        .disabled(!canPost)
                        .padding(.horizontal, 20)
                        .padding(.top, 24)
                        .padding(.bottom, 40)
                    }
                }
                .navigationTitle("Post an Event")
                .navigationBarTitleDisplayMode(.inline)

                if showSuccess {
                    PostSuccessOverlay(
                        eventTitle: postedTitle,
                        accentHex: club?.accentHex ?? "B31B1B"
                    ) {
                        withAnimation(.easeOut(duration: 0.2)) { showSuccess = false }
                        resetForm()
                    }
                }
            }
        }
    }

    private func postEvent() {
        guard let user = auth.currentUser else { return }
        let c = Club.find(user.clubId ?? "") ?? Club.all[0]
        postedTitle = title
        let newEvent = Event(
            id: UUID().uuidString,
            clubId: user.clubId ?? "club_new",
            clubName: c.name,
            title: title,
            description: description.isEmpty ? "No description provided." : description,
            date: startDate,
            location: location,
            category: selectedCategory,
            attendeeCount: 0,
            isRSVPed: false,
            accentHex: c.accentHex
        )
        eventsVM.addEvent(newEvent)
        withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
            showSuccess = true
        }
    }

    private func resetForm() {
        title = ""
        description = ""
        location = ""
        startDate = Date().addingTimeInterval(86400)
        endDate = Date().addingTimeInterval(86400 + 7200)
        selectedCategory = .techTalk
    }
}

// MARK: - Success Overlay

struct PostSuccessOverlay: View {
    let eventTitle: String
    let accentHex: String
    let onDone: () -> Void

    @State private var appeared = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.5)
                .ignoresSafeArea()

            VStack(spacing: 26) {
                // Checkmark rings
                ZStack {
                    Circle()
                        .fill(Color(hex: accentHex).opacity(0.08))
                        .frame(width: 120, height: 120)
                    Circle()
                        .fill(Color(hex: accentHex).opacity(0.15))
                        .frame(width: 90, height: 90)
                    Image(systemName: "checkmark")
                        .font(.system(size: 38, weight: .bold))
                        .foregroundColor(Color(hex: accentHex))
                }
                .scaleEffect(appeared ? 1 : 0.4)

                VStack(spacing: 8) {
                    Text("You're live!")
                        .font(AppFont.extraBold(28))

                    Text(eventTitle)
                        .font(AppFont.semiBold(16))
                        .foregroundColor(Color(hex: accentHex))
                        .multilineTextAlignment(.center)
                        .lineLimit(2)

                    Text("Members can now discover and RSVP to your event.")
                        .font(AppFont.thin(15))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .opacity(appeared ? 1 : 0)
                .offset(y: appeared ? 0 : 12)

                Button(action: onDone) {
                    Text("Done")
                        .font(AppFont.semiBold(17))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                        .background(Color(hex: accentHex))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .opacity(appeared ? 1 : 0)
            }
            .padding(32)
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 28))
            .shadow(color: .black.opacity(0.18), radius: 28, x: 0, y: 10)
            .padding(.horizontal, 28)
            .scaleEffect(appeared ? 1 : 0.82)
            .onAppear {
                withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                    appeared = true
                }
            }
        }
    }
}

#Preview {
    CreateEventView()
        .environment(AuthViewModel())
        .environment(EventsViewModel())
}
