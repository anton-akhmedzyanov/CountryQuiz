//
//  ResultCinemaViewController.swift
//  CountryQuiz
//
//  Created by Anton Akhmedzyanov on 13.04.2025.
//

import UIKit

final class ResultCinemaViewController: UIViewController {
    
    @IBOutlet var resultLabel: UILabel!
    var correctAnswers: [MovieAnswer] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
        resultLabel.text = "Ваш результат - \(correctAnswers.count) правильных ответов!"
    }
}
