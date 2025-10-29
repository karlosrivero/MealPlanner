import SwiftUI

struct PlanView: View {
    @EnvironmentObject var app: AppState
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text(headerTitle)) {
                    ForEach(app.currentPlan.recipes) { recipe in
                        RecipeCard(recipe: recipe,
                                   onFavorite: { app.toggleFavorite(recipe) },
                                   onDone: { app.toggleDone(recipe) })
                    }
                }
            }
            .navigationTitle("Plan \(app.prefs.period.rawValue.capitalized)")
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    ShareLink(item: app.shareText) { Image(systemName: "square.and.arrow.up") }
                    Button { app.regeneratePlan() } label: { Image(systemName: "arrow.clockwise") }
                }
            }
        }
    }
    private var headerTitle: String {
        "Recetas (\(app.currentPlan.recipes.count)) • máx \(app.prefs.maxMinutes)′ • \(app.prefs.region.rawValue.capitalized)"
    }
}

struct RecipeCard: View {
    let recipe: Recipe
    let onFavorite: () -> Void
    let onDone: () -> Void
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(recipe.title).font(.headline)
                Spacer()
                Button(action: onFavorite) {
                    Image(systemName: recipe.isFavorite ? "star.fill" : "star")
                }
            }
            Text("Tiempo: \(recipe.cookTime) min").font(.subheadline)
            Text("Ingredientes: \(recipe.ingredients.joined(separator: ", "))")
                .font(.subheadline).foregroundStyle(.secondary).lineLimit(2)
            if !recipe.steps.isEmpty {
                Text("Pasos: \(recipe.steps.joined(separator: " → "))")
                    .font(.footnote).foregroundStyle(.secondary)
            }
            HStack {
                Button(recipe.isDone ? "Hecha ✓" : "Marcar como hecha", action: onDone)
                Spacer()
                Text("Región: \(recipe.regionTag.rawValue.capitalized)")
                    .font(.caption).foregroundStyle(.secondary)
            }.padding(.top, 4)
        }.padding(.vertical, 6)
    }
}
