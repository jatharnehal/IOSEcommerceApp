import SwiftUI
import Combine
import Foundation

// MARK: - Login View
struct LoginView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Spacer()

                // Logo / Title
                VStack(spacing: 10) {
                    Image(systemName: "cart.fill")
                        .resizable()
                        .frame(width: 80, height: 80)
                        .foregroundColor(.blue)

                    Text("Welcome Back")
                        .font(.title)
                        .fontWeight(.bold)

                    Text("Login with your mobile number")
                        .foregroundColor(.gray)
                }

                // Phone Input
                VStack(alignment: .leading, spacing: 8) {
                    Text("Mobile Number")
                        .font(.subheadline)
                        .foregroundColor(.gray)

                    HStack {
                        Text("+91")
                            .padding(.leading, 10)

                        TextField("Enter phone number", text: $authVM.phone)
                            .keyboardType(.numberPad)
                            .padding()
                    }
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                }

                // Send OTP Button
                Button(action: {
                    authVM.sendOTP()
                }) {
                    Text("Send OTP")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }

                // Navigation
                NavigationLink(destination: OTPView().environmentObject(authVM)) {
                    Text("Already have OTP? Verify")
                        .foregroundColor(.blue)
                        .font(.footnote)
                }

                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    LoginView()
}
