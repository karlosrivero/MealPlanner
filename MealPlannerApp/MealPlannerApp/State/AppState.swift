import Foundation
import Combine
import SwiftUI

final class AppState: ObservableObject {
    @Published var pantry: Pantry = .default
    @Published var prefs: UserPreferences = .default
    @Published var currentPlan: MealPlan = MealPlan.empty(period: .weekly)

    var shareText: String { currentPlan.exportText(prefs: prefs) }

    func regeneratePlan() {
        let engine = RecipeEngine()
        currentPlan = engine.buildPlan(pantry: pantry, prefs: prefs)
    }

    func toggleFavorite(_ recipe: Recipe) {
        if let i = currentPlan.recipes.firstIndex(where: { $0.id == recipe.id }) {
            currentPlan.recipes[i].isFavorite.toggle()
            objectWillChange.send()
        }
    }

    func toggleDone(_ recipe: Recipe) {
        if let i = currentPlan.recipes.firstIndex(where: { $0.id == recipe.id }) {
            currentPlan.recipes[i].isDone.toggle()
            objectWillChange.send()
        }
    }
}
