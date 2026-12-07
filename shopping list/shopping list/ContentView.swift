//
//  ContentView.swift
//  shopping list
//
//  Created by Thomas Daly on 7/2/25.
//

import SwiftUI
import SwiftData

// MARK: - Views

struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @State private var path = [Item]()
    @Query var items: [Item]
    
    var body: some View {
        NavigationStack(path: $path) {
            List {
                ForEach(items) { item in
                    NavigationLink(value: item) {
                        VStack(alignment: .leading) {
                            Text(item.name)
                                .font(.headline)
                            Text(item.date.formatted(date: .long, time: .omitted))
                        }
                    }
                    
                }
                .onDelete(perform: deleteItems)
            }
            .navigationTitle("Shopping list")
            .navigationDestination(for: Item.self) { item in  EditItemView(item: item)
        }
            .toolbar {
                Button("Reload", action: addItems)
                Button("Add item", systemImage: "plus", action: addItem)
            }
        }
    }
    // MARK: - Items
    func addItems() {
        let milk = Item(
            name: "Milk",
            details: "1 gallon or 1/2 gallon",
            date: .now,
            essential: true
        )
        
        let kale = Item(
            name: "Kale",
            details: "1 bag",
            date: .now,
            essential: true
        )
        
        let banannas = Item(
            name: "Bananas",
            details: "1 hand",
            date: .now,
            essential: true
        )
        
        let spwater = Item(
            name: "Sparkling water",
            details: "1 or 2 cases of Schweppes and/or vintage." + "bruuuuuuuu",
            date: .now,
            essential: true
        )
        
        let cereal = Item(
            name: "Cereal",
            details: "Shredded wheat",
            date: .now,
            essential: true
        )
        
        let bread = Item(
            name: "Bread",
            details: "1 loaf of wheat bread",
            date: .now,
            essential: true
        )
        
        let pbutter = Item(
            name: "Peanut butter",
            details: "1 jar of bowl and basket",
            date: .now,
            essential: true
        )
        
        let tburgers = Item(
            name: "Turkey burgers",
            details: "1 package of turkey burgers",
            date: .now,
            essential: true
        )
        
        let cpats = Item(
            name: "Chicken patties",
            details: "1 package of regular or spicy",
            date: .now,
            essential: true
        )
        
        let coffee = Item(
            name: "Coffee",
            details: "1 can of coffee",
            date: .now,
            essential: true
        )
        
        let hdogs = Item(
            name: "Hot dogs",
            details: "Include buns if needed",
            date: .now,
            essential: true
        )
        
        let fish = Item(
            name: "Fish filets",
            details: "Filets or fish sticks",
            date: .now,
            essential: true
       )
        let strawberries = Item(
            name: "Strawberries",
            details: "Fresh strawberries",
            date: .now,
            essential: true
       )
        
        let pseeds = Item(
            name: "Pumpkin seeds",
            details: "Bob's red mill. Found at aisle 1",
            date: .now,
            essential: true
        )
      // MARK: - Model context
        modelContext.insert(milk)
        modelContext.insert(kale)
        modelContext.insert(bread)
        modelContext.insert(banannas)
        modelContext.insert(spwater)
        modelContext.insert(cereal)
        modelContext.insert(pbutter)
        modelContext.insert(tburgers)
        modelContext.insert(cpats)
        modelContext.insert(coffee)
        modelContext.insert(hdogs)
        modelContext.insert(fish)
        modelContext.insert(strawberries)
        modelContext.insert(pseeds)
        
    }
    func addItem() {
        let item = Item(
            name: "",
            details: "",
            date: .now,
            essential: false
        )
        modelContext.insert(item)
        path = [item]
    }
    func deleteItems(_ indexSet: IndexSet) {
        for index in indexSet {
            let item = items[index]
            modelContext.delete(item)
        }
    }
}
#Preview {
    ContentView()
}
