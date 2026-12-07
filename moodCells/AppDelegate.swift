//
//  AppDelegate.swift
//  moodCells
//
//  Created by Thomas Daly on 10/11/25.
//

import UIKit
import RealmSwift

@main
class AppDelegate: UIResponder, UIApplicationDelegate {



    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        do {
            _ = try Realm()
        } catch {
            print("Not ready for realm. Take a cruise to Bimini.")
        }
        
        return true
    }

    
}

