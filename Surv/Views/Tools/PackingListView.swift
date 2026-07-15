import SwiftUI

struct PackingListView: View {
    @EnvironmentObject private var store: AppStore
    @State private var newItem = ""

    private var packedCount: Int {
        store.packingItems.filter(\.isPacked).count
    }

    var body: some View {
        List {
            Section {
                HStack {
                    TextField("Add an item", text: $newItem)
                        .submitLabel(.done)
                        .onSubmit(addItem)
                    Button(action: addItem) {
                        Image(systemName: "plus.circle.fill").font(.title2)
                    }
                    .disabled(newItem.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .listRowBackground(SurvTheme.surface)

            Section("\(packedCount) of \(store.packingItems.count) packed") {
                ForEach($store.packingItems) { $item in
                    Toggle(isOn: $item.isPacked) {
                        Text(item.name)
                            .strikethrough(item.isPacked)
                            .foregroundStyle(item.isPacked ? .secondary : .primary)
                    }
                    .tint(SurvTheme.success)
                }
                .onDelete { store.packingItems.remove(atOffsets: $0) }
                .onMove { store.packingItems.move(fromOffsets: $0, toOffset: $1) }
            }
            .listRowBackground(SurvTheme.surface)
        }
        .scrollContentBackground(.hidden)
        .toolbar { EditButton() }
        .navigationTitle("Packing List")
        .navigationBarTitleDisplayMode(.inline)
        .fieldBackground()
    }

    private func addItem() {
        let trimmed = newItem.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        store.packingItems.append(PackingItem(name: trimmed))
        newItem = ""
    }
}
