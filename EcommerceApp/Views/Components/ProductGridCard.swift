import SwiftUI

struct ProductGridCard: View {
    var product: Product

    var body: some View {
        VStack(alignment: .leading) {

            AsyncImage(url: URL(string: product.image)) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
                    .frame(height: 100)
            }
            .frame(height: 120)

            Text(product.name)
                .font(.headline)
                .lineLimit(1)

            Text("₹\(product.price)")
                .font(.subheadline)
                .foregroundColor(.green)
        }
        .padding()
        .background(AppColors.cardBackground)
        .cornerRadius(12)
        .shadow(radius: 2)
    }
}
