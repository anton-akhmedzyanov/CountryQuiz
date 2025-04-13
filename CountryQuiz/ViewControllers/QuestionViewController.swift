//
//  QuestionViewController.swift
//  CountryQuiz
//
//  Created by Anton Akhmedzyanov on 06.04.2025.
//

import UIKit

final class QuestionViewController: UIViewController {
    
    //MARK: - IBOutlets
    
    @IBOutlet var progressView: UIProgressView!
    @IBOutlet var flagImageView: UIImageView!
    
    @IBOutlet var firstFlagStackView: UIStackView!
    @IBOutlet var firstFlagButtons: [UIButton]!
    
    @IBOutlet var secondFlagStackView: UIStackView!
    @IBOutlet var secondFlagButtons: [UIButton]!
    
    @IBOutlet var thirdFlagStackView: UIStackView!
    @IBOutlet var thirdFlagButtons: [UIButton]!
    
    @IBOutlet var forthFlagStackView: UIStackView!
    @IBOutlet var forthFlagButtons: [UIButton]!
    
    @IBOutlet var fifthFlagStackView: UIStackView!
    @IBOutlet var fifthFlagButtons: [UIButton]!
    
    @IBOutlet var sixthFlagStackView: UIStackView!
    @IBOutlet var sixthFlagButtons: [UIButton]!
    
    @IBOutlet var seventhFlagStackView: UIStackView!
    @IBOutlet var seventhFlagButtons: [UIButton]!
    
    @IBOutlet var eighthFlagStackView: UIStackView!
    @IBOutlet var eighthFlagButtons: [UIButton]!
    
    @IBOutlet var ninthFlagStackView: UIStackView!
    @IBOutlet var ninthFlagButtons: [UIButton]!
    
    @IBOutlet var tenthFlagStackView: UIStackView!
    @IBOutlet var tenthFlagButtons: [UIButton]!
    
    // MARK: - Properties
    
    private let questions = Question.getALLQuestions()
    private var answerChosen: [Answer] = []
    private var currentAnswers: [Answer] {
        questions[indexFlagButton].answers
    }
    private var indexFlagButton = 0
    
    // MARK: - Functions
    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard let resultVC = segue.destination as? ResultViewController else { return }
        resultVC.answerResults = answerChosen
    }
    
    //MARK: - IBAction
    
    @IBAction func flagButtonPressed(_ sender: UIButton) {
        let answer = currentAnswers[sender.tag]
        answerChosen.append(answer)
        nextQuestion()
    }
}
// MARK: - Private Functions

extension QuestionViewController {
    private func updateUI() {
      
        
        for stackView in [firstFlagStackView, secondFlagStackView, thirdFlagStackView, forthFlagStackView, fifthFlagStackView, sixthFlagStackView, seventhFlagStackView, eighthFlagStackView, ninthFlagStackView, tenthFlagStackView] {
            stackView?.isHidden = true
        }
        
        for button in [firstFlagButtons, secondFlagButtons, thirdFlagButtons, forthFlagButtons, fifthFlagButtons, sixthFlagButtons, seventhFlagButtons, eighthFlagButtons, ninthFlagButtons, tenthFlagButtons] {
            setupButtons(with: button ?? [])
        }
        let currentQuestion = questions[indexFlagButton]
        flagImageView.image = UIImage(named: currentQuestion.title)
        
        let totalProgress = Float(indexFlagButton + 1) / Float(questions.count)
        progressView.setProgress(totalProgress, animated: true)
        
        title = "Вопрос № \(indexFlagButton + 1) из \(questions.count)"
        showCurrentButtons()
    }
    
    private func setupButtons(with buttons: [UIButton]) {
        let answers = questions[indexFlagButton].answers
        for (answer, button) in zip(answers, buttons) {
            button.setTitle(answer.title, for: .normal)
        }
    }
    
    private func showCurrentButtons() {
        switch indexFlagButton {
        case 0:
            firstFlagStackView.isHidden = false
        case 1:
            firstFlagStackView.isHidden = true
            secondFlagStackView.isHidden = false
        case 2:
            secondFlagStackView.isHidden = true
            thirdFlagStackView.isHidden = false
        case 3:
            thirdFlagStackView.isHidden = true
            forthFlagStackView.isHidden = false
        case 4:
            forthFlagStackView.isHidden = true
            fifthFlagStackView.isHidden = false
        case 5:
            fifthFlagStackView.isHidden = true
            sixthFlagStackView.isHidden = false
        case 6:
            sixthFlagStackView.isHidden = true
            seventhFlagStackView.isHidden = false
        case 7:
            seventhFlagStackView.isHidden = true
            eighthFlagStackView.isHidden = false
        case 8:
            eighthFlagStackView.isHidden = true
            ninthFlagStackView.isHidden = false
        default:
            ninthFlagStackView.isHidden = true
            tenthFlagStackView.isHidden = false
        }
    }
    
    private func nextQuestion() {
        indexFlagButton += 1
        if indexFlagButton < questions.count {
            updateUI()
            
            return
            
        }
        performSegue(withIdentifier: "showResult", sender: nil)
    }
}

