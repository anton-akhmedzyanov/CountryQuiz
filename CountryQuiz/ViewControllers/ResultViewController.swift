//
//  ResultViewController.swift
//  CountryQuiz
//
//  Created by Anton Akhmedzyanov on 06.04.2025.
//

import UIKit

final class ResultViewController: UIViewController {

    @IBOutlet var resultLabel: UILabel!
    var answerResults: [Answer] = []
    private var numberCorrectAnswers = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        countCorrectAnswers()
        resultLabel.text = "Вы верно ответили на \(numberCorrectAnswers) из \(answerResults.count) вопросов!"
        navigationItem.hidesBackButton = true
    }
    
    
    
    @IBAction func exitButtonPressed(_ sender: UIBarButtonItem) {
        //navigationController?.dismiss(animated: true)
        //view.window?.rootViewController?.dismiss(animated: true)
    }
    
    
    private func countCorrectAnswers() {
        answerResults.forEach { answer in
            answer.isCorrect ? numberCorrectAnswers += 1 : ()
        }
    }
    
    
    
    
    
    
    
    
}
