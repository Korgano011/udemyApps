//
//  ViewController.swift
//  ViewControllerLifecycle
//
//  Created by Angela Yu on 28/10/2019.
//  Copyright © 2019 Angela Yu. All rights reserved.
//

import UIKit

class ViewController1: UIViewController, UITextFieldDelegate {
    
    @IBOutlet weak var whiteLabel: UILabel!
    
    @IBOutlet weak var softNudeLabel: UILabel!
    
    @IBOutlet weak var roseNudeLabel: UILabel!
    
    @IBOutlet weak var emeraldLabel: UILabel!
    
    @IBOutlet weak var field1: UITextField!
    
    @IBOutlet weak var field2: UITextField!
    
    @IBOutlet weak var field3: UITextField!
    
    @IBOutlet weak var field4: UITextField!
    
    var count: Int16 = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        field1.delegate = self
        field1.placeholder = "Name"
        field2.delegate = self
        field2.placeholder = "Name"
        field3.delegate = self
        field3.placeholder = "Name"
        field4.delegate = self
        field4.placeholder = "Name"
        
        
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        
        field1.endEditing(true)
        field2.endEditing(true)
        field3.endEditing(true)
        field4.endEditing(true)
        
        return true
    }
    
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        if field1.text != "" {
           return true
        } else {
            field1.placeholder = "Name"
            return false
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
    }
    
    @IBAction func whiteStepper(_ sender: UIStepper) {
        
        stepperValueChanged(sender)
        
    }
    
    @IBAction func softNudeStepper(_ sender: UIStepper) {
        
        stepperValueChanged1(sender)
    }
    
    @IBAction func roseNudeStepper(_ sender: UIStepper) {
        
        stepperValueChanged2(sender)
    }
    
    @IBAction func emeraldStepper(_ sender: UIStepper) {
    
        stepperValueChanged3(sender)
    }
    @IBAction func stepperValueChanged(_ sender: UIStepper) {
        whiteLabel.text = String(format: "%.0f", sender.value)
        _ = Int16(sender.value)
    }
    @IBAction func stepperValueChanged1(_ sender: UIStepper) {
        softNudeLabel.text = String(format: "%.0f", sender.value)
        _ = Int16(sender.value)
    }
    @IBAction func stepperValueChanged2(_ sender: UIStepper) {
        roseNudeLabel.text = String(format: "%.0f", sender.value)
        _ = Int16(sender.value)
    }
    @IBAction func stepperValueChanged3(_ sender: UIStepper) {
        emeraldLabel.text = String(format: "%.0f", sender.value)
        _ = Int16(sender.value)
    }
}
