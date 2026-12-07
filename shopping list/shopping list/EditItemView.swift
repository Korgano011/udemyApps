//
//  EditItemView.swift
//  shopping list
//
//  Created by Thomas Daly on 7/2/25.
//

import SwiftUI
import SwiftData

struct EditItemView: View {
    @Bindable var item: Item
    var body: some View {
        Form {
            TextField("Name", text: $item.name)
            TextField("Details", text: $item.details, axis: .vertical)
            DatePicker("Date", selection: $item.date)
            
            Section("Essential") {
                Picker("Essential", selection: $item.essential) {
                    Text("Yes").tag(true)
                    Text("No").tag(false)
                    
                }
                .pickerStyle(.segmented)
            }
        }
        .navigationTitle("Edit item")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    do {
            let config = ModelConfiguration(isStoredInMemoryOnly: true)
            let container = try ModelContainer(for: Item.self, configurations: config)

            let example = Item(
                name: "Example item",
                details: "Example details go here and will automatically expand vertically when edited", date: .now, essential: true
            )

            return EditItemView(item: example)
                .modelContainer(container)
        } catch {
            fatalError("Failed to create model container.")
        }
    }
