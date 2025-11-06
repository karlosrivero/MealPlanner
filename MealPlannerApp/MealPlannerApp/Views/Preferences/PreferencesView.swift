import SwiftUI

struct PreferencesView: View {
    @EnvironmentObject var app: AppState
    var body: some View {
        Form {
            // NUEVO: Selector de Estilo de Cocina
            Section("Estilo de Cocina") {
                Picker("Estilo", selection: $app.prefs.cuisineStyle) {
                    ForEach(CuisineStyle.allCases) { style in
                        HStack {
                            Text(style.emoji)
                            Text(style.description)
                        }.tag(style)
                    }
                }
                .pickerStyle(.menu)
                
                Text("Elige el estilo de cocina para tus recetas. La app te dirá qué comprar.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            
            Section("Región / País") {
                Picker("Región", selection: $app.prefs.region) {
                    ForEach(Region.allCases) { r in
                        Text(r.rawValue.capitalized).tag(r)
                    }
                }
                Text("La app adapta sugerencias según región (arepas/plátano, milanesas/pastas, etc.).")
                    .font(.footnote).foregroundStyle(.secondary)
            }
            
            Section("Tiempo y cantidad") {
                Stepper("Tiempo máx: \(app.prefs.maxMinutes) min", value: $app.prefs.maxMinutes, in: 10...120, step: 5)
                Picker("Período", selection: $app.prefs.period) {
                    ForEach(PlanPeriod.allCases) { p in
                        Text(p.rawValue.capitalized).tag(p)
                    }
                }
                Stepper("Cantidad de recetas: \(app.prefs.recipesCount)", value: $app.prefs.recipesCount, in: 3...60, step: 1)
            }
            
            Section("Repeticiones") {
                Picker("Política", selection: $app.prefs.repeatPolicy) {
                    ForEach(RepeatPolicy.allCases) { p in
                        Text(p.description.capitalized).tag(p)
                    }
                }
            }
            
            Section("Alergias / Restricciones") {
                RestrictionToggles(value: $app.prefs.restrictions)
            }
            
            Section {
                Button {
                    app.regeneratePlan()
                } label: {
                    HStack {
                        Spacer()
                        Image(systemName: "arrow.clockwise")
                        Text("Generar nuevo plan")
                        Spacer()
                    }
                }
            }
        }
        .navigationTitle("Preferencias")
        .onChange(of: app.prefs.cuisineStyle) { _, _ in
            app.regeneratePlan()
        }
    }
}

struct RestrictionToggles: View {
    @Binding var value: Restrictions
    var body: some View {
        Toggle("Celíaco", isOn: binding(for: .celiaco))
        Toggle("0 harinas", isOn: binding(for: .sinHarinas))
        Toggle("0 frituras", isOn: binding(for: .sinFrituras))
        Toggle("0 azúcar", isOn: binding(for: .sinAzucar))
        Toggle("Vegetariano", isOn: binding(for: .vegetariano))
        Toggle("Vegano", isOn: binding(for: .vegano))
        Toggle("Sin lactosa", isOn: binding(for: .sinLactosa))
        Toggle("Alergia a nueces", isOn: binding(for: .alergiasNueces))
    }
    private func binding(for flag: Restrictions) -> Binding<Bool> {
        Binding(get: { value.contains(flag) },
                set: { newVal in if newVal { value.insert(flag) } else { value.remove(flag) } })
    }
}
