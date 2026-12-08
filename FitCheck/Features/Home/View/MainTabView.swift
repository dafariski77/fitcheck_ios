import SwiftUI

enum AppTab: String, CaseIterable {
    case today = "Today"
    case studio = "Studio"
    case closet = "Closet"
    case chart = "Chart"
    
    var icon: String {
        switch self {
        case .today: "flame"
        case .studio: "paintbrush"
        case .closet: "hanger"
        case .chart: "chart.bar"
        }
    }
}

struct MainTabView: View {
    @State private var selectedTab: AppTab = .today
    @Namespace private var tabNamespace
    
    var body: some View {
        TabView(selection: $selectedTab) {
            Tab(AppTab.today.rawValue, systemImage: AppTab.today.icon, value: AppTab.today) {
                HomeView() // Replace with ReceivedView()
                    .toolbar(.hidden, for: .tabBar)
            }
            
            Tab(AppTab.studio.rawValue, systemImage: AppTab.studio.icon, value: AppTab.studio) {
                Color.clear // Replace with SentView()
                    .toolbar(.hidden, for: .tabBar)
            }
            
            Tab(AppTab.closet.rawValue, systemImage: AppTab.closet.icon, value: AppTab.closet) {
                Color.clear // Replace with AccountView()
                    .toolbar(.hidden, for: .tabBar)
            }
            
            Tab(AppTab.chart.rawValue, systemImage: AppTab.chart.icon, value: AppTab.chart) {
                Color.clear // Replace with AccountView()
                    .toolbar(.hidden, for: .tabBar)
            }
        }
        .safeAreaInset(edge: .bottom) {
            customTabBar
        }
    }
    
    private var customTabBar: some View {
        HStack(spacing: 6) {
            ForEach(AppTab.allCases, id: \.self) { tab in
                let isSelected = selectedTab == tab
                
                Button {
                    withAnimation(.spring(response: 0.32, dampingFraction: 0.78)) {
                        selectedTab = tab
                    }
                } label: {
                    VStack(spacing: 3) {
                        Image(systemName: tab.icon)
                            .font(.system(size: 18, weight: .semibold))
                        Text(tab.rawValue)
                            .font(.caption2.weight(.semibold))
                    }
                    .foregroundStyle(isSelected ? .white : .secondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 7)
                    .background {
                        if isSelected {
                            // Active tab background color
                            Capsule()
                                .fill(Color.appAccentPrimary)
                                .matchedGeometryEffect(id: "ACTIVE_TAB", in: tabNamespace)
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(7)
        // Custom background for all tabs (container)
        .background(Color.white, in: Capsule())
        // Border on tab container
        .overlay(
            Capsule()
                .stroke(.appBorderHairline, lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
        .padding(.horizontal)
        .padding(.bottom, 4)
    }
}

#Preview {
    MainTabView()
}
