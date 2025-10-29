import SwiftUI

struct ContentView: View {
    @EnvironmentObject var app: AppState
    var body: some View {
        TabView {
            PantryView()
                .tabItem { Label("Despensa", systemImage: "basket") }
            PlanView()
                .tabItem { Label("Plan", systemImage: "list.bullet.rectangle") }
            PreferencesView()
                .tabItem { Label("Preferencias", systemImage: "slider.horizontal.3") }
        }
        .onAppear { if app.currentPlan.recipes.isEmpty { app.regeneratePlan() } }
    }
}
