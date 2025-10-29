import Foundation

struct RecipeEngine {
    func buildPlan(pantry: Pantry, prefs: UserPreferences) -> MealPlan {
        let selected = pantry.selectedNames()
        var pool = baseCandidates(from: selected, region: prefs.region)
        pool = pool.filter { passesRestrictions(recipe: $0, restrictions: prefs.restrictions) }
        pool = pool.filter { $0.cookTime <= prefs.maxMinutes }
        let count = max(1, prefs.recipesCount)
        return MealPlan(period: prefs.period, recipes: Array(pool.prefix(count)))
    }

    private func baseCandidates(from selected: Set<String>, region: Region) -> [Recipe] {
        var out: [Recipe] = []
        let starches = RegionHeuristics.typicalStarches(for: region)
        let proteins = RegionHeuristics.proteinBias(for: region)
        func have(_ name: String) -> Bool { selected.contains(name.lowercased()) }

        if have("pechuga de pollo") && (have("pimiento") || have("tomate")) && (have("arroz") || have("pasta seca")) {
            out.append(Recipe(
                title: "Salteado de pollo con vegetales y \(have("arroz") ? "arroz" : "pasta")",
                ingredients: ["pechuga de pollo", "pimiento", "tomate", have("arroz") ? "arroz" : "pasta seca", "aceite de oliva", "sal", "pimienta"],
                steps: ["cortar", "saltear pollo", "agregar vegetales", "hervir \(have("arroz") ? "arroz" : "pasta")", "servir"],
                cookTime: 30,
                regionTag: region
            ))
        }

        if have("huevos") && have("acelga") && have("queso") {
            out.append(Recipe(
                title: "Tortilla verde de acelga y queso",
                ingredients: ["huevos", "acelga", "queso", "sal", "pimienta", "aceite de oliva"],
                steps: ["batir huevos", "saltear acelga", "mezclar con queso", "cuajar en sartén"],
                cookTime: 20,
                regionTag: region
            ))
        }

        if region == .venezuela || region == .colombia {
            if have("harina de maíz") && have("queso") {
                out.append(Recipe(
                    title: "Arepas con queso y palta",
                    ingredients: ["harina de maíz", "agua", "sal", "queso", have("palta") ? "palta" : "tomate"],
                    steps: ["amasar arepas", "cocinar a la plancha", "rellenar"],
                    cookTime: 25,
                    regionTag: region
                ))
            }
            if have("plátano") && have("queso") {
                out.append(Recipe(
                    title: "Plátano asado con queso",
                    ingredients: ["plátano", "queso"],
                    steps: ["hornear/plancha plátano", "agregar queso", "servir"],
                    cookTime: 20,
                    regionTag: region
                ))
            }
        }

        if region == .argentina, have("carne molida") && have("papa") == false {
            out.append(Recipe(
                title: "Salsa bolognesa rápida con pasta",
                ingredients: ["carne molida", "pasta seca", "tomate", "cebolla", "sal", "pimienta"],
                steps: ["reahogar", "agregar tomate", "hervir pasta", "mezclar"],
                cookTime: 35,
                regionTag: region
            ))
        }

        if have("arroz") && have("huevos") && have("zanahoria") {
            out.append(Recipe(
                title: "Arroz frito casero exprés",
                ingredients: ["arroz", "huevos", "zanahoria", "cebolla", "aceite de oliva", "sal"],
                steps: ["saltear vegetales", "agregar arroz cocido", "huevo revuelto", "terminar"],
                cookTime: 20,
                regionTag: region
            ))
        }

        if out.isEmpty {
            let prot = (proteins.first { have($0) }) ?? "huevos"
            let carb = (starches.first { have($0) }) ?? "arroz"
            let veg  = ["tomate","cebolla","pimiento","acelga","zanahoria"].first { have($0) } ?? "zanahoria"

            out.append(Recipe(
                title: "\(prot.capitalized) con \(veg) y \(carb)",
                ingredients: [prot, veg, carb, "sal", "pimienta", "aceite de oliva"],
                steps: ["cortar", "saltear proteína", "agregar \(veg)", "cocinar \(carb)", "servir"],
                cookTime: 30,
                regionTag: region
            ))
        }
        return deduplicate(out)
    }

    private func passesRestrictions(recipe: Recipe, restrictions: Restrictions) -> Bool {
        let lower = Set(recipe.ingredients.map { $0.lowercased() })
        if restrictions.contains(.celiaco) || restrictions.contains(.sinHarinas) {
            if lower.contains(where: { ["pasta","harina","tortilla","pan"].contains(where: $0.contains) }) { return false }
            if lower.contains("harina de maíz") == true && restrictions.contains(.celiaco) { return false }
        }
        if restrictions.contains(.sinFrituras) && recipe.steps.contains(where: {$0.contains("freír")}) { return false }
        if restrictions.contains(.sinAzucar) && lower.contains("azúcar") { return false }
        if restrictions.contains(.sinLactosa) && lower.contains(where: { ["leche","queso","yogur"].contains($0) }) { return false }
        if restrictions.contains(.vegetariano) && lower.contains(where: { ["pollo","carne","molida","pescado","lomo"].contains(where: $0.contains) }) { return false }
        if restrictions.contains(.vegano) {
            if lower.contains(where: { ["pollo","carne","pescado","huevos","queso","leche","yogur"].contains($0) }) { return false }
        }
        if restrictions.contains(.alergiasNueces) && lower.contains(where: { ["nuez","nueces","almendra","maní"].contains($0) }) { return false }
        return true
    }

    private func deduplicate(_ arr: [Recipe]) -> [Recipe] {
        var seen = Set<String>()
        var out: [Recipe] = []
        for r in arr {
            if !seen.contains(r.title.lowercased()) {
                seen.insert(r.title.lowercased())
                out.append(r)
            }
        }
        return out
    }
}
