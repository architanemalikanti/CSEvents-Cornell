import Foundation
import SwiftUI

enum EventCategory: String, CaseIterable, Identifiable {
    case all            = "All"
    case techTalk       = "Company Visits"
    case startups       = "Startups"
    case famousSpeakers = "Famous Speakers"
    case career         = "Career Prep"
    case workshop       = "Tech Workshops"
    case infoSession    = "Info Session"
    case awards         = "Awards"
    case hackathon      = "Hackathon"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .all:            return "square.grid.2x2.fill"
        case .techTalk:       return "building.2.fill"
        case .startups:       return "rocket.fill"
        case .famousSpeakers: return "star.fill"
        case .career:         return "briefcase.fill"
        case .workshop:       return "hammer.fill"
        case .infoSession:    return "info.circle.fill"
        case .awards:         return "trophy.fill"
        case .hackathon:      return "laptopcomputer"
        }
    }

    var color: Color {
        switch self {
        case .all:            return .gray
        case .techTalk:       return Color(hex: "B31B1B")
        case .startups:       return Color(hex: "0A7EA4")
        case .famousSpeakers: return Color(hex: "C9A020")
        case .career:         return Color(hex: "1B3B8B")
        case .workshop:       return Color(hex: "B87B1B")
        case .infoSession:    return Color(hex: "7B3FB8")
        case .awards:         return Color(hex: "B31B1B")
        case .hackathon:      return Color(hex: "E05C2B")
        }
    }
}

struct Event: Identifiable {
    let id: String
    let clubId: String
    let clubName: String
    let title: String
    let description: String
    let date: Date
    let location: String
    let category: EventCategory
    var attendeeCount: Int
    var isRSVPed: Bool
    let accentHex: String

    static func mockEvents() -> [Event] {
        let cal = Calendar.current
        let now = Date()
        func days(_ n: Int) -> Date { cal.date(byAdding: .day, value: n, to: now)! }

        return [

            // ── URMC ─────────────────────────────────────────────────────────
            Event(id: "e1", clubId: "club1", clubName: "URMC",
                  title: "Annual Awards Dinner",
                  description: "Join URMC for our annual awards ceremony celebrating the achievements of underrepresented students in computing. Dinner, awards, and networking with industry professionals. Dress code: business casual.",
                  date: days(5), location: "Statler Hotel, Grand Ballroom",
                  category: .awards, attendeeCount: 142, isRSVPed: false, accentHex: "B31B1B"),

            Event(id: "e6", clubId: "club1", clubName: "URMC",
                  title: "Resume Review & Career Prep",
                  description: "Bring your resume! URMC is hosting a career prep session with feedback from upperclassmen and alumni working in big tech and startups.",
                  date: days(14), location: "Rhodes Hall 253",
                  category: .career, attendeeCount: 38, isRSVPed: false, accentHex: "B31B1B"),

            // ── Cornell DTI ───────────────────────────────────────────────────
            Event(id: "e2", clubId: "club2", clubName: "Cornell DTI",
                  title: "Jane Street: Quant Trading 101",
                  description: "Jane Street recruiters and traders come to campus to talk about quantitative trading, their culture, and internship opportunities. Snacks provided. Q&A session to follow.",
                  date: days(3), location: "Gates Hall G01",
                  category: .techTalk, attendeeCount: 89, isRSVPed: true, accentHex: "1B3B8B"),

            Event(id: "e7", clubId: "club2", clubName: "Cornell DTI",
                  title: "BigRed//Hacks X",
                  description: "Cornell's largest hackathon is back! 36 hours of hacking, workshops, speakers, and prizes. All skill levels welcome. Team size: 1–4.",
                  date: days(21), location: "Duffield Hall",
                  category: .hackathon, attendeeCount: 320, isRSVPed: false, accentHex: "1B3B8B"),

            // ── Claude Club Cornell ───────────────────────────────────────────
            Event(id: "e3", clubId: "club3", clubName: "Claude Club Cornell",
                  title: "Ramp Comes to Campus",
                  description: "Engineers from Ramp share how they build at scale, their tech stack, and what makes Ramp's eng culture unique. Recruiting info for SWE internships and new grad roles.",
                  date: days(7), location: "Bloomberg 161",
                  category: .techTalk, attendeeCount: 67, isRSVPed: false, accentHex: "7B3FB8"),

            Event(id: "e10", clubId: "club3", clubName: "Claude Club Cornell",
                  title: "Pre-Hackathon Mixer",
                  description: "Come meet potential teammates before the hackathon! Light snacks will be provided. This is your last chance to get Claude Pro before the builder day — we'll have a sign-up station on site. Whether you have an idea or are looking to join one, this is the place to be.",
                  date: days(1), location: "Hollister Hall 368",
                  category: .infoSession, attendeeCount: 74, isRSVPed: false, accentHex: "7B3FB8"),

            // ── Cornell AppDev ────────────────────────────────────────────────
            Event(id: "e4", clubId: "club4", clubName: "Cornell AppDev",
                  title: "Spring Project Showcase",
                  description: "Come see what Cornell AppDev has been building all semester! Live demos of Eatery, Uplift, Volume, and more. Free food, merch, and raffle prizes.",
                  date: days(10), location: "Duffield Hall Atrium",
                  category: .infoSession, attendeeCount: 203, isRSVPed: false, accentHex: "7B3FB8"),

            Event(id: "e11", clubId: "club4", clubName: "Cornell AppDev",
                  title: "Info Session: Join AppDev",
                  description: "Curious about Cornell AppDev? Come learn about our three project teams — Digital Product Design, iOS, and Backend Engineering. We'll walk through what each role does, how our semester works, and what it looks like to ship a real product used by thousands of Cornell students. Food provided. Olin Hall 155.",
                  date: days(4), location: "Olin Hall 155",
                  category: .infoSession, attendeeCount: 91, isRSVPed: false, accentHex: "1B8B4F"),

            Event(id: "e12", clubId: "club4", clubName: "Cornell AppDev",
                  title: "AppDev × WICC: Resume Review",
                  description: "Cornell AppDev and WICC are teaming up for a joint resume review night. Bring your resume and get feedback from AppDev PMs, designers, and engineers as well as WICC mentors. All majors and experience levels welcome.",
                  date: days(13), location: "Gates Hall 310",
                  category: .career, attendeeCount: 57, isRSVPed: false, accentHex: "1B8B4F"),

            Event(id: "e13", clubId: "club4", clubName: "Cornell AppDev",
                  title: "AppDev × URMC: Networking Night",
                  description: "Cornell AppDev and URMC are co-hosting a networking night for underrepresented students in computing. Meet AppDev members, learn about our projects, and connect with peers over food and drinks. All are welcome.",
                  date: days(16), location: "Duffield Hall Atrium",
                  category: .infoSession, attendeeCount: 83, isRSVPed: false, accentHex: "1B8B4F"),

            Event(id: "e14", clubId: "club4", clubName: "Cornell AppDev",
                  title: "AppDev × Cornell Data Science: AI in Mobile",
                  description: "Cornell AppDev and Cornell Data Science are hosting a joint info session on bringing machine learning into mobile products. AppDev engineers will demo on-device ML features in their apps, and CDS members will walk through model integration patterns. A great event if you're interested in the intersection of mobile and AI.",
                  date: days(19), location: "Rhodes Hall 471",
                  category: .infoSession, attendeeCount: 62, isRSVPed: false, accentHex: "1B8B4F"),

            // ── Cornell Data Science ──────────────────────────────────────────
            Event(id: "e5", clubId: "club5", clubName: "Cornell Data Science",
                  title: "Intro to ML Workshop",
                  description: "A hands-on workshop covering machine learning fundamentals using Python and scikit-learn. We'll walk through classification, regression, and model evaluation. Bring your laptop!",
                  date: days(2), location: "Upson Hall 202",
                  category: .workshop, attendeeCount: 55, isRSVPed: true, accentHex: "B87B1B"),

            // ── Cornell Armada ────────────────────────────────────────────────
            Event(id: "e8", clubId: "club6", clubName: "Cornell Armada",
                  title: "YC Comes to Cornell",
                  description: "Y Combinator partners Jared Friedman and Diane Hu are coming to Cornell for an intimate fireside chat. Jared leads YC's software and AI investing and was co-founder of Scribd. Diane is a former founder and YC partner who focuses on technical founders building hard things. They'll talk about what makes a great early-stage startup, how to think about founding in college, what YC is really looking for in an application, and how AI is reshaping what's possible for small teams. There will be an extended Q&A — bring your ideas and your questions.",
                  date: days(9), location: "Gates Hall G01",
                  category: .startups, attendeeCount: 184, isRSVPed: false, accentHex: "0A7EA4"),

            // ── Cursor @ Cornell ──────────────────────────────────────────────
            Event(id: "e15", clubId: "club7", clubName: "Cursor @ Cornell",
                  title: "Cursor @ Cornell: First Meeting",
                  description: "The first ever Cursor @ Cornell meeting. We'll talk about how to ship faster with AI-powered tools, how to think about agents and multi-file edits, and what it means to stay ahead as the dev tooling landscape moves incredibly fast. Whether you're already using Cursor daily or just getting started, come share what you're building and how AI is changing the way you write code. Pizza provided.",
                  date: days(6), location: "Gates Hall 122",
                  category: .infoSession, attendeeCount: 48, isRSVPed: false, accentHex: "2563EB"),

            // ── Cornell Entrepreneurship Club ─────────────────────────────────
            Event(id: "e16", clubId: "club8", clubName: "Cornell Entrepreneurship Club",
                  title: "Startup Hours",
                  description: "Cornell Entrepreneurship Club's flagship weekly event. Founders, builders, and anyone with an idea in their notes app — come hang, get feedback, and meet people who are building. No agenda, no pitches required. Just good conversations and free coffee at eHub.",
                  date: days(11), location: "eHub, Collegetown",
                  category: .startups, attendeeCount: 96, isRSVPed: false, accentHex: "D97706"),

            Event(id: "e17", clubId: "club8", clubName: "Cornell Entrepreneurship Club",
                  title: "Cory Levy: Z Fellows & Betting on Young Founders",
                  description: "Cory Levy — co-founder of Z Fellows, the world's youngest startup fellowship — is coming to eHub Collegetown for a candid conversation about what it takes to bet on college founders. Z Fellows has backed hundreds of student founders with checks, community, and mentorship. Cory will talk about how Z Fellows finds and evaluates founders at the earliest stage, what makes a college student worth betting on before they have traction or a team, and why now is the best time in history to start something. Come ready to ask anything.",
                  date: days(8), location: "eHub, Collegetown",
                  category: .famousSpeakers, attendeeCount: 137, isRSVPed: false, accentHex: "D97706"),

            // ── Famous Speakers ───────────────────────────────────────────────
            Event(id: "e9", clubId: "club4", clubName: "Cornell AppDev",
                  title: "Alex Pall: From Chainsmokers to Mantis VC",
                  description: "Alex Pall — one half of the Grammy-winning Chainsmokers and co-founder of Mantis Ventures — is coming to Cornell to talk about building at the intersection of culture and capital. Mantis has backed over 60 companies including Lyft, Calm, and Order. Alex will share what he's learned moving from artist to investor, how he thinks about founder-market fit, why he bets on companies that sit at the crossroads of entertainment and tech, and what Cornell students should know about building something people actually care about.",
                  date: days(17), location: "Statler Hall Auditorium",
                  category: .famousSpeakers, attendeeCount: 261, isRSVPed: false, accentHex: "C9A020"),

            // ── WICC ──────────────────────────────────────────────────────────
            Event(id: "e18", clubId: "club9", clubName: "WICC",
                  title: "Women in Tech Panel: Breaking into Big Tech",
                  description: "WICC hosts a panel of women engineers and PMs from Google, Meta, and Stripe sharing their recruiting journeys, what internship applications actually look like from the inside, and how to build your confidence in technical interviews. Open to all Cornell students. Light refreshments provided.",
                  date: days(12), location: "Phillips Hall 101",
                  category: .career, attendeeCount: 108, isRSVPed: false, accentHex: "C026D3"),

            Event(id: "e19", clubId: "club9", clubName: "WICC",
                  title: "WICC Mentorship Kickoff",
                  description: "Kicking off WICC's spring mentorship program pairing upperclasswomen and graduate students with freshman and sophomore women in CS. Come meet your mentor or mentee, get matched if you haven't been yet, and hear from past participants about how the program shaped their Cornell experience.",
                  date: days(3), location: "Gates Hall Atrium",
                  category: .infoSession, attendeeCount: 72, isRSVPed: false, accentHex: "C026D3"),

            // ── Company Visits (+3) ───────────────────────────────────────────
            Event(id: "e20", clubId: "club3", clubName: "Claude Club Cornell",
                  title: "Anthropic Engineers at Cornell",
                  description: "Members of Anthropic's engineering and research teams are visiting campus for an evening of talks and Q&A. Topics will include how Claude is built, what it's like to work on frontier AI systems, and what Anthropic looks for in new grads and interns. One of the most sought-after events of the semester — come early.",
                  date: days(15), location: "Gates Hall G01",
                  category: .techTalk, attendeeCount: 212, isRSVPed: false, accentHex: "7B3FB8"),

            Event(id: "e21", clubId: "club2", clubName: "Cornell DTI",
                  title: "Figma: Designing at Scale",
                  description: "Figma's design and product team comes to Cornell to talk about building collaborative design tools at scale. They'll cover how Figma is built, how design and engineering work together, and what it looks like to intern or join Figma full-time. Portfolio review slots available — sign up at the door.",
                  date: days(22), location: "Upson Hall 202",
                  category: .techTalk, attendeeCount: 94, isRSVPed: false, accentHex: "1B3B8B"),

            Event(id: "e22", clubId: "club5", clubName: "Cornell Data Science",
                  title: "Goldman Sachs Engineering Night",
                  description: "Goldman Sachs engineers from the Quantitative Strategies and Platform teams are visiting Cornell for a technical talk and recruiting session. They'll cover Goldman's engineering culture, the kinds of problems their SWE and quant teams solve, and what the internship process looks like. Resume drops accepted on-site.",
                  date: days(18), location: "Rhodes Hall 471",
                  category: .techTalk, attendeeCount: 118, isRSVPed: false, accentHex: "B87B1B"),

            // ── Startups (+3) ────────────────────────────────────────────────
            Event(id: "e23", clubId: "club6", clubName: "Cornell Armada",
                  title: "Cornell Armada Demo Day",
                  description: "The semester's culminating event — Cornell Armada members demo the products and startups they've been building all year. Live pitches, product demos, and a vote for best project. Investors, alumni founders, and the broader Cornell CS community are invited. Doors open 30 minutes before showtime.",
                  date: days(25), location: "Duffield Hall Atrium",
                  category: .startups, attendeeCount: 175, isRSVPed: false, accentHex: "0A7EA4"),

            Event(id: "e24", clubId: "club8", clubName: "Cornell Entrepreneurship Club",
                  title: "How to Raise Your First Round",
                  description: "A no-fluff workshop on early-stage fundraising for student founders. We'll cover how to think about when (and whether) to raise, how to write a SAFE, how to find angel investors, and what a seed deck actually needs to contain. Featuring two Cornell alumni who have recently closed pre-seed rounds.",
                  date: days(20), location: "eHub, Collegetown",
                  category: .startups, attendeeCount: 61, isRSVPed: false, accentHex: "D97706"),

            Event(id: "e25", clubId: "club6", clubName: "Cornell Armada",
                  title: "Building in Public: Founder Roundtable",
                  description: "A small-group roundtable for founders and builders who are actively working on something. Come share your progress, your blockers, and what you've learned. No decks, no pitches — just honest conversation about what it takes to keep building. Limited to 25 people so everyone gets to talk.",
                  date: days(13), location: "Hollister Hall 368",
                  category: .startups, attendeeCount: 25, isRSVPed: false, accentHex: "0A7EA4"),

            // ── Famous Speakers (+3) ─────────────────────────────────────────
            Event(id: "e26", clubId: "club8", clubName: "Cornell Entrepreneurship Club",
                  title: "Garry Tan: YC, Startup Cities, and the Future",
                  description: "Garry Tan — CEO of Y Combinator and former co-founder of Initialized Capital — is coming to Cornell for a rare in-person conversation. Garry will talk about what's changed at YC under his leadership, how he thinks about funding student founders, his views on SF and startup density, and where he sees the next generation of consequential companies being built. One of the highest-profile visits to Cornell in years.",
                  date: days(28), location: "Statler Hall Auditorium",
                  category: .famousSpeakers, attendeeCount: 340, isRSVPed: false, accentHex: "D97706"),

            Event(id: "e27", clubId: "club2", clubName: "Cornell DTI",
                  title: "Emmett Shear: From Twitch to What's Next",
                  description: "Emmett Shear — co-founder and former CEO of Twitch, and former interim CEO of OpenAI — is visiting campus for an honest conversation about building, scaling, and the AI moment we're in. He'll talk about how Twitch grew from a tiny team, what he learned at OpenAI, and how he thinks about the long-term trajectory of AI and its impact on software companies.",
                  date: days(30), location: "Gates Hall G01",
                  category: .famousSpeakers, attendeeCount: 295, isRSVPed: false, accentHex: "1B3B8B"),

            Event(id: "e28", clubId: "club3", clubName: "Claude Club Cornell",
                  title: "Sriram Krishnan: AI Policy & a16z",
                  description: "Sriram Krishnan — general partner at a16z and former Senior Policy Advisor for AI at the White House OSTP — is joining Claude Club Cornell for a talk on where AI policy is headed and how it intersects with startup investing. He'll share what he saw working inside the government, how a16z thinks about AI risk and regulation, and what the AI wave means for people entering tech today.",
                  date: days(23), location: "Bloomberg 161",
                  category: .famousSpeakers, attendeeCount: 188, isRSVPed: false, accentHex: "7B3FB8"),

            // ── Career Prep (+2) ─────────────────────────────────────────────
            Event(id: "e29", clubId: "club5", clubName: "Cornell Data Science",
                  title: "Mock Technical Interview Night",
                  description: "Practice coding interviews in a low-stakes environment with peer interviewers. Rounds are 45 minutes and follow real interview formats from Google, Meta, and Jane Street. Sign up for a time slot when you arrive. Feedback session afterward with CS PhD students who have completed recruiting cycles at top firms.",
                  date: days(10), location: "Gates Hall 310",
                  category: .career, attendeeCount: 44, isRSVPed: false, accentHex: "B87B1B"),

            Event(id: "e30", clubId: "club1", clubName: "URMC",
                  title: "From Intern to Full-Time: Alumni Panel",
                  description: "URMC alumni who converted internships at companies like Apple, Spotify, and Palantir share exactly how they did it. What made the difference, how to make the most of 12 weeks, how to navigate return offer timelines, and what to do if the offer doesn't come. Candid, practical, and specific. Open to all.",
                  date: days(16), location: "Rhodes Hall 253",
                  category: .career, attendeeCount: 67, isRSVPed: false, accentHex: "B31B1B"),

            // ── Tech Workshops (+4) ──────────────────────────────────────────
            Event(id: "e31", clubId: "club4", clubName: "Cornell AppDev",
                  title: "Build Your First iOS App",
                  description: "A beginner-friendly workshop walking through how to build and ship a simple iOS app using SwiftUI. No prior Swift experience needed. By the end of the session you'll have a working app running on the simulator. Bring your MacBook with Xcode installed. AppDev engineers will float to help troubleshoot.",
                  date: days(7), location: "Duffield Hall 494",
                  category: .workshop, attendeeCount: 71, isRSVPed: false, accentHex: "1B8B4F"),

            Event(id: "e32", clubId: "club3", clubName: "Claude Club Cornell",
                  title: "Building with the Claude API",
                  description: "A hands-on workshop covering the Anthropic API from scratch. We'll go from your first API call all the way to building a multi-turn agent with tool use. Claude Club members will walk through real demos and you'll leave with a working project. Bring your laptop — API keys provided for attendees.",
                  date: days(4), location: "Gates Hall 122",
                  category: .workshop, attendeeCount: 58, isRSVPed: false, accentHex: "7B3FB8"),

            Event(id: "e33", clubId: "club2", clubName: "Cornell DTI",
                  title: "Intro to Next.js: Full-Stack in an Afternoon",
                  description: "Cornell DTI's engineering team walks you through building a full-stack web app with Next.js 14, covering the App Router, server components, API routes, and deploying to Vercel. Intermediate React knowledge helpful but not required. All materials provided.",
                  date: days(11), location: "Upson Hall 146",
                  category: .workshop, attendeeCount: 63, isRSVPed: false, accentHex: "1B3B8B"),

            Event(id: "e34", clubId: "club5", clubName: "Cornell Data Science",
                  title: "SQL & Data Engineering Bootcamp",
                  description: "A focused two-hour workshop covering SQL fundamentals, query optimization, and basic data pipeline patterns. We'll use real datasets and walk through the kinds of problems that come up in data engineering and analytics interviews. Targeted at students who know some Python but haven't used SQL much.",
                  date: days(14), location: "Rhodes Hall 471",
                  category: .workshop, attendeeCount: 49, isRSVPed: false, accentHex: "B87B1B"),

            // ── Awards (+4) ──────────────────────────────────────────────────
            Event(id: "e35", clubId: "club1", clubName: "URMC",
                  title: "Cornell CS Awards Night",
                  description: "The biggest night of the year for Cornell's CS community. Awards for academic excellence, research contributions, and community impact across all CS-adjacent clubs. Keynote from a Cornell CS alum who has gone on to make a significant mark in the industry. Formal attire encouraged. Tickets required.",
                  date: days(32), location: "Statler Hotel, Grand Ballroom",
                  category: .awards, attendeeCount: 230, isRSVPed: false, accentHex: "B31B1B"),

            Event(id: "e36", clubId: "club2", clubName: "Cornell DTI",
                  title: "DTI End-of-Year Awards",
                  description: "Cornell DTI celebrates the semester with awards for best product, best design, and most impactful project. All three product teams — Digital Product Design, iOS, and Backend — present their year's work. Alumni sponsors attend and vote on a people's choice award. Alumni mixer to follow.",
                  date: days(35), location: "Duffield Hall Atrium",
                  category: .awards, attendeeCount: 116, isRSVPed: false, accentHex: "1B3B8B"),

            Event(id: "e37", clubId: "club8", clubName: "Cornell Entrepreneurship Club",
                  title: "Entrepreneurship Cup Finals",
                  description: "The final round of Cornell's student startup competition. Eight teams pitch to a panel of investors and founders for a shot at $10,000 in non-dilutive prize money, VC office hours, and media coverage. Open to all Cornell students as spectators. One of the most electric events of the spring semester.",
                  date: days(27), location: "Statler Hall Auditorium",
                  category: .awards, attendeeCount: 195, isRSVPed: false, accentHex: "D97706"),

            Event(id: "e38", clubId: "club4", clubName: "Cornell AppDev",
                  title: "AppDev Semester Banquet & Awards",
                  description: "AppDev's end-of-semester celebration for all members. We'll recap the semester across all three product teams, give out awards for best PR, best design, and most improved member, and welcome incoming recruits. Catered dinner. All current and incoming members welcome.",
                  date: days(33), location: "Statler Hotel, Carrier Ballroom",
                  category: .awards, attendeeCount: 88, isRSVPed: false, accentHex: "1B8B4F"),

            // ── Hackathon (+4) ───────────────────────────────────────────────
            Event(id: "e39", clubId: "club7", clubName: "Cursor @ Cornell",
                  title: "Cursor × AppDev AI Builder Day",
                  description: "A one-day hackathon co-hosted by Cursor @ Cornell and Cornell AppDev focused entirely on building with AI tools. Teams have 8 hours to ship something real using Cursor, Claude, or any AI-powered stack. Judges from Cursor and Anthropic will evaluate projects. Prizes, swag, and bragging rights. Teams of 2–3.",
                  date: days(26), location: "Duffield Hall 494",
                  category: .hackathon, attendeeCount: 143, isRSVPed: false, accentHex: "2563EB"),

            Event(id: "e40", clubId: "club6", clubName: "Cornell Armada",
                  title: "Cornell AI Hackathon",
                  description: "Cornell Armada's inaugural AI-focused hackathon — 24 hours to build an AI-powered product from scratch. Open theme. API credits for OpenAI, Anthropic, and Replicate provided to all teams. Mentors from the industry available throughout. Grand prize: $2,500 and introductions to three seed-stage investors.",
                  date: days(38), location: "Gates Hall G01",
                  category: .hackathon, attendeeCount: 210, isRSVPed: false, accentHex: "0A7EA4"),

            Event(id: "e41", clubId: "club2", clubName: "Cornell DTI",
                  title: "HackNY Prep Night",
                  description: "Getting ready to apply or attend HackNY? Cornell DTI is running a prep night covering what HackNY looks for, how to write a strong application, what the hackathon experience is actually like, and how to maximize the summer fellowship. Past HackNY fellows from Cornell will share their experiences.",
                  date: days(9), location: "Upson Hall 202",
                  category: .hackathon, attendeeCount: 39, isRSVPed: false, accentHex: "1B3B8B"),

            Event(id: "e42", clubId: "club6", clubName: "Cornell Armada",
                  title: "TreeHacks Team Formation Night",
                  description: "Heading to TreeHacks at Stanford? Cornell Armada is hosting a team formation night for Cornell students attending or hoping to attend. Pitch your idea, find co-hackers with complementary skills, and start planning. We'll also do a quick workshop on what makes a strong hackathon project in a competitive field.",
                  date: days(2), location: "Hollister Hall 368",
                  category: .hackathon, attendeeCount: 33, isRSVPed: false, accentHex: "0A7EA4"),
        ]
    }
}

// MARK: - Color hex init
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default: (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(.sRGB, red: Double(r) / 255, green: Double(g) / 255, blue: Double(b) / 255, opacity: Double(a) / 255)
    }
}
