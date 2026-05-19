//
//  ViewController.swift
//  Counter
//
//  Created by Алик on 15.05.2026.
//
import Foundation
import UIKit

//ДОБАВИТЬ ЯТОБЫ ТЕКСТВЬЮ МАГНИТИЛСЯ КНИЗУ!!!!!!!!!!!
protocol BuutonsForCounter{
    
    
}


final class ViewController: UIViewController, BuutonsForCounter {
    
    //MARK: - variables
    
    static var counterScore = 0
    
    @IBOutlet weak var textView: UITextView!
    @IBOutlet weak var counterLabel: UILabel!
    
    @IBAction func plusButtonTap(_ sender: Any) {
        counterPlus()
        counterScoreDisplay()
        textView.text += "\(date()): \(K.plusTextView)\n"
    }
    
    @IBAction func minusButtonTap(_ sender: Any) {
        if ViewController.counterScore > 0 {
            counterMinus()
            counterScoreDisplay()
            textView.text += "\(date()): \(K.minusTextView)\n"
        }else{
            textView.text += "\(date()): \(K.belowZero)\n"
        }
    }
    
    @IBAction func refreshButtonTap(_ sender: Any) {
        counterRefresh()
        counterScoreDisplay()
        textView.text += "\(date()): \(K.refreshTextView)\n"
    }
    
    //MARK: - functions
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        counterLabel.text = String(K.counterZero)
        textView.text = K.startTextView
    }

    func counterPlus(){
        ViewController.counterScore += K.counerStep
    }
    func counterMinus(){
        ViewController.counterScore -= K.counerStep
    }
    func counterRefresh(){
        ViewController.counterScore = K.counterZero
    }
    func counterScoreDisplay(){
        counterLabel.text = String(ViewController.counterScore)
    }
    func date() -> String{
        let date = Date()
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

