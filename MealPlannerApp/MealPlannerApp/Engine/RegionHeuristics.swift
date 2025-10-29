import Foundation

enum RegionHeuristics {
    static func typicalStarches(for region: Region) -> [String] {
        switch region {
        case .argentina: return ["papa", "pasta seca", "arroz", "polenta"]
        case .venezuela: return ["harina de maíz", "plátano", "yuca", "arroz"]
        case .colombia:  return ["plátano", "arepa", "arroz", "yuca"]
        case .mexico:    return ["tortilla", "arroz"]
        case .chile:     return ["papa", "arroz"]
        case .peru:      return ["papa", "arroz", "quinoa"]
        case .uruguay:   return ["papa", "pasta seca", "arroz"]
        case .otro:      return ["arroz", "pasta seca"]
        }
    }
    static func proteinBias(for region: Region) -> [String] {
        switch region {
        case .argentina, .uruguay: return ["carne molida", "pechuga de pollo", "huevos"]
        case .venezuela, .colombia: return ["pechuga de pollo", "huevos", "carne molida", "queso"]
        case .mexico: return ["pechuga de pollo", "carne molida", "huevos", "frijoles"]
        case .chile, .peru: return ["pescado", "pechuga de pollo", "huevos"]
        case .otro: return ["huevos", "pechuga de pollo"]
        }
    }
}
