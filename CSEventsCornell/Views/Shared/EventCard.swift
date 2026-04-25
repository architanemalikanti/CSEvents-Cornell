import SwiftUI

struct EventCard: View {
    let event: Event

    private var formattedDate: String {
        let f = DateFormatter()
        f.dateFormat = "MMM d · h:mm a"
        return f.string(from: event.date)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Rectangle()
                .fill(Color(hex: event.accentHex))
                .frame(height: 4)

            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text(event.clubName)
                        .font(AppFont.semiBold(12))
                        .foregroundColor(Color(hex: event.accentHex))
                    Spacer()
                    HStack(spacing: 3) {
                        Image(systemName: event.category.icon)
                            .font(.system(size: 10, weight: .semibold))
                        Text(event.category.rawValue)
                            .font(AppFont.semiBold(11))
                    }
                    .padding(.horizontal, 8).padding(.vertical, 4)
                    .background(event.category.color.opacity(0.12))
                    .foregroundColor(event.category.color)
                    .clipShape(Capsule())
                }

                Text(event.title)
                    .font(AppFont.bold(17))
                    .foregroundColor(.primary)
                    .lineLimit(2)

                VStack(alignment: .leading, spacing: 4) {
                    Label(formattedDate, systemImage: "calendar")
                        .font(AppFont.thin(13))
                        .foregroundColor(.secondary)
                    Label(event.location, systemImage: "mappin.and.ellipse")
                        .font(AppFont.thin(13))
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }

                HStack {
                    Label("\(event.attendeeCount) going", systemImage: "person.2.fill")
                        .font(AppFont.medium(13))
                        .foregroundColor(.secondary)
                    Spacer()
                    if event.isRSVPed {
                        HStack(spacing: 4) {
                            Image(systemName: "checkmark.circle.fill")
                            Text("Going")
                        }
                        .font(AppFont.semiBold(12))
                        .foregroundColor(Color(hex: "1B8B4F"))
                    }
                }
            }
            .padding(14)
        }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: Color.black.opacity(0.07), radius: 8, x: 0, y: 2)
    }
}
