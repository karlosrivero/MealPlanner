import Foundation

// Base de datos de recetas rápidas por estilo de cocina
struct CuisineRecipes {
    
    // MARK: - Recetas Coreanas (15-40 min)
    static let korean: [RecipeTemplate] = [
        RecipeTemplate(
            title: "Bibimbap Express",
            baseIngredients: ["arroz", "huevos", "zanahoria", "espinaca", "aceite de sésamo"],
            optionalIngredients: ["carne molida", "gochujang", "kimchi"],
            steps: ["cocinar arroz", "saltear vegetales", "freír huevo", "montar bowl", "agregar gochujang"],
            cookTime: 25,
            difficulty: .easy,
            missingToBuy: ["gochujang", "aceite de sésamo", "kimchi"]
        ),
        RecipeTemplate(
            title: "Japchae (Fideos de Batata)",
            baseIngredients: ["fideos de batata", "espinaca", "zanahoria", "cebolla", "salsa de soja"],
            optionalIngredients: ["carne molida", "champiñones", "aceite de sésamo"],
            steps: ["hidratar fideos", "saltear vegetales", "saltear carne", "mezclar con salsa", "servir"],
            cookTime: 30,
            difficulty: .medium,
            missingToBuy: ["fideos de batata", "aceite de sésamo", "salsa de soja"]
        ),
        RecipeTemplate(
            title: "Kimchi Fried Rice",
            baseIngredients: ["arroz", "kimchi", "huevos", "cebolla", "aceite de sésamo"],
            optionalIngredients: ["tocino", "algas nori"],
            steps: ["saltear kimchi", "agregar arroz", "mezclar", "hacer huevo frito", "servir"],
            cookTime: 15,
            difficulty: .easy,
            missingToBuy: ["kimchi", "aceite de sésamo", "algas nori"]
        ),
        RecipeTemplate(
            title: "Tteokbokki Simplificado",
            baseIngredients: ["pastel de arroz", "gochujang", "azúcar", "cebolla"],
            optionalIngredients: ["huevos duros", "fish cake"],
            steps: ["hervir agua", "agregar gochujang", "cocinar tteok", "reducir salsa", "servir"],
            cookTime: 20,
            difficulty: .easy,
            missingToBuy: ["pastel de arroz (tteok)", "gochujang"]
        )
    ]
    
    // MARK: - Recetas Italianas (15-40 min)
    static let italian: [RecipeTemplate] = [
        RecipeTemplate(
            title: "Pasta Aglio e Olio",
            baseIngredients: ["pasta seca", "ajo", "aceite de oliva", "perejil", "limón"],
            optionalIngredients: ["queso parmesano", "hojuelas de chile"],
            steps: ["hervir pasta", "saltear ajo en aceite", "mezclar pasta", "agregar perejil", "servir"],
            cookTime: 15,
            difficulty: .easy,
            missingToBuy: ["perejil fresco", "queso parmesano"]
        ),
        RecipeTemplate(
            title: "Pasta alla Puttanesca",
            baseIngredients: ["pasta seca", "tomate", "aceitunas", "alcaparras", "ajo"],
            optionalIngredients: ["anchoas", "albahaca"],
            steps: ["hervir pasta", "saltear ajo", "agregar tomates", "añadir aceitunas y alcaparras", "mezclar"],
            cookTime: 25,
            difficulty: .easy,
            missingToBuy: ["aceitunas negras", "alcaparras", "anchoas"]
        ),
        RecipeTemplate(
            title: "Risotto Express de Champiñones",
            baseIngredients: ["arroz arborio", "champiñones", "cebolla", "vino blanco", "queso parmesano"],
            optionalIngredients: ["mantequilla", "perejil"],
            steps: ["saltear cebolla", "tostar arroz", "agregar vino", "añadir caldo gradualmente", "terminar con queso"],
            cookTime: 30,
            difficulty: .medium,
            missingToBuy: ["arroz arborio", "vino blanco", "queso parmesano"]
        ),
        RecipeTemplate(
            title: "Caprese Pasta",
            baseIngredients: ["pasta seca", "tomate cherry", "mozzarella", "albahaca", "aceite de oliva"],
            optionalIngredients: ["vinagre balsámico", "ajo"],
            steps: ["hervir pasta", "cortar tomates", "mezclar todos los ingredientes", "servir frío o tibio"],
            cookTime: 15,
            difficulty: .easy,
            missingToBuy: ["mozzarella fresca", "albahaca fresca", "vinagre balsámico"]
        )
    ]
    
    // MARK: - Recetas Tailandesas (20-40 min)
    static let thai: [RecipeTemplate] = [
        RecipeTemplate(
            title: "Pad Thai Express",
            baseIngredients: ["fideos de arroz", "huevos", "zanahoria", "limón", "maní"],
            optionalIngredients: ["camarones", "tofu", "salsa de pescado"],
            steps: ["hidratar fideos", "saltear proteína", "agregar vegetales", "añadir salsa", "terminar con maní y limón"],
            cookTime: 25,
            difficulty: .medium,
            missingToBuy: ["fideos de arroz", "salsa de pescado", "tamarindo", "maní"]
        ),
        RecipeTemplate(
            title: "Curry Verde Tailandés",
            baseIngredients: ["leche de coco", "pasta de curry verde", "pechuga de pollo", "berenjena", "albahaca"],
            optionalIngredients: ["bambú", "pimiento"],
            steps: ["calentar curry", "agregar leche de coco", "cocinar pollo", "añadir vegetales", "servir con arroz"],
            cookTime: 30,
            difficulty: .medium,
            missingToBuy: ["leche de coco", "pasta de curry verde", "albahaca tailandesa"]
        ),
        RecipeTemplate(
            title: "Larb Gai (Ensalada de Pollo)",
            baseIngredients: ["carne molida de pollo", "limón", "cilantro", "menta", "cebolla"],
            optionalIngredients: ["arroz tostado molido", "salsa de pescado"],
            steps: ["cocinar pollo molido", "agregar hierbas", "aliñar con limón", "servir con lechuga"],
            cookTime: 20,
            difficulty: .easy,
            missingToBuy: ["menta fresca", "arroz tostado molido", "salsa de pescado"]
        )
    ]
    
    // MARK: - Recetas Japonesas (15-35 min)
    static let japanese: [RecipeTemplate] = [
        RecipeTemplate(
            title: "Oyakodon (Pollo y Huevo sobre Arroz)",
            baseIngredients: ["pechuga de pollo", "huevos", "cebolla", "arroz", "salsa de soja"],
            optionalIngredients: ["mirin", "dashi"],
            steps: ["cocinar arroz", "hervir pollo con cebolla", "agregar huevo", "servir sobre arroz"],
            cookTime: 25,
            difficulty: .easy,
            missingToBuy: ["mirin", "dashi en polvo"]
        ),
        RecipeTemplate(
            title: "Teriyaki Chicken Bowl",
            baseIngredients: ["pechuga de pollo", "salsa de soja", "miel", "arroz", "brócoli"],
            optionalIngredients: ["jengibre", "sésamo"],
            steps: ["marinar pollo", "cocinar arroz", "saltear pollo", "cocinar brócoli", "montar bowl"],
            cookTime: 30,
            difficulty: .easy,
            missingToBuy: ["mirin", "semillas de sésamo"]
        ),
        RecipeTemplate(
            title: "Yakisoba (Fideos Salteados)",
            baseIngredients: ["fideos ramen", "repollo", "zanahoria", "carne molida", "salsa yakisoba"],
            optionalIngredients: ["algas nori", "jengibre encurtido"],
            steps: ["cocinar fideos", "saltear carne", "agregar vegetales", "mezclar con salsa", "servir"],
            cookTime: 20,
            difficulty: .easy,
            missingToBuy: ["fideos ramen", "salsa yakisoba", "algas nori"]
        )
    ]
    
    // MARK: - Recetas Chinas (20-40 min)
    static let chinese: [RecipeTemplate] = [
        RecipeTemplate(
            title: "Chop Suey de Pollo",
            baseIngredients: ["pechuga de pollo", "repollo", "zanahoria", "salsa de soja", "maicena"],
            optionalIngredients: ["brotes de soja", "champiñones"],
            steps: ["marinar pollo", "saltear pollo", "agregar vegetales", "preparar salsa", "servir con arroz"],
            cookTime: 25,
            difficulty: .easy,
            missingToBuy: ["salsa de ostras", "brotes de soja"]
        ),
        RecipeTemplate(
            title: "Arroz Frito Yangzhou",
            baseIngredients: ["arroz", "huevos", "zanahoria", "guisantes", "jamón"],
            optionalIngredients: ["camarones", "cebollín"],
            steps: ["saltear huevo", "agregar vegetales", "añadir arroz", "incorporar proteínas", "servir caliente"],
            cookTime: 20,
            difficulty: .easy,
            missingToBuy: ["cebollín", "salsa de soja oscura"]
        ),
        RecipeTemplate(
            title: "Pollo Kung Pao",
            baseIngredients: ["pechuga de pollo", "maní", "pimiento", "salsa de soja", "maicena"],
            optionalIngredients: ["chiles secos", "aceite de sésamo"],
            steps: ["marinar pollo", "saltear pollo", "agregar vegetales", "añadir salsa y maní", "servir"],
            cookTime: 30,
            difficulty: .medium,
            missingToBuy: ["chiles secos", "salsa hoisin", "vinagre de arroz"]
        )
    ]
    
    // MARK: - Recetas Mediterráneas (20-40 min)
    static let mediterranean: [RecipeTemplate] = [
        RecipeTemplate(
            title: "Shakshuka",
            baseIngredients: ["huevos", "tomate", "pimiento", "cebolla", "ajo"],
            optionalIngredients: ["queso feta", "perejil"],
            steps: ["saltear vegetales", "agregar tomate", "hacer hoyos para huevos", "hornear/tapar", "servir con pan"],
            cookTime: 25,
            difficulty: .easy,
            missingToBuy: ["comino", "pimentón", "queso feta"]
        ),
        RecipeTemplate(
            title: "Ensalada Griega con Pollo",
            baseIngredients: ["pechuga de pollo", "tomate", "pepino", "aceitunas", "queso feta"],
            optionalIngredients: ["cebolla morada", "orégano"],
            steps: ["cocinar pollo", "cortar vegetales", "mezclar ensalada", "aliñar", "servir"],
            cookTime: 20,
            difficulty: .easy,
            missingToBuy: ["queso feta", "aceitunas kalamata", "orégano seco"]
        ),
        RecipeTemplate(
            title: "Pasta con Limón y Ricota",
            baseIngredients: ["pasta seca", "limón", "ricota", "albahaca", "ajo"],
            optionalIngredients: ["queso parmesano", "nueces"],
            steps: ["hervir pasta", "mezclar ricota con limón", "combinar todo", "agregar albahaca", "servir"],
            cookTime: 20,
            difficulty: .easy,
            missingToBuy: ["ricota", "queso parmesano", "albahaca fresca"]
        )
    ]
    
    // MARK: - Recetas Árabes (25-40 min)
    static let arabic: [RecipeTemplate] = [
        RecipeTemplate(
            title: "Shawarma de Pollo Casero",
            baseIngredients: ["pechuga de pollo", "yogur", "limón", "ajo", "comino"],
            optionalIngredients: ["tahini", "pan pita"],
            steps: ["marinar pollo", "cocinar pollo", "cortar en tiras", "preparar salsa", "armar wrap"],
            cookTime: 35,
            difficulty: .medium,
            missingToBuy: ["tahini", "pan pita", "comino", "pimentón"]
        ),
        RecipeTemplate(
            title: "Kofta con Arroz",
            baseIngredients: ["carne molida", "cebolla", "perejil", "arroz", "tomate"],
            optionalIngredients: ["menta", "canela"],
            steps: ["formar koftas", "cocinar arroz", "asar koftas", "hacer salsa", "servir"],
            cookTime: 30,
            difficulty: .medium,
            missingToBuy: ["comino", "canela", "perejil fresco"]
        ),
        RecipeTemplate(
            title: "Fattoush (Ensalada con Pan)",
            baseIngredients: ["pan pita", "tomate", "pepino", "lechuga", "limón"],
            optionalIngredients: ["sumac", "menta"],
            steps: ["tostar pan", "cortar vegetales", "mezclar", "aliñar", "servir inmediato"],
            cookTime: 15,
            difficulty: .easy,
            missingToBuy: ["sumac", "pan pita", "menta fresca"]
        )
    ]
    
    // MARK: - Recetas Indias (25-40 min)
    static let indian: [RecipeTemplate] = [
        RecipeTemplate(
            title: "Pollo Tikka Masala Express",
            baseIngredients: ["pechuga de pollo", "yogur", "tomate", "crema", "garam masala"],
            optionalIngredients: ["jengibre", "cilantro"],
            steps: ["marinar pollo", "cocinar pollo", "hacer salsa", "combinar", "servir con arroz"],
            cookTime: 35,
            difficulty: .medium,
            missingToBuy: ["garam masala", "comino", "cúrcuma", "jengibre"]
        ),
        RecipeTemplate(
            title: "Dal (Lentejas Especiadas)",
            baseIngredients: ["lentejas rojas", "tomate", "cebolla", "ajo", "comino"],
            optionalIngredients: ["jengibre", "cilantro", "cúrcuma"],
            steps: ["hervir lentejas", "saltear especias", "agregar tomate", "combinar", "servir con arroz"],
            cookTime: 30,
            difficulty: .easy,
            missingToBuy: ["lentejas rojas", "comino", "cúrcuma", "garam masala"]
        ),
        RecipeTemplate(
            title: "Aloo Gobi (Papa y Coliflor)",
            baseIngredients: ["papa", "coliflor", "tomate", "cebolla", "comino"],
            optionalIngredients: ["jengibre", "cúrcuma", "cilantro"],
            steps: ["saltear especias", "agregar vegetales", "cocinar tapado", "ajustar condimentos", "servir"],
            cookTime: 30,
            difficulty: .easy,
            missingToBuy: ["comino", "cúrcuma", "garam masala", "jengibre"]
        )
    ]
    
    // Función helper para obtener recetas por estilo
    static func recipes(for style: CuisineStyle) -> [RecipeTemplate] {
        switch style {
        case .coreana: return korean
        case .italiana: return italian
        case .tailandesa: return thai
        case .japonesa: return japanese
        case .china: return chinese
        case .mediterranea: return mediterranean
        case .arabe: return arabic
        case .india: return indian
        case .latinoamericana, .fusion: return []
        }
    }
}

// Template de receta para facilitar la generación
struct RecipeTemplate {
    let title: String
    let baseIngredients: [String]
    let optionalIngredients: [String]
    let steps: [String]
    let cookTime: Int
    let difficulty: Recipe.Difficulty
    let missingToBuy: [String] // Ingredientes típicos que hay que comprar
}
