//
//  ViewController.swift
//  caculator
//
//  Created by  User on 02.10.2025.
//

import UIKit

class CalculatorController: UIViewController {
    // MARK: Properties
    @IBOutlet weak var display: UILabel!
    private var isTyping = false
    
    
    // MARK: Methods
    @IBAction func digitProcessing(_ sender: UIButton) {
        if let digit = sender.titleLabel?.text, let oldText = display.text {
            if !isTyping {
                if(digit != "0"){
                    display.text = digit
                    isTyping = true
                }
            }
            else{
                display.text = oldText + digit
            }
        }
    }
    
    private var displayDouble:Double? {
        get {
            if let strNumber = display.text, let so = Double(strNumber){
                return so
            }
            return nil
        }
        set {
            if let newValue = newValue {
                let PN = newValue.demNguyen()
                let TP = newValue.demPhan()
                if PN + TP <= 11 {
                    if TP == 0 {
                        display.text = String(format: "%.0f", newValue)
                    }
                    else{
                        display.text = String(format: "%.10f", newValue)
                    }
                }
                else{
                    let lamTron = 11 - PN > 0 ? 11 - PN : 0
                    display.text = String(format: "%.\(lamTron)f", newValue)
                }
            }
        }
    }
    
    @IBAction func funtionProcessing(_ sender: UIButton) {
        if let mathfun = sender.titleLabel?.text{
            switch mathfun {
            case "𝝅": displayDouble = Double.pi
            case "e": displayDouble = M_E
            case "√": if let displayDouble = displayDouble {
                self.displayDouble = sqrt(displayDouble)
            }
            default : break
            }
        }
        
        
        isTyping = false
    }
    
}

extension Double {
    func demNguyen() -> Int {
        let strNguyen = String(self).split(separator: ".")[0]
        return strNguyen.count
    }
    func demPhan() -> Int {
        let strPhan = String(self).split(separator: ".")[1]
        if strPhan == "0"{
            return 0
        }
        return strPhan.count
    }
}

