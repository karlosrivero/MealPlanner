import Foundation

enum IngredientCategory: String, CaseIterable, Codable, Identifiable {
    case frutas, vegetales, harinas, carnes, pescados, legumbres, lacteos, huevos, frutosSecos, condimentos, otros
    var id: String { rawValue }
}

struct Ingredient: Identifiable, Codable, Hashable {
    let id: UUID = UUID()
    var name: String
    var category: IngredientCategory
    var isSelected: Bool = false
}

struct Pantry: Codable {
    var items: [Ingredient]
    static var `default`: Pantry { Pantry(items: DefaultData.defaultPantry) }
    func selectedNames() -> Set<String> { Set(items.filter{$0.isSelected}.map{$0.name.lowercased()}) }
}

enum PlanPeriod: String, CaseIterable, Identifiable, Codable {
    case daily, weekly, monthly
    var id: String { rawValue }
}

// NUEVO: Estilos de cocina internacional
enum CuisineStyle: String, CaseIterable, Codable, Identifiable {
    case latinoamericana = "Latinoamericana"
    case italiana = "Italiana"
    case coreana = "Coreana"
    case japonesa = "Japonesa"
    case tailandesa = "Tailandesa"
    case china = "China"
    case mediterranea = "Mediterránea"
    case arabe = "Árabe"
    case india = "India"
    case fusion = "Fusión"
    
    var id: String { rawValue }
    var description: String { rawValue }
    var emoji: String {
        switch self {
        case .latinoamericana: return "🌮"
        case .italiana: return "🍝"
        case .coreana: return "🍜"
        case .japonesa: return "🍱"
        case .tailandesa: return "🍛"
        case .china: return "🥢"
        case .mediterranea: return "🫒"
        case .arabe: return "🧆"
        case .india: return "🍛"
        case .fusion: return "🌍"
        }
    }
}

// NUEVO: Estructura para ingredientes faltantes
struct MissingIngredient: Identifiable, Codable {
    let id: UUID = UUID()
    var name: String
    var category: IngredientCategory
    var neededFor: [String] // Nombres de recetas que lo necesitan
    var quantity: String? // Cantidad sugerida (opcional)
}

// NUEVO: Lista de compras
struct ShoppingList: Codable {
    var items: [MissingIngredient]
    var generatedDate: Date
    var cuisineStyle: CuisineStyle
    
    static var empty: ShoppingList {
        ShoppingList(items: [], generatedDate: Date(), cuisineStyle: .latinoamericana)
    }
    
    func exportText() -> String {
        var out: [String] = []
        out.append("📝 Lista de Compras - \(cuisineStyle.description)")
        out.append("Generada: \(generatedDate.formatted(date: .abbreviated, time: .omitted))")
        out.append("")
        
        let grouped = Dictionary(grouping: items, by: { $0.category })
        
        for category in IngredientCategory.allCases {
            if let items = grouped[category], !items.isEmpty {
                out.append("[\(category.rawValue.uppercased())]")
                for item in items {
                    let qty = item.quantity ?? ""
                    let recipes = item.neededFor.joined(separator: ", ")
                    out.append("  ☐ \(item.name) \(qty)")
                    out.append("     Para: \(recipes)")
                }
                out.append("")
            }
        }
        
        return out.joined(separator: "\n")
    }
}

struct MealPlan: Codable {
    var period: PlanPeriod
    var recipes: [Recipe]
    var cuisineStyle: CuisineStyle
    var shoppingList: ShoppingList
    
    static func empty(period: PlanPeriod, style: CuisineStyle = .latinoamericana) -> MealPlan {
        MealPlan(period: period, recipes: [], cuisineStyle: style, shoppingList: .empty)
    }

    func exportText(prefs: UserPreferences) -> String {
        var out: [String] = []
        out.append("# Plan \(period.rawValue.capitalized) - \(cuisineStyle.emoji) \(cuisineStyle.description)")
        out.append("Región: \(prefs.region.rawValue)  |  Tiempo máx: \(prefs.maxMinutes) min")
        out.append("Restricciones: \(prefs.restrictions.description)")
        out.append("Repeticiones: \(prefs.repeatPolicy.description)")
        out.append("")
        
        for (i,r) in recipes.enumerated() {
            out.append("\(i+1). \(r.title) \(r.isFavorite ? "★" : "")")
            out.append("   • Tiempo: \(r.cookTime) min")
            out.append("   • Ingredientes: \(r.ingredients.joined(separator: ", "))")
            if !r.missingIngredients.isEmpty {
                out.append("   ⚠️ Faltan: \(r.missingIngredients.joined(separator: ", "))")
            }
            out.append("   • Pasos: \(r.steps.joined(separator: " → "))")
            out.append("")
        }
        
        if !shoppingList.items.isEmpty {
            out.append("---")
            out.append(shoppingList.exportText())
        }
        
        return out.joined(separator: "\n")
    }
}

struct Recipe: Identifiable, Codable, Hashable {
    let id: UUID = UUID()
    var title: String
    var ingredients: [String]
    var steps: [String]
    var cookTime: Int
    var regionTag: Region
    var cuisineStyle: CuisineStyle
    var missingIngredients: [String] = [] // Ingredientes que el usuario no tiene
    var isFavorite: Bool = false
    var isDone: Bool = false
    var difficulty: Difficulty = .easy
    
    enum Difficulty: String, Codable {
        case easy = "Fácil"
        case medium = "Media"
        case hard = "Difícil"
    }
}

enum Region: String, CaseIterable, Codable, Identifiable {
    case argentina, colombia, venezuela, mexico, chile, peru, uruguay, otro
    var id: String { rawValue }
}

struct Restrictions: OptionSet, Codable {
    let rawValue: Int
    static let celiaco     = Restrictions(rawValue: 1<<0)
    static let sinHarinas  = Restrictions(rawValue: 1<<1)
    static let sinFrituras = Restrictions(rawValue: 1<<2)
    static let sinAzucar   = Restrictions(rawValue: 1<<3)
    static let vegetariano = Restrictions(rawValue: 1<<4)
    static let vegano      = Restrictions(rawValue: 1<<5)
    static let sinLactosa  = Restrictions(rawValue: 1<<6)
    static let alergiasNueces = Restrictions(rawValue: 1<<7)
    static let none: Restrictions = []
}

extension Restrictions {
    var description: String {
        var parts: [String] = []
        if contains(.celiaco) { parts.append("celíaco") }
        if contains(.sinHarinas) { parts.append("0 harinas") }
        if contains(.sinFrituras) { parts.append("0 frituras") }
        if contains(.sinAzucar) { parts.append("0 azúcar") }
        if contains(.vegetariano) { parts.append("vegetariano") }
        if contains(.vegano) { parts.append("vegano") }
        if contains(.sinLactosa) { parts.append("sin lactosa") }
        if contains(.alergiasNueces) { parts.append("alergias a nueces") }
        return parts.isEmpty ? "ninguna" : parts.joined(separator: ", ")
    }
}

enum RepeatPolicy: String, CaseIterable, Codable, Identifiable {
    case noRepeat, weeklyFavorites, monthlyFavorites
    var id: String { rawValue }
    var description: String {
        switch self {
        case .noRepeat: return "no repetir"
        case .weeklyFavorites: return "repetir favoritos en la semana"
        case .monthlyFavorites: return "repetir favoritos en el mes"
        }
    }
}

struct UserPreferences: Codable {
    var region: Region
    var maxMinutes: Int
    var period: PlanPeriod
    var recipesCount: Int
    var restrictions: Restrictions
    var repeatPolicy: RepeatPolicy
    var cuisineStyle: CuisineStyle // NUEVO: Estilo de cocina preferido

    static var `default`: UserPreferences {
        UserPreferences(
            region: .argentina,
            maxMinutes: 40,
            period: .weekly,
            recipesCount: 12,
            restrictions: .none,
            repeatPolicy: .noRepeat,
            cuisineStyle: .latinoamericana
        )
    }
}
