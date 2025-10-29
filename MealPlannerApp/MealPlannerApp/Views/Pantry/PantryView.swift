import SwiftUI

struct PantryView: View {
    @EnvironmentObject var app: AppState
    var body: some View {
        NavigationStack {
            List {
                ForEach(IngredientCategory.allCases) { cat in
                    Section(cat.rawValue.capitalized) {
                        ForEach(indices(for: cat), id: \.self) { idx in
                            Toggle(app.pantry.items[idx].name.capitalized,
                                   isOn: Binding(
                                        get: { app.pantry.items[idx].isSelected },
                                        set: { app.pantry.items[idx].isSelected = $0 }
                                   ))
                        }
                    }
                }
                Section("Agregar ingrediente") {
                    AddIngredientRow { name, cat in
                        app.pantry.items.append(Ingredient(name: name, category: cat))
                    }
                }
            }
            .navigationTitle("Despensa")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Sugerir plan") { app.regeneratePlan() }
                }
            }
        }
    }
    private func indices(for cat: IngredientCategory) -> [Int] {
        app.pantry.items.indices.filter { app.pantry.items[$0].category == cat }
    }
}

struct AddIngredientRow: View {
    @State private var name = ""
    @State private var category: IngredientCategory = .otros
    var onAdd: (String, IngredientCategory) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            TextField("Nombre (ej. brócoli, quinoa)", text: $name)
            Picker("Categoría", selection: $category) {
                ForEach(IngredientCategory.allCases) { c in
                    Text(c.rawValue.capitalized).tag(c)
                }
            }
            Button("Agregar") {
                guard !name.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                onAdd(name.lowercased(), category)
                name = ""
            }
        }
    }
}
