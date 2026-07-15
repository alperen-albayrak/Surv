import SwiftUI

struct UnitConverterView: View {
    enum Category: String, CaseIterable, Identifiable {
        case distance = "Distance"
        case temperature = "Temperature"
        case mass = "Weight"
        var id: String { rawValue }
    }

    @State private var category: Category = .distance
    @State private var input = 1.0

    var body: some View {
        Form {
            Section {
                Picker("Measurement", selection: $category) {
                    ForEach(Category.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)
            }
            .listRowBackground(SurvTheme.surface)

            Section("Input") {
                LabeledContent(inputUnit) {
                    TextField("Value", value: $input, format: .number)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                }
            }
            .listRowBackground(SurvTheme.surface)

            Section("Converted") {
                LabeledContent(outputUnit) {
                    Text(converted.formatted(.number.precision(.fractionLength(2))))
                        .font(.headline.monospacedDigit())
                }
            }
            .listRowBackground(SurvTheme.surface)
        }
        .scrollContentBackground(.hidden)
        .navigationTitle("Convert")
        .navigationBarTitleDisplayMode(.inline)
        .fieldBackground()
    }

    private var inputUnit: String {
        switch category {
        case .distance: return "Kilometers"
        case .temperature: return "Celsius"
        case .mass: return "Kilograms"
        }
    }

    private var outputUnit: String {
        switch category {
        case .distance: return "Miles"
        case .temperature: return "Fahrenheit"
        case .mass: return "Pounds"
        }
    }

    private var converted: Double {
        switch category {
        case .distance: return input * 0.621371
        case .temperature: return input * 9 / 5 + 32
        case .mass: return input * 2.20462
        }
    }
}
