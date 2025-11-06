import Foundation

struct RecipeEngine {
    
    func buildPlan(pantry: Pantry, prefs: UserPreferences) -> MealPlan {
        let selected = pantry.selectedNames()
        var pool: [Recipe] = []
        
        // Obtener recetas según el estilo de cocina elegido
        if prefs.cuisineStyle == .latinoamericana {
            // Usar el sistema original para cocina latinoamericana
            pool = baseCandidatesLatino(from: selected, region: prefs.region)
        } else {
            // Usar las nuevas recetas internacionales
            pool = buildInternationalRecipes(from: selected, style: prefs.cuisineStyle, region: prefs.region)
        }
        
        // Aplicar filtros
        pool = pool.filter { passesRestrictions(recipe: $0, restrictions: prefs.restrictions) }
        pool = pool.filter { $0.cookTime <= prefs.maxMinutes }
        
        // Ordenar por cantidad de ingredientes que tiene el usuario
        pool.sort { recipe1, recipe2 in
            recipe1.missingIngredients.count < recipe2.missingIngredients.count
        }
        
        let count = max(1, prefs.recipesCount)
        let selectedRecipes = Array(pool.prefix(count))
        
        // Generar lista de compras
        let shopping = generateShoppingList(from: selectedRecipes, style: prefs.cuisineStyle)
        
        return MealPlan(
            period: prefs.period,
            recipes: selectedRecipes,
            cuisineStyle: prefs.cuisineStyle,
            shoppingList: shopping
        )
    }
    
    // MARK: - Generación de Recetas Internacionales
    
    private func buildInternationalRecipes(from selected: Set<String>, style: CuisineStyle, region: Region) -> [Recipe] {
        let templates = CuisineRecipes.recipes(for: style)
        var recipes: [Recipe] = []
        
        for template in templates {
            let allIngredients = template.baseIngredients + template.optionalIngredients
            
            // Calcular qué ingredientes faltan
            let missing = allIngredients.filter { ingredient in
                !selected.contains(ingredient.lowercased())
            }
            
            // Crear la receta con información de ingredientes faltantes
            let recipe = Recipe(
                title: template.title,
                ingredients: allIngredients,
                steps: template.steps,
                cookTime: template.cookTime,
                regionTag: region,
                cuisineStyle: style,
                missingIngredients: missing,
                isFavorite: false,
                isDone: false,
                difficulty: template.difficulty
            )
            
            recipes.append(recipe)
        }
        
        return recipes
    }
    
    // MARK: - Generación de Lista de Compras
    
    private func generateShoppingList(from recipes: [Recipe], style: CuisineStyle) -> ShoppingList {
        var missingByIngredient: [String: MissingIngredient] = [:]
        
        for recipe in recipes {
            for ingredient in recipe.missingIngredients {
                let key = ingredient.lowercased()
                
                if var existing = missingByIngredient[key] {
                    existing.neededFor.append(recipe.title)
                    missingByIngredient[key] = existing
                } else {
                    let category = categorizeIngredient(ingredient)
                    let missingItem = MissingIngredient(
                        name: ingredient,
                        category: category,
                        neededFor: [recipe.title],
                        quantity: suggestQuantity(for: ingredient, recipes: recipes.count)
                    )
                    missingByIngredient[key] = missingItem
                }
            }
        }
        
        let items = Array(missingByIngredient.values).sorted { $0.category.rawValue < $1.category.rawValue }
        
        return ShoppingList(
            items: items,
            generatedDate: Date(),
            cuisineStyle: style
        )
    }
    
    // Categorizar ingrediente automáticamente
    private func categorizeIngredient(_ name: String) -> IngredientCategory {
        let lower = name.lowercased()
        
        if lower.contains("pollo") || lower.contains("carne") || lower.contains("res") || lower.contains("cerdo") {
            return .carnes
        } else if lower.contains("pescado") || lower.contains("camarón") || lower.contains("salmón") {
            return .pescados
        } else if lower.contains("tomate") || lower.contains("cebolla") || lower.contains("ajo") || lower.contains("pimiento") {
            return .vegetales
        } else if lower.contains("pasta") || lower.contains("harina") || lower.contains("arroz") || lower.contains("pan") {
            return .harinas
        } else if lower.contains("leche") || lower.contains("queso") || lower.contains("yogur") || lower.contains("crema") {
            return .lacteos
        } else if lower.contains("huevo") {
            return .huevos
        } else if lower.contains("manzana") || lower.contains("plátano") || lower.contains("limón") {
            return .frutas
        } else if lower.contains("lentejas") || lower.contains("garbanzos") || lower.contains("frijoles") {
            return .legumbres
        } else if lower.contains("nuez") || lower.contains("maní") || lower.contains("almendra") {
            return .frutosSecos
        } else if lower.contains("sal") || lower.contains("pimienta") || lower.contains("comino") || lower.contains("curry") {
            return .condimentos
        } else {
            return .otros
        }
    }
    
    // Sugerir cantidad para comprar
    private func suggestQuantity(for ingredient: String, recipes: Int) -> String? {
        let lower = ingredient.lowercased()
        
        if lower.contains("pollo") || lower.contains("carne") {
            return "\(recipes * 200)g"
        } else if lower.contains("pasta") || lower.contains("arroz") || lower.contains("fideos") {
            return "\(recipes * 100)g"
        } else if lower.contains("tomate") || lower.contains("cebolla") {
            return "\(recipes) und"
        } else if lower.contains("leche") || lower.contains("crema") {
            return "500ml"
        } else if lower.contains("aceite") || lower.contains("salsa") {
            return "1 botella"
        } else if lower.contains("queso") {
            return "200g"
        } else {
            return nil
        }
    }
    
    // MARK: - Recetas Latinoamericanas (Original)
    
    private func baseCandidatesLatino(from selected: Set<String>, region: Region) -> [Recipe] {
        var out: [Recipe] = []
        let starches = RegionHeuristics.typicalStarches(for: region)
        let proteins = RegionHeuristics.proteinBias(for: region)
        func have(_ name: String) -> Bool { selected.contains(name.lowercased()) }

        if have("pechuga de pollo") && (have("pimiento") || have("tomate")) && (have("arroz") || have("pasta seca")) {
            let ingredients = ["pechuga de pollo", "pimiento", "tomate", have("arroz") ? "arroz" : "pasta seca", "aceite de oliva", "sal", "pimienta"]
            let missing = ingredients.filter { !have($0) }
            
            out.append(Recipe(
                title: "Salteado de pollo con vegetales y \(have("arroz") ? "arroz" : "pasta")",
                ingredients: ingredients,
                steps: ["cortar", "saltear pollo", "agregar vegetales", "hervir \(have("arroz") ? "arroz" : "pasta")", "servir"],
                cookTime: 30,
                regionTag: region,
                cuisineStyle: .latinoamericana,
                missingIngredients: missing
            ))
        }

        if have("huevos") && have("acelga") && have("queso") {
            let ingredients = ["huevos", "acelga", "queso", "sal", "pimienta", "aceite de oliva"]
            let missing = ingredients.filter { !have($0) }
            
            out.append(Recipe(
                title: "Tortilla verde de acelga y queso",
                ingredients: ingredients,
                steps: ["batir huevos", "saltear acelga", "mezclar con queso", "cuajar en sartén"],
                cookTime: 20,
                regionTag: region,
                cuisineStyle: .latinoamericana,
                missingIngredients: missing
            ))
        }

        if region == .venezuela || region == .colombia {
            if have("harina de maíz") && have("queso") {
                let ingredients = ["harina de maíz", "agua", "sal", "queso", have("palta") ? "palta" : "tomate"]
                let missing = ingredients.filter { !have($0) }
                
                out.append(Recipe(
                    title: "Arepas con queso y palta",
                    ingredients: ingredients,
                    steps: ["amasar arepas", "cocinar a la plancha", "rellenar"],
                    cookTime: 25,
                    regionTag: region,
                    cuisineStyle: .latinoamericana,
                    missingIngredients: missing
                ))
            }
            if have("plátano") && have("queso") {
                let ingredients = ["plátano", "queso"]
                let missing = ingredients.filter { !have($0) }
                
                out.append(Recipe(
                    title: "Plátano asado con queso",
                    ingredients: ingredients,
                    steps: ["hornear/plancha plátano", "agregar queso", "servir"],
                    cookTime: 20,
                    regionTag: region,
                    cuisineStyle: .latinoamericana,
                    missingIngredients: missing
                ))
            }
        }

        if region == .argentina, have("carne molida") && have("papa") == false {
            let ingredients = ["carne molida", "pasta seca", "tomate", "cebolla", "sal", "pimienta"]
            let missing = ingredients.filter { !have($0) }
            
            out.append(Recipe(
                title: "Salsa bolognesa rápida con pasta",
                ingredients: ingredients,
                steps: ["reahogar", "agregar tomate", "hervir pasta", "mezclar"],
                cookTime: 35,
                regionTag: region,
                cuisineStyle: .latinoamericana,
                missingIngredients: missing
            ))
        }

        if have("arroz") && have("huevos") && have("zanahoria") {
            let ingredients = ["arroz", "huevos", "zanahoria", "cebolla", "aceite de oliva", "sal"]
            let missing = ingredients.filter { !have($0) }
            
            out.append(Recipe(
                title: "Arroz frito casero exprés",
                ingredients: ingredients,
                steps: ["saltear vegetales", "agregar arroz cocido", "huevo revuelto", "terminar"],
                cookTime: 20,
                regionTag: region,
                cuisineStyle: .latinoamericana,
                missingIngredients: missing
            ))
        }

        if out.isEmpty {
            let prot = (proteins.first { have($0) }) ?? "huevos"
            let carb = (starches.first { have($0) }) ?? "arroz"
            let veg  = ["tomate","cebolla","pimiento","acelga","zanahoria"].first { have($0) } ?? "zanahoria"
            
            let ingredients = [prot, veg, carb, "sal", "pimienta", "aceite de oliva"]
            let missing = ingredients.filter { !have($0) }

            out.append(Recipe(
                title: "\(prot.capitalized) con \(veg) y \(carb)",
                ingredients: ingredients,
                steps: ["cortar", "saltear proteína", "agregar \(veg)", "cocinar \(carb)", "servir"],
                cookTime: 30,
                regionTag: region,
                cuisineStyle: .latinoamericana,
                missingIngredients: missing
            ))
        }
        return deduplicate(out)
    }

    // MARK: - Restricciones Dietéticas
    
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
