//
//  ViewController.swift
//  card scores
//
//  Created by Thomas Daly on 12/18/25.
//

import Cocoa

class ViewController: NSViewController {
    
    @IBOutlet weak var pinkPlayer: NSTextField!
    
    @IBOutlet weak var peachPlayer: NSTextField!
    
    @IBOutlet weak var emeraldPlayer: NSTextField!
    
    @IBOutlet weak var lavenderPlayer: NSTextField!
    
    var score: Int = 0
  
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

    override var representedObject: Any? {
        didSet {
        // Update the view, if already loaded.
        }
    }

    @IBAction func pinkStepper(_ sender: NSStepper) {
        stepperValueChanged(sender)
    }
    
    @IBAction func peachStepper(_ sender: NSStepper) {
        stepperValueChanged1(sender)
    }
   
    
    @IBAction func emeraldStepper(_ sender: NSStepper) {
        stepperValueChanged2(sender)
    }
    
    @IBAction func lavenderStepper(_ sender: NSStepper) {
        stepperValueChanged3(sender)
    }
    @IBAction func stepperValueChanged(_ sender: NSStepper) {
        score = sender.integerValue
        pinkPlayer.stringValue = "\(score)"
    }
    @IBAction func stepperValueChanged1(_ sender: NSStepper) {
        score = sender.integerValue
        peachPlayer.stringValue = "\(score)"
    }
    @IBAction func stepperValueChanged2(_ sender: NSStepper) {
        score = sender.integerValue
        emeraldPlayer.stringValue = "\(score)"
    }
    @IBAction func stepperValueChanged3(_ sender: NSStepper) {
        score = sender.integerValue
        lavenderPlayer.stringValue = "\(score)"
    }
}

