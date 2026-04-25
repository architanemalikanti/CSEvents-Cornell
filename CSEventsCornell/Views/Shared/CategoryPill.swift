import SwiftUI

struct CategoryPill: View {
    let category: EventCategory
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: category.icon)
                .font(.system(size: 11, weight: .semibold))
            Text(category.rawValue)
                .font(AppFont.semiBold(13))
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 7)
        .background(isSelected ? category.color : Color(.systemGray6))
        .foregroundColor(isSelected ? .white : .primary)
        .clipShape(Capsule())
    }
}
