import Foundation

struct Club: Identifiable {
    let id: String
    let name: String
    let description: String
    let memberCount: Int
    let tags: [String]
    let accentHex: String

    static let all: [Club] = [
        Club(id: "club1",  name: "URMC",
             description: "Underrepresented Minorities in Computing — building community and opportunity for CS students.",
             memberCount: 180, tags: ["Diversity", "Networking"], accentHex: "B31B1B"),
        Club(id: "club2",  name: "Cornell DTI",
             description: "Design and Tech Initiative — products for social good.",
             memberCount: 120, tags: ["Design", "Product"], accentHex: "1B3B8B"),
        Club(id: "club3",  name: "Claude Club Cornell",
             description: "Exploring AI and LLMs together — from prompting to agents to full-stack AI apps.",
             memberCount: 65, tags: ["AI", "LLMs", "Research"], accentHex: "7B3FB8"),
        Club(id: "club4",  name: "Cornell AppDev",
             description: "Building mobile apps for Cornell students. Home of Eatery, Uplift, Volume, and more.",
             memberCount: 90, tags: ["Mobile", "iOS", "Backend"], accentHex: "1B8B4F"),
        Club(id: "club5",  name: "Cornell Data Science",
             description: "Data science projects, workshops, and recruiting.",
             memberCount: 200, tags: ["Data", "ML"], accentHex: "B87B1B"),
        Club(id: "club6",  name: "Cornell Armada",
             description: "Cornell's builder club — turning ideas into products, startups, and everything in between.",
             memberCount: 143, tags: ["Startups", "Building", "Founders"], accentHex: "0A7EA4"),
        Club(id: "club7",  name: "Cursor @ Cornell",
             description: "The official Cornell chapter for Cursor users and AI-powered engineering. We explore how to ship faster, think in agents, and stay ahead as the dev tooling landscape evolves.",
             memberCount: 52, tags: ["AI", "Dev Tools", "Shipping"], accentHex: "2563EB"),
        Club(id: "club8",  name: "Cornell Entrepreneurship Club",
             description: "Cornell's largest entrepreneurship community. We connect founders, host startup hours, and bring world-class operators and investors to campus.",
             memberCount: 310, tags: ["Entrepreneurship", "Founders", "VC"], accentHex: "D97706"),
        Club(id: "club9",  name: "WICC",
             description: "Women in Computing at Cornell — building a stronger, more inclusive community for women in CS.",
             memberCount: 230, tags: ["Diversity", "Community", "Women in Tech"], accentHex: "C026D3"),
    ]

    static func find(_ id: String) -> Club? {
        all.first { $0.id == id }
    }
}
