import SwiftUI

struct ContentView: View {
    @StateObject private var appStore = AppStore()
    @StateObject private var focusStore = FocusStore()
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            TasksTab()
                .tabItem {
                    Label("Tasks", systemImage: "checklist")
                }
                .tag(0)
            
            FocusView(focusStore: focusStore)
                .tabItem {
                    Label("Focus", systemImage: "target")
                }
                .tag(1)
            
            ProgressPlaceholderView()
                .tabItem {
                    Label("Progress", systemImage: "chart.line.uptrend.xyaxis")
                }
                .tag(2)
        }
        .environmentObject(appStore)
    }
}

#Preview {
    ContentView()
}
