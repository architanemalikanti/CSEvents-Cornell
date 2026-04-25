import Foundation

enum UserRole: String {
    case member = "member"
    case club = "club"
}

enum CornellYear: String, CaseIterable, Identifiable {
    case freshman  = "Freshman"
    case sophomore = "Sophomore"
    case junior    = "Junior"
    case senior    = "Senior"
    case grad      = "Grad Student"
    var id: String { rawValue }
}

struct AppUser: Identifiable {
    let id: String
    let name: String
    let email: String
    let role: UserRole
    let clubId: String?
    var major: String
    var year: CornellYear

    static let mockMember = AppUser(
        id: "u1",
        name: "Archita N.",
        email: "an123@cornell.edu",
        role: .member,
        clubId: nil,
        major: "Computer Science",
        year: .junior
    )

    static let mockClub = AppUser(
        id: "u2",
        name: "URMC Admin",
        email: "urmc@cornell.edu",
        role: .club,
        clubId: "club1",
        major: "",
        year: .senior
    )
}
