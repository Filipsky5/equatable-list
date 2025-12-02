import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            EquatableListView()
                .tabItem {
                    Label("Equatable", systemImage: "checkmark.circle.fill")
                }
            
            IdentifiableListView()
                .tabItem {
                    Label("Identifiable", systemImage: "circle")
                }
        }
    }
}

#Preview {
    ContentView()
}
