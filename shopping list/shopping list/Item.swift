//
//  Item.swift
//  shopping list
//
//  Created by Thomas Daly on 7/2/25.
//

import Foundation
import SwiftData

@Model
class Item {
    var name: String
    var details: String
    var date: Date
    var essential: Bool
    
    init(name: String, details: String, date: Date, essential: Bool) {
        self.name = name
        self.details = details
        self.date = date
        self.essential = essential
    }
}
