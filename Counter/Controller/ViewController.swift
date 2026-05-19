//
//  ViewController.swift
//  Counter
//
//  Created by Алик on 15.05.2026.
//
import Foundation
import UIKit


protocol ForCounter{
    func counterPlus()
    func counterMinus()
    func counterRefresh()
    func counterScoreDisplay()
    func date() -> String
    func textViewToBottom()
}


final class ViewController: UIViewController {
    
    var counterScore = 0
    
    @IBOutlet weak var textView: UITextView!
    @IBOutlet weak var counterLabel: UILabel!
    
    @IBAction func plusButtonTap(_ sender: Any) {
        counterPlus()
        counterScoreDisplay()
        textView.text += "\(date()): \(K.plusTextView)\n"
        textViewToBottom()
    }
    
    @IBAction func minusButtonTap(_ sender: Any) {
        if  counterScore > 0 {
            counterMinus()
            counterScoreDisplay()
            textView.text += "\(date()): \(K.minusTextView)\n"
            textViewToBottom()
        }else{
            textView.text += "\(date()): \(K.belowZero)\n"
            textViewToBottom()
        }
    }
    
    @IBAction func refreshButtonTap(_ sender: Any) {
        counterRefresh()
        counterScoreDisplay()
        textView.text += "\(date()): \(K.refreshTextView)\n"
        textViewToBottom()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        counterLabel.text = String(K.counterZero)
        textView.text = K.startTextView
    }
    
    
}


extension ViewController:ForCounter{
    func counterPlus(){
        counterScore += K.counerStep
    }
    func counterMinus(){
        counterScore -= K.counerStep
    }
    func counterRefresh(){
        counterScore = K.counterZero
    }
    func counterScoreDisplay(){
        counterLabel.text = String(counterScore)
    }
    func date() -> String{
        let date = Date()
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
    func textViewToBottom(){
        let bottom = NSRange(location: textView.text.count - 1, length: 1)
        textView.scrollRangeToVisible(bottom)
    }
}
