import SwiftUI

struct HomeView: View {
    @StateObject var vm = ProductViewModel()
    @State private var searchText = ""

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var filteredProducts: [Product] {
        if searchText.isEmpty {
            return vm.products
        } else {
            return vm.products.filter {
                $0.name.lowercased().contains(searchText.lowercased())
            }
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {

                    // 🔝 Top Bar
                    HStack {
                        Text("Shop")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(AppColors.textPrimary)

                        Spacer()

                        Button {
                            print("Notification Click")
                        } label: {
                            Image(systemName: "bell.fill")
                                .foregroundColor(AppColors.textPrimary)
                                .padding(10)
                                .background(AppColors.cardBackground)
                                .cornerRadius(10)
                        }
                    }
                    .padding(.horizontal)

                    // 🔍 Search Bar
                    SearchBarView(text: $searchText)
                        .padding(.horizontal)

                    // 🎯 Banner Slider
                    TabView {
                        BannerView(imageUrl: "https://img.freepik.com/free-psd/black-friday-super-sale-facebook-cover-banner-template_120329-5177.jpg?semt=ais_hybrid&w=740&q=80")
                        BannerView(imageUrl: "https://t4.ftcdn.net/jpg/04/86/72/71/240_F_486727138_LIbtjQYhz2nwYFoziXPeUIFSpdz5tiHZ.jpg")
                        BannerView(imageUrl: "https://as1.ftcdn.net/v2/jpg/05/07/79/68/1000_F_507796863_XOctjfN6VIiHa79bFj7GCg92P9TpELIe.jpg")
                     
                    }
                    .frame(height: 160)
                    .tabViewStyle(PageTabViewStyle())
                    .padding(.horizontal)

                    // 🧩 Categories
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 15) {
                            CategoryItem(name: "Electronics", icon: "tv")
                            CategoryItem(name: "Fashion", icon: "tshirt")
                            CategoryItem(name: "Shoes", icon: "shoe")
                            CategoryItem(name: "Mobiles", icon: "iphone")
                        }
                        .padding(.horizontal)
                    }

                    // 🛍 Product Grid
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(filteredProducts) { product in
                            NavigationLink(
                                destination: ProductDetailView(product: product)
                            ) {
                                ProductGridCard(product: product)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.top, 10)
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    HomeView()
}
