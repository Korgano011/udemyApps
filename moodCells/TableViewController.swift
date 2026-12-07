//
//  TableViewController.swift
//  moodCells
//
//  Created by Thomas Daly on 10/12/25.
//

import UIKit
import RealmSwift
import Realm

class TableViewController: UITableViewController {
    
    let realm = try! Realm()
    
    var tableArray: Results<Moods>?
    
    var notificationToken: NotificationToken?
    
    @IBOutlet weak var addButton: UIBarButtonItem!
    
    @IBOutlet weak var whiteButton: UIBarButtonItem!
    
    @IBOutlet weak var softNudeButton: UIBarButtonItem!
    
    @IBOutlet weak var rosePinkButton: UIBarButtonItem!
    
    @IBOutlet weak var emeraldButton: UIBarButtonItem!
    
    @IBOutlet weak var lightBlueButton: UIBarButtonItem!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableArray = realm.objects(Moods.self)
        
        notificationToken = tableArray?.observe { [weak self] (changes: RealmCollectionChange<Results<Moods>>) in
            guard let tableView = self?.tableView else { return }
            switch changes {
            case .initial:
            tableView.reloadData()
            case .update(_, let deletions, let insertions, let modifications):
                tableView.performBatchUpdates( {
                    tableView.deleteRows(at: deletions.map({ IndexPath(row: $0, section: 0) }), with: .automatic)
                    tableView.insertRows(at: insertions.map({ IndexPath(row: $0, section: 0) }), with: .automatic)
                    tableView.reloadRows(at: modifications.map({ IndexPath(row: $0, section: 0) }), with: .automatic)
                }, completion: {finished in
                    if finished && !tableView.hasUncommittedUpdates {
                        
                    } else {
                        tableView.reloadData()
                    }
                    })
            case .error(let error):
                print("Error making changes, \(error)")
            }
        
        }
        
    }
    
    deinit {
        notificationToken?.invalidate()
    }
    
    func saveMoods(mood: Moods) {
        do {
            try realm.write {
                realm.add(mood)
            }
        } catch {
            print("Error in saving mood, \(error)")
        }
    }

    
    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return tableArray?.count ?? 0
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "colorCell", for: indexPath)

        // Configure the cell...
        cell.textLabel?.numberOfLines = 0
        
        if let moodObject = tableArray?[indexPath.row] {
            cell.textLabel?.text = moodObject.mood
        }
        
        
        return cell
    }
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            if let deletedMood = tableArray?[indexPath.row] {
                
                do {
                    try realm.write {
                        realm.delete(deletedMood)
                    }
                } catch {
                    print("Error deleting mood, \(error)")
                }
            }
        }
    }
    
    @IBAction func buttonPressed(_ sender: UIBarButtonItem) {
        
        switch sender.tag {
        case 0:
            var textField = UITextField()
            let alert = UIAlertController(title: "Add New Mood", message: "Change background color if desired", preferredStyle: .alert)
            let action = UIAlertAction(title: "Add Mood", style: .default) { (action) in
                let newMood = Moods()
                newMood.mood = textField.text!
                self.saveMoods(mood: newMood)
                
            }
            alert.addTextField { (alertTextField) in
                alertTextField.placeholder = "Create a new mood"
                textField = alertTextField
            }
            alert.addAction(action)
            present(alert, animated: true, completion: nil)
        case 1:
            tableView.backgroundColor = .white
        case 2:
            let softNude = UIColor(red: 0.97, green: 0.85, blue: 0.74, alpha: 1.00)
            tableView.backgroundColor = softNude
            
        case 3:
            let rosePink = UIColor(red: 0.97, green: 0.53, blue: 0.60, alpha: 1.00)
            tableView.backgroundColor = rosePink
        case 4:
            let emerald = UIColor(red: 0.18, green: 0.80, blue: 0.44, alpha: 1.00)
            tableView.backgroundColor = emerald
        case 5:
            let lightBlue = UIColor(red: 0.51, green: 0.93, blue: 0.93, alpha: 1.00)
            tableView.backgroundColor = lightBlue
        default:
        print("No such button. Please check the code.")
        }
    }
    
    
    /*
    // Override to support editing the table view.
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            // Delete the row from the data source
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
        }    
    }
    */
}
