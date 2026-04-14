import SwiftUI

struct MainTabView: View {
    
    init() {
        // Remove shadow / border (flat design)
        UITabBar.appearance().shadowImage = UIImage()
        UITabBar.appearance().backgroundImage = UIImage()
    }
    
    var body: some View {
        TabView {
            
            // 🏠 Home
            HomeView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }

            // 🛒 Cart
            CartView()
                .tabItem {
                    Image(systemName: "cart")
                    Text("Cart")
                }
                .badge(3)

            // 💬 Messages
            MessagesView()
                .tabItem {
                    Image(systemName: "message")
                    Text("Messages")
                }

            // 👤 Account
            AccountView()
                .tabItem {
                    Image(systemName: "person")
                    Text("Account")
                }
        }
        .tint(.blue) // selected tab color
        .toolbarBackground(.visible, for: .tabBar)
        .toolbarBackground(Color.white, for: .tabBar)
    }
}

#Preview {
    MainTabView()
}
