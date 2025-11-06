#!/bin/bash
# Script para verificar que todos los archivos estén en su lugar

echo "🔍 Verificando archivos del proyecto MealPlanner..."
echo ""

# Colores
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Archivos a verificar
declare -a files=(
    "MealPlannerApp/MealPlannerApp/Models/Models.swift"
    "MealPlannerApp/MealPlannerApp/Engine/RecipeEngine.swift"
    "MealPlannerApp/MealPlannerApp/Engine/CuisineRecipes.swift"
    "MealPlannerApp/MealPlannerApp/Engine/RegionHeuristics.swift"
    "MealPlannerApp/MealPlannerApp/State/AppState.swift"
    "MealPlannerApp/MealPlannerApp/Views/ContentView.swift"
    "MealPlannerApp/MealPlannerApp/Views/Plan/PlanView.swift"
    "MealPlannerApp/MealPlannerApp/Views/Preferences/PreferencesView.swift"
    "MealPlannerApp/MealPlannerApp/Views/Pantry/PantryView.swift"
    "MealPlannerApp/MealPlannerApp/MealPlannerApp.swift"
)

missing_files=0

for file in "${files[@]}"
do
    if [ -f "$file" ]; then
        echo -e "${GREEN}✓${NC} $file"
    else
        echo -e "${RED}✗${NC} $file ${RED}(FALTA)${NC}"
        ((missing_files++))
    fi
done

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ $missing_files -eq 0 ]; then
    echo -e "${GREEN}✅ Todos los archivos están en su lugar!${NC}"
    echo ""
    echo "📝 SIGUIENTE PASO:"
    echo "1. Abre MealPlannerApp.xcodeproj en Xcode"
    echo "2. Agrega CuisineRecipes.swift al proyecto:"
    echo "   - Click derecho en carpeta 'Engine'"
    echo "   - 'Add Files to MealPlannerApp...'"
    echo "   - Selecciona 'CuisineRecipes.swift'"
    echo "   - Marca 'Copy items if needed'"
    echo "   - Click 'Add'"
    echo "3. Build y ejecuta (Cmd+R)"
    echo ""
    echo "🎉 ¡Listo para probar las nuevas funcionalidades!"
else
    echo -e "${RED}❌ Faltan $missing_files archivo(s)${NC}"
    echo ""
    echo "⚠️  Algunos archivos no se encontraron."
    echo "    Verifica que estés en el directorio correcto."
fi

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📚 Documentación disponible:"
echo "   - NUEVAS_FUNCIONALIDADES.md (detalles técnicos)"
echo "   - GUIA_VISUAL.md (guía de uso con ejemplos)"
echo ""
