import SwiftUI

struct ClubProfileView: View {
    @Environment(AuthViewModel.self) var auth
    @State private var isEditingBio = false

    private var club: Club? { Club.find(auth.currentUser?.clubId ?? "") }
    private var accent: Color { Color(hex: club?.accentHex ?? "B31B1B") }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {

                    // Cover + avatar
                    ZStack(alignment: .bottomLeading) {
                        LinearGradient(
                            colors: [accent, accent.opacity(0.65)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: 130)

                        HStack(alignment: .bottom) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(Color(.systemBackground))
                                    .frame(width: 86, height: 86)
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(accent)
                                    .frame(width: 72, height: 72)
                                Text(String(club?.name.prefix(1) ?? "?"))
                                    .font(AppFont.extraBold(32))
                                    .foregroundColor(.white)
                            }
                            .offset(y: 28)
                            .padding(.leading, 20)
                            Spacer()
                        }
                    }

                    VStack(alignment: .leading, spacing: 0) {
                        Spacer().frame(height: 36)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(club?.name ?? auth.currentUser?.name ?? "Club")
                                .font(AppFont.bold(22))
                            Text(auth.currentUser?.email ?? "")
                                .font(AppFont.thin(13))
                                .foregroundColor(.secondary)
                            Text("Club Account")
                                .font(AppFont.medium(12))
                                .foregroundColor(accent)
                                .padding(.top, 2)
                        }
                        .padding(.horizontal, 20)

                        Divider().padding(.top, 16)

                        // Bio section
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Text("About")
                                    .font(AppFont.semiBold(15))
                                Spacer()
                                Button {
                                    isEditingBio = true
                                } label: {
                                    HStack(spacing: 4) {
                                        Image(systemName: "pencil")
                                            .font(.system(size: 12, weight: .medium))
                                        Text("Edit")
                                            .font(AppFont.medium(13))
                                    }
                                    .foregroundColor(accent)
                                }
                            }
                            Text(auth.clubBio.isEmpty
                                 ? "Add a description for your club…"
                                 : auth.clubBio)
                                .font(AppFont.thin(15))
                                .foregroundColor(auth.clubBio.isEmpty ? Color.secondary.opacity(0.5) : .secondary)
                                .lineSpacing(3)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 18)

                        Divider()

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
            .navigationTitle("Club Profile")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $isEditingBio) {
                EditBioSheet(initialBio: auth.clubBio, accent: accent) { newBio in
                    auth.clubBio = newBio
                }
            }
        }
    }
}

// MARK: - Edit Bio Sheet

struct EditBioSheet: View {
    let initialBio: String
    let accent: Color
    let onSave: (String) -> Void

    @Environment(\.dismiss) var dismiss
    @State private var bio = ""

    init(initialBio: String, accent: Color, onSave: @escaping (String) -> Void) {
        self.initialBio = initialBio
        self.accent = accent
        self.onSave = onSave
        _bio = State(initialValue: initialBio)
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 14) {
                Text("Tell members what your club is about, who it's for, and why they should get involved.")
                    .font(AppFont.thin(14))
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 20)
                    .padding(.top, 8)

                TextEditor(text: $bio)
                    .font(AppFont.thin(16))
                    .lineSpacing(3)
                    .padding(12)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal, 20)
                    .frame(minHeight: 160)

                Spacer()
            }
            .navigationTitle("Edit Bio")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .font(AppFont.thin(16))
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        onSave(bio)
                        dismiss()
                    }
                    .font(AppFont.semiBold(16))
                    .foregroundColor(accent)
                }
            }
        }
        .presentationDetents([.medium])
    }
}

#Preview {
    ClubProfileView()
        .environment(AuthViewModel())
        .environment(EventsViewModel())
}
