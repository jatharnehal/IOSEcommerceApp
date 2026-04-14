import SwiftUI
import Combine

class AuthViewModel: ObservableObject {
    @Published var isLoggedIn = false
    @Published var phone = ""
    @Published var otp = ""

    func sendOTP() {
        print("OTP Sent to \(phone)")
    }

    func verifyOTP() {
        if otp == "1234" {
            isLoggedIn = true
        }
    }
}
