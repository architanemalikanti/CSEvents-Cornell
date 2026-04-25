import SwiftUI

// MARK: - Font family names
enum AppFont {
    static let dmSans = "DMSans"

    // DM Sans – use these everywhere as the app default
    static func thin(_ size: CGFloat) -> Font { .custom("DMSans-Thin", size: size) }
    static func light(_ size: CGFloat) -> Font { .custom("DMSans-Light", size: size) }
    static func regular(_ size: CGFloat) -> Font { .custom("DMSans-Regular", size: size) }
    static func medium(_ size: CGFloat) -> Font { .custom("DMSans-Medium", size: size) }
    static func semiBold(_ size: CGFloat) -> Font { .custom("DMSans-SemiBold", size: size) }
    static func bold(_ size: CGFloat) -> Font { .custom("DMSans-Bold", size: size) }
    static func extraBold(_ size: CGFloat) -> Font { .custom("DMSans-ExtraBold", size: size) }
    static func italic(_ size: CGFloat) -> Font { .custom("DMSans-Italic", size: size) }

    // Accent fonts
    static func cardo(_ size: CGFloat, weight: CardoWeight = .regular) -> Font {
        .custom("Cardo-\(weight.rawValue)", size: size)
    }
    static func leagueScript(_ size: CGFloat) -> Font { .custom("LeagueScript", size: size) }
    static func libreBodoni(_ size: CGFloat, weight: BodoniWeight = .regular) -> Font {
        .custom("LibreBodoni-\(weight.rawValue)", size: size)
    }

    enum CardoWeight: String { case regular = "Regular", bold = "Bold", italic = "Italic" }
    enum BodoniWeight: String { case regular = "Regular", semiBold = "SemiBold", bold = "Bold" }
}

// MARK: - View modifier to apply DM Sans Thin as the default body font
struct DMSansThinModifier: ViewModifier {
    func body(content: Content) -> some View {
        content.font(AppFont.thin(16))
    }
}

extension View {
    /// Applies DM Sans Thin as the default font for this view tree.
    func dmSansDefault() -> some View {
        self.modifier(DMSansThinModifier())
    }
}
