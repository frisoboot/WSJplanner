import SwiftUI

struct ChecklistItem: Identifiable {
    let id: String
    let text: String
    let category: String
    let condition: ChecklistCondition

    enum ChecklistCondition {
        case always
        case ferryRequired
        case slovenie
        case italie
    }
}

struct ChecklistView: View {
    @AppStorage("checklist_items") private var checkedItemsData: Data = Data()
    @State private var checkedItems: Set<String> = []

    var selectedRoute: Route?

    private var visibleItems: [ChecklistItem] {
        Self.allItems.filter { item in
            switch item.condition {
            case .always:
                return true
            case .ferryRequired:
                return selectedRoute?.ferryRequired == true
            case .slovenie:
                guard let key = selectedRoute?.destinationKey else { return false }
                return key == "dubrovnik"
            case .italie:
                guard let key = selectedRoute?.destinationKey else { return false }
                return ["genua", "napels", "sardinie"].contains(key)
            }
        }
    }

    private var progress: Double {
        guard !visibleItems.isEmpty else { return 0 }
        let checked = visibleItems.filter { checkedItems.contains($0.id) }.count
        return Double(checked) / Double(visibleItems.count)
    }

    private var groupedItems: [(String, [ChecklistItem])] {
        let grouped = Dictionary(grouping: visibleItems) { $0.category }
        let order = ["Documenten", "Voertuig", "Lading", "Persoonlijk", "Route-specifiek"]
        return order.compactMap { cat in
            guard let items = grouped[cat], !items.isEmpty else { return nil }
            return (cat, items)
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Progress header
                progressHeader

                List {
                    ForEach(groupedItems, id: \.0) { category, items in
                        Section(category) {
                            ForEach(items) { item in
                                ChecklistRow(
                                    item: item,
                                    isChecked: checkedItems.contains(item.id)
                                ) {
                                    toggleItem(item.id)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Checklist")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Reset") {
                        checkedItems.removeAll()
                        saveCheckedItems()
                    }
                    .foregroundColor(.red)
                }
            }
            .onAppear { loadCheckedItems() }
        }
    }

    private var progressHeader: some View {
        VStack(spacing: 8) {
            let checkedCount = visibleItems.filter { checkedItems.contains($0.id) }.count
            Text("\(checkedCount) van \(visibleItems.count) afgevinkt")
                .font(.subheadline.bold())
                .foregroundColor(.wsyBlue)

            ProgressView(value: progress)
                .tint(progress == 1.0 ? .green : .wsyOrange)
                .scaleEffect(y: 2)

            if progress == 1.0 {
                Label("Alles afgevinkt! Goede reis!", systemImage: "checkmark.seal.fill")
                    .font(.caption.bold())
                    .foregroundColor(.green)
            }
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
    }

    private func toggleItem(_ id: String) {
        if checkedItems.contains(id) {
            checkedItems.remove(id)
        } else {
            checkedItems.insert(id)
        }
        saveCheckedItems()
    }

    private func saveCheckedItems() {
        if let data = try? JSONEncoder().encode(Array(checkedItems)) {
            checkedItemsData = data
        }
    }

    private func loadCheckedItems() {
        if let items = try? JSONDecoder().decode([String].self, from: checkedItemsData) {
            checkedItems = Set(items)
        }
    }

    // MARK: - All checklist items

    static let allItems: [ChecklistItem] = [
        // Documenten
        ChecklistItem(id: "dkv", text: "DKV-brandstofpas aanwezig (code: 9087)", category: "Documenten", condition: .always),
        ChecklistItem(id: "rijbewijs", text: "Rijbewijs + ID-kaart / paspoort", category: "Documenten", condition: .always),
        ChecklistItem(id: "delivery", text: "Deliverysheets + facturen (2 sets)", category: "Documenten", condition: .always),
        ChecklistItem(id: "instructies", text: "Leveringsinstructies van planning ontvangen", category: "Documenten", condition: .always),

        // Voertuig
        ChecklistItem(id: "tolbadge", text: "Tolbadge(s) op voorruit (oranje FR/ES + grijze IT)", category: "Voertuig", condition: .always),
        ChecklistItem(id: "adblue", text: "AdBlue bijgevuld tot de rand", category: "Voertuig", condition: .always),
        ChecklistItem(id: "ruitensproeier", text: "Ruitensproeiervloeistof gecontroleerd", category: "Voertuig", condition: .always),
        ChecklistItem(id: "banden", text: "Bandenspanning: voor 3,5 bar / achter 4,5 bar", category: "Voertuig", condition: .always),
        ChecklistItem(id: "schade", text: "Bus gecontroleerd op schade (samen met collega)", category: "Voertuig", condition: .always),

        // Lading
        ChecklistItem(id: "koeling", text: "Koeling ingesteld op juiste temperatuur (standaard 4\u{00B0}C)", category: "Lading", condition: .always),

        // Persoonlijk
        ChecklistItem(id: "marinetraffic", text: "MarineTraffic app gedownload / actief", category: "Persoonlijk", condition: .always),
        ChecklistItem(id: "saldo", text: "Voldoende saldo op eigen rekening", category: "Persoonlijk", condition: .always),
        ChecklistItem(id: "telefoon", text: "Telefoon + oplader + reservetelefoon", category: "Persoonlijk", condition: .always),
        ChecklistItem(id: "uniform", text: "WSY-uniform aan tijdens levering", category: "Persoonlijk", condition: .always),

        // Route-specifiek (conditioneel)
        ChecklistItem(id: "ferry_stroom", text: "Stroomaansluiting voor koeling aangevraagd bij ferry", category: "Route-specifiek", condition: .ferryRequired),
        ChecklistItem(id: "vignet_slo", text: "Vignet Slovenie digitaal geregeld (categorie: BUS)", category: "Route-specifiek", condition: .slovenie),
        ChecklistItem(id: "tolbadge_it", text: "Grijze tolbadge actief op voorruit", category: "Route-specifiek", condition: .italie),
    ]
}

struct ChecklistRow: View {
    let item: ChecklistItem
    let isChecked: Bool
    let onToggle: () -> Void

    var body: some View {
        Button(action: onToggle) {
            HStack(spacing: 12) {
                Image(systemName: isChecked ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundColor(isChecked ? .green : .secondary)

                Text(item.text)
                    .font(.subheadline)
                    .foregroundColor(isChecked ? .secondary : .primary)
                    .strikethrough(isChecked)

                Spacer()
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .frame(minHeight: 44)
        .accessibilityLabel(item.text)
        .accessibilityValue(isChecked ? "afgevinkt" : "niet afgevinkt")
        .accessibilityAddTraits(.isButton)
    }
}

#Preview {
    ChecklistView()
}
