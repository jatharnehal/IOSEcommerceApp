//
//  ProductDetailView.swift
//  EcommerceApp
//
//  Created by OMS Digitization on 14/04/26.
//

import SwiftUI

struct ProductDetailView: View {
    let product: Product
    @StateObject var cartVM = CartViewModel()

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "photo")
                .frame(height: 200)

            Text(product.name).font(.title)
            Text(product.description)
            Text("$\(product.price)")

            Button("Add to Cart") {
                cartVM.addToCart(product: product)
            }
        }.padding()
    }
}

