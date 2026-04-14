//
//  OTPView.swift
//  EcommerceApp
//
//  Created by OMS Digitization on 14/04/26.
//

import SwiftUI

struct OTPView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @State private var otpFields: [String] = Array(repeating: "", count: 4)

    var body: some View {
        VStack(spacing: 30) {
            Spacer()

            VStack(spacing: 10) {
                Text("Verify OTP")
                    .font(.title)
                    .fontWeight(.bold)

                Text("OTP sent to +91 \(authVM.phone)")
                    .foregroundColor(.gray)
            }

            // OTP Boxes
            HStack(spacing: 15) {
                ForEach(0..<4) { index in
                    TextField("", text: $otpFields[index])
                        .frame(width: 50, height: 50)
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .multilineTextAlignment(.center)
                        .keyboardType(.numberPad)
                        .onChange(of: otpFields[index]) { newValue in
                            // Allow only numbers
                            let filtered = newValue.filter { "0123456789".contains($0) }
                
                            // Limit to 1 character
                            otpFields[index] = String(filtered.prefix(1))
                        }
                }
            }

            // Verify Button
            Button(action: {
                authVM.otp = otpFields.joined()
                authVM.verifyOTP()
            }) {
                Text("Verify OTP")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }

            // Resend
            Button("Resend OTP") {
                authVM.sendOTP()
            }
            .foregroundColor(.blue)

            Spacer()
        }
        .padding()
    }
}

#Preview {
    OTPView()
}
