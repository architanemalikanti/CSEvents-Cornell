import SwiftUI

struct SignInView: View {
    @Environment(AuthViewModel.self) var auth
    @State private var email = ""
    @State private var password = ""
    @State private var selectedRole: UserRole = .member

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                VStack(spacing: 6) {
                    Text("Welcome back")
                        .font(AppFont.bold(28))
                    Text("Sign in to your account")
                        .font(AppFont.thin(15))
                        .foregroundColor(.secondary)
                }
                .padding(.top, 20)

                Picker("I am a", selection: $selectedRole) {
                    Text("Member").tag(UserRole.member)
                    Text("Club").tag(UserRole.club)
                }
                .pickerStyle(.segmented)

                VStack(spacing: 14) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Email").font(AppFont.medium(13)).foregroundColor(.secondary)
                        TextField("you@cornell.edu", text: $email)
                            .font(AppFont.thin(15))
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .padding(14)
                            .background(Color(.systemGray6))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Password").font(AppFont.medium(13)).foregroundColor(.secondary)
                        SecureField("••••••••", text: $password)
                            .font(AppFont.thin(15))
                            .padding(14)
                            .background(Color(.systemGray6))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }

                Button {
                    auth.signIn(email: email, password: password, role: selectedRole)
                } label: {
                    Text("Sign In")
                        .font(AppFont.semiBold(17))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color(hex: "B31B1B"))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }

                VStack(spacing: 10) {
                    Text("Quick Demo")
                        .font(AppFont.medium(12))
                        .foregroundColor(.secondary)
                    HStack(spacing: 10) {
                        Button("Member Demo") {
                            auth.signIn(email: "demo@cornell.edu", password: "demo", role: .member)
                        }
                        .font(AppFont.medium(14))
                        .foregroundColor(Color(hex: "B31B1B"))
                        .padding(.horizontal, 16).padding(.vertical, 10)
                        .background(Color(hex: "B31B1B").opacity(0.08))
                        .clipShape(RoundedRectangle(cornerRadius: 10))

                        Button("Club Demo") {
                            auth.signIn(email: "club@cornell.edu", password: "demo", role: .club)
                        }
                        .font(AppFont.medium(14))
                        .foregroundColor(Color(hex: "1B3B8B"))
                        .padding(.horizontal, 16).padding(.vertical, 10)
                        .background(Color(hex: "1B3B8B").opacity(0.08))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }
            .padding(.horizontal, 24)
        }
        .navigationTitle("Sign In")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { SignInView() }
        .environment(AuthViewModel())
}
