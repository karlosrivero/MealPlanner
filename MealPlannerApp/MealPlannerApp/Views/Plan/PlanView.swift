import SwiftUI

struct PlanView: View {
    @EnvironmentObject var app: AppState
    @State private var showShoppingList = false
    
    var body: some View {
        NavigationStack {
            List {
                // NUEVO: Banner de Lista de Compras
                if !app.currentPlan.shoppingList.items.isEmpty {
                    Section {
                        Button {
                            showShoppingList = true
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("📝 Lista de Compras")
                                        .font(.headline)
                                    Text("\(app.currentPlan.shoppingList.items.count) ingredientes por comprar")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
                
                Section(header: Text(headerTitle)) {
                    ForEach(app.currentPlan.recipes) { recipe in
                        RecipeCard(
                            recipe: recipe,
                            onFavorite: { app.toggleFavorite(recipe) },
                            onDone: { app.toggleDone(recipe) }
                        )
                    }
                }
            }
            .navigationTitle("\(app.currentPlan.cuisineStyle.emoji) Plan \(app.prefs.period.rawValue.capitalized)")
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    if !app.currentPlan.shoppingList.items.isEmpty {
                        Button {
                            showShoppingList = true
                        } label: {
                            Image(systemName: "cart")
                                .overlay(alignment: .topTrailing) {
                                    if app.currentPlan.shoppingList.items.count > 0 {
                                        Circle()
                                            .fill(.red)
                                            .frame(width: 8, height: 8)
                                            .offset(x: 4, y: -4)
                                    }
                                }
                        }
                    }
                    ShareLink(item: app.shareText) {
                        Image(systemName: "square.and.arrow.up")
                    }
                    Button {
                        app.regeneratePlan()
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
            .sheet(isPresented: $showShoppingList) {
                ShoppingListView()
            }
        }
    }
    
    private var headerTitle: String {
        "Recetas (\(app.currentPlan.recipes.count)) • máx \(app.prefs.maxMinutes)′ • \(app.prefs.cuisineStyle.description)"
    }
}

struct RecipeCard: View {
    let recipe: Recipe
    let onFavorite: () -> Void
    let onDone: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(recipe.title)
                    .font(.headline)
                Spacer()
                Button(action: onFavorite) {
                    Image(systemName: recipe.isFavorite ? "star.fill" : "star")
                        .foregroundStyle(recipe.isFavorite ? .yellow : .gray)
                }
            }
            
            HStack {
                Label("\(recipe.cookTime) min", systemImage: "clock")
                Spacer()
                Text(recipe.difficulty.rawValue)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(difficultyColor.opacity(0.2))
                    .foregroundStyle(difficultyColor)
                    .clipShape(Capsule())
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)
            
            // NUEVO: Mostrar ingredientes faltantes
            if !recipe.missingIngredients.isEmpty {
                HStack(spacing: 4) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundStyle(.orange)
                        .font(.caption)
                    Text("Faltan: \(recipe.missingIngredients.joined(separator: ", "))")
                        .font(.caption)
                        .foregroundStyle(.orange)
                }
                .padding(.vertical, 4)
            }
            
            Text("Ingredientes: \(recipe.ingredients.joined(separator: ", "))")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)
            
            if !recipe.steps.isEmpty {
                Text("Pasos: \(recipe.steps.joined(separator: " → "))")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .lineLimit(3)
            }
            
            HStack {
                Button(recipe.isDone ? "Hecha ✓" : "Marcar como hecha", action: onDone)
                    .font(.caption)
                    .foregroundStyle(recipe.isDone ? .green : .blue)
                Spacer()
                Text("\(recipe.cuisineStyle.emoji) \(recipe.cuisineStyle.description)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.top, 4)
        }
        .padding(.vertical, 6)
    }
    
    private var difficultyColor: Color {
        switch recipe.difficulty {
        case .easy: return .green
        case .medium: return .orange
        case .hard: return .red
        }
    }
}

// NUEVA VISTA: Lista de Compras
struct ShoppingListView: View {
    @EnvironmentObject var app: AppState
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            List {
                if app.currentPlan.shoppingList.items.isEmpty {
                    ContentUnavailableView(
                        "No hay nada que comprar",
                        systemImage: "checkmark.circle",
                        description: Text("¡Tienes todos los ingredientes necesarios!")
                    )
                } else {
                    Section {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Para cocinar \(app.currentPlan.cuisineStyle.description)")
                                .font(.headline)
                            Text("\(app.currentPlan.shoppingList.items.count) ingredientes necesarios")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 4)
                    }
                    
                    // Agrupar por categoría
                    ForEach(IngredientCategory.allCases) { category in
                        let items = app.currentPlan.shoppingList.items.filter { $0.category == category }
                        if !items.isEmpty {
                            Section(header: Text(category.rawValue.uppercased())) {
                                ForEach(items) { item in
                                    ShoppingItemRow(item: item) {
                                        app.markAsBought(item)
                                    }
                                }
                            }
                        }
                    }
                    
                    Section {
                        Button {
                            app.addAllToPantry()
                            dismiss()
                        } label: {
                            HStack {
                                Spacer()
                                Text("Marcar todo como comprado")
                                    .fontWeight(.semibold)
                                Spacer()
                            }
                        }
                    }
                }
            }
            .navigationTitle("📝 Lista de Compras")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cerrar") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    ShareLink(item: app.shoppingListText) {
                        Image(systemName: "square.and.arrow.up")
                    }
                }
            }
        }
    }
}

struct ShoppingItemRow: View {
    let item: MissingIngredient
    let onMark: () -> Void
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Button(action: onMark) {
                Image(systemName: "circle")
                    .foregroundStyle(.blue)
            }
            .buttonStyle(.plain)
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(item.name)
                        .font(.body)
                    if let qty = item.quantity {
                        Text(qty)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                
                Text("Para: \(item.neededFor.joined(separator: ", "))")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
        }
        .contentShape(Rectangle())
        .onTapGesture(perform: onMark)
    }
}
