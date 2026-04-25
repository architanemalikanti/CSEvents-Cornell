import SwiftUI

struct WelcomeView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()

                VStack(spacing: 0) {
                    Spacer()

                    VStack(spacing: 20) {
                        ZStack {
                            Circle()
                                .fill(Color(hex: "B31B1B"))
                                .frame(width: 100, height: 100)
                            Image(systemName: "calendar.badge.plus")
                                .font(.system(size: 46))
                                .foregroundColor(.white)
                        }
                        .shadow(color: Color(hex: "B31B1B").opacity(0.3), radius: 16, x: 0, y: 8)

                        VStack(spacing: 4) {
                            Text("CS Events")
                                .font(AppFont.extraBold(40))
                                .foregroundColor(Color(hex: "B31B1B"))
                            Text("@ Cornell")
                                .font(AppFont.bold(30))
                                .foregroundColor(.primary)
                        }

                        Text("Your hub for CS & tech club events\non Cornell's campus.")
                            .font(AppFont.thin(16))
                            .multilineTextAlignment(.center)
                            .foregroundColor(.secondary)
                    }

                    Spacer()

                    VStack(spacing: 12) {
                        NavigationLink(destination: SignInView()) {
                            Text("Sign In")
                                .font(AppFont.semiBold(17))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color(hex: "B31B1B"))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }

                        NavigationLink(destination: SignUpView()) {
                            Text("Create Account")
                                .font(AppFont.semiBold(17))
                                .foregroundColor(Color(hex: "B31B1B"))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color(hex: "B31B1B").opacity(0.1))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                    }
                    .padding(.horizontal, 28)
                    .padding(.bottom, 52)
                }
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    WelcomeView()
        .environment(AuthViewModel())
}
