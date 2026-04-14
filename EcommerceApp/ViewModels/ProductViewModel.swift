import SwiftUI
import Combine

class ProductViewModel: ObservableObject {
    @Published var products = MockData.products
}
