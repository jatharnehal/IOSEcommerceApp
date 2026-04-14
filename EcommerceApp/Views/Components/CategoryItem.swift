import SwiftUI
struct CategoryItem: View {
    var name: String
    var icon: String

    var body: some View {
        VStack {
            Image(systemName: icon)
                .font(.title2)
                .padding()
                .background(Color(.systemGray6))
                .clipShape(Circle())

            Text(name)
                .font(.caption)
        }
    }
}
