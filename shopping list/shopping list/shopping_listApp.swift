//
//  shopping_listApp.swift
//  shopping list
//
//  Created by Thomas Daly on 7/2/25.
//

import SwiftUI
import SwiftData

@main
struct shopping_listApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for : Item.self)
    }
}
