import SwiftUI

struct ProductCardView: View {
    let product: Product

    var body: some View {
        HStack {
            Image(systemName: "photo")
                .frame(width: 50, height: 50)

            VStack(alignment: .leading) {
                Text(product.name).font(.headline)
                Text("$\(product.price)")
            }
        }
    }
}

