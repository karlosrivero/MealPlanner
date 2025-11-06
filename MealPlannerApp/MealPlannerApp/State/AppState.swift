import Foundation
import Combine
import SwiftUI

final class AppState: ObservableObject {
    @Published var pantry: Pantry = .default
    @Published var prefs: UserPreferences = .default
    @Published var currentPlan: MealPlan = MealPlan.empty(period: .weekly)

    var shareText: String { currentPlan.exportText(prefs: prefs) }
    
    // NUEVO: Texto de lista de compras para compartir
    var shoppingListText: String {
        currentPlan.shoppingList.exportText()
    }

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
    
    // NUEVO: Marcar ingrediente de la lista de compras como comprado
    func markAsBought(_ ingredient: MissingIngredient) {
        if let index = currentPlan.shoppingList.items.firstIndex(where: { $0.id == ingredient.id }) {
            currentPlan.shoppingList.items.remove(at: index)
            
            // Agregar automáticamente a la despensa
            let newItem = Ingredient(
                name: ingredient.name,
                category: ingredient.category,
                isSelected: true
            )
            pantry.items.append(newItem)
            
            objectWillChange.send()
        }
    }
    
    // NUEVO: Agregar todos los ingredientes faltantes a la despensa
    func addAllToPantry() {
        for missing in currentPlan.shoppingList.items {
            let newItem = Ingredient(
                name: missing.name,
                category: missing.category,
                isSelected: true
            )
            // Evitar duplicados
            if !pantry.items.contains(where: { $0.name.lowercased() == missing.name.lowercased() }) {
                pantry.items.append(newItem)
            }
        }
        currentPlan.shoppingList.items.removeAll()
        regeneratePlan()
    }
}
