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

struct MealPlan: Codable {
    var period: PlanPeriod
    var recipes: [Recipe]
    static func empty(period: PlanPeriod) -> MealPlan { MealPlan(period: period, recipes: []) }

    func exportText(prefs: UserPreferences) -> String {
        var out: [String] = []
        out.append("# Plan \(period.rawValue.capitalized)")
        out.append("Región: \(prefs.region.rawValue)  |  Tiempo máx: \(prefs.maxMinutes) min")
        out.append("Restricciones: \(prefs.restrictions.description)")
        out.append("Repeticiones: \(prefs.repeatPolicy.description)")
        out.append("")
        for (i,r) in recipes.enumerated() {
            out.append("\(i+1). \(r.title) \(r.isFavorite ? "★" : "")")
            out.append("   • Tiempo: \(r.cookTime) min")
            out.append("   • Ingredientes: \(r.ingredients.joined(separator: ", "))")
            out.append("   • Pasos: \(r.steps.joined(separator: " → "))")
            out.append("")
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
    var isFavorite: Bool = false
    var isDone: Bool = false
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

    static var `default`: UserPreferences {
        UserPreferences(region: .argentina, maxMinutes: 40, period: .weekly, recipesCount: 12, restrictions: .none, repeatPolicy: .noRepeat)
    }
}
