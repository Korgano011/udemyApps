//
//  ViewController.swift
//  Dicee
//
//  Created by Thomas Daly on 7/30/25.
//

import UIKit

class ViewController: UIViewController {
    
    var randomDiceIndex1: Int8 = 0
    var randomDiceIndex2: Int8 = 0
    
    let diceArray = ["dice1", "dice2", "dice3", "dice4", "dice5", "dice6"]
    
    @IBOutlet weak var diceImageView1: UIImageView!
    @IBOutlet weak var diceImageView2: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        updateDiceimages()
        // Do any additional setup after loading the view.
    }

    @IBAction func rollButtonPressed(_ sender: UIButton) {
        
        updateDiceimages()
    }
    func updateDiceimages() {
        randomDiceIndex1 = Int8(arc4random_uniform(6))
        randomDiceIndex2 = Int8(arc4random_uniform(6))
        
        diceImageView1.image = UIImage(named: diceArray[Int(Int8(randomDiceIndex1))])
        diceImageView2.image = UIImage(named: diceArray[Int(Int8(randomDiceIndex2))])
    }
    override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        updateDiceimages()
    }
}

