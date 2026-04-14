//
//  SplashView.swift
//  EcommerceApp
//
//  Created by OMS Digitization on 14/04/26.
//

import SwiftUI

struct SplashView: View {
    @State private var isActive = false

    var body: some View {
        if isActive {
            MainTabView() 
        } else {
            VStack {
                Spacer()

                Image(systemName: "cart.fill")
                    .resizable()
                    .frame(width: 100, height: 100)
                    .foregroundColor(.blue)

                Text("Ecommerce App")
                    .font(.title)
                    .fontWeight(.bold)

                Spacer()

                Text("Loading...")
                    .foregroundColor(.gray)
                    .padding(.bottom, 20)
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    withAnimation {
                        isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    SplashView()
}
