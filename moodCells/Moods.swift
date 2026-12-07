//
//  Moods.swift
//  moodCells
//
//  Created by Thomas Daly on 10/12/25.
//

import Foundation
import RealmSwift

class Moods: Object {
    @objc dynamic var mood: String = ""
    let moods = List<Moods>()
}
