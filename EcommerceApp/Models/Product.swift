import SwiftUI
import Foundation

struct Product: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
    let image: String
    let description: String
}
