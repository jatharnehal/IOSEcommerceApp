import SwiftUI

struct BannerView: View {
    var imageUrl: String

    var body: some View {
        AsyncImage(url: URL(string: imageUrl)) { image in
            image
                .resizable()
                .scaledToFill()
        } placeholder: {
            ProgressView()
        }
        .frame(height: 160)
        .clipped()
        .cornerRadius(15)
    }
}
