import SwiftUI
import Combine


class CartViewModel: ObservableObject {
    @Published var cartItems: [Product] = []

    func addToCart(product: Product) {
        cartItems.append(product)
    }
    
}
