//
//  CartView.swift
//  EcommerceApp
//
//  Created by OMS Digitization on 14/04/26.
//

import SwiftUI

struct CartView: View {
    @StateObject var cartVM = CartViewModel()

    var body: some View {
        List(cartVM.cartItems) { item in
            Text(item.name)
        }
        .navigationTitle("Cart")
    }
}

#Preview {
    CartView()
}
