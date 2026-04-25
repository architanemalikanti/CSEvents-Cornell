import SwiftUI

struct SignUpView: View {
    @Environment(AuthViewModel.self) var auth
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var selectedRole: UserRole = .member
    @State private var clubName = ""
    @State private var major = ""
    @State private var selectedYear: CornellYear = .freshman

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                VStack(spacing: 6) {
                    Text("Join CS Events")
                        .font(AppFont.bold(28))
                    Text("Create your account")
                        .font(AppFont.thin(15))
                        .foregroundColor(.secondary)
                }
                .padding(.top, 20)

                Picker("I am a", selection: $selectedRole) {
                    Text("Member").tag(UserRole.member)
                    Text("Club Admin").tag(UserRole.club)
                }
                .pickerStyle(.segmented)

                VStack(spacing: 14) {
                    if selectedRole == .club {
                        labeled("Club Name") {
                            TextField("e.g. URMC", text: $clubName)
                                .font(AppFont.thin(15))
                                .styledInput()
                        }
                    }

                    labeled(selectedRole == .club ? "Admin Name" : "Full Name") {
                        TextField("Your name", text: $name)
                            .font(AppFont.thin(15))
                            .styledInput()
                    }

                    labeled("Cornell Email") {
                        TextField("netid@cornell.edu", text: $email)
                            .font(AppFont.thin(15))
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .styledInput()
                    }

                    if selectedRole == .member {
                        labeled("Major") {
                            TextField("e.g. Computer Science", text: $major)
                                .font(AppFont.thin(15))
                                .styledInput()
                        }

                        labeled("Year") {
                            Picker("Year", selection: $selectedYear) {
                                ForEach(CornellYear.allCases) { yr in
                                    Text(yr.rawValue).tag(yr)
                                }
                            }
                            .pickerStyle(.menu)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(14)
                            .background(Color(.systemGray6))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                    }

                    labeled("Password") {
                        SecureField("••••••••", text: $password)
                            .font(AppFont.thin(15))
                            .styledInput()
                    }

                    labeled("Confirm Password") {
                        SecureField("••••••••", text: $confirmPassword)
                            .font(AppFont.thin(15))
                            .styledInput()
                    }
                }

                Button {
                    auth.signUp(name: name, email: email, password: password,
                                role: selectedRole, clubName: clubName,
                                major: major, year: selectedYear)
                } label: {
                    Text("Create Account")
                        .font(AppFont.semiBold(17))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color(hex: "B31B1B"))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
            }
            .padding(.horizontal, 24)
        }
        .navigationTitle("Create Account")
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private func labeled<Content: View>(_ label: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label).font(AppFont.medium(13)).foregroundColor(.secondary)
            content()
        }
    }
}

private extension View {
    func styledInput() -> some View {
        self
            .padding(14)
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    NavigationStack { SignUpView() }
        .environment(AuthViewModel())
}
