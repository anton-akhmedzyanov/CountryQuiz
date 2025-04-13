//
//  CinemaViewController.swift
//  CountryQuiz
//
//  Created by Anton Akhmedzyanov on 12.04.2025.
//

import UIKit

final class CinemaViewController: UIViewController {
    
    //MARK: - IBOutlets
    
    @IBOutlet var movieImage: UIImageView!
    
    @IBOutlet var firstStackView: UIStackView!
    @IBOutlet var firstButtons: [UIButton]!
    
    @IBOutlet var secondStackView: UIStackView!
    @IBOutlet var secondButtons: [UIButton]!
    
    @IBOutlet var thirdStackView: UIStackView!
    @IBOutlet var thirdButtons: [UIButton]!
    
    @IBOutlet var forthStackView: UIStackView!
    @IBOutlet var forthButtons: [UIButton]!
    
    @IBOutlet var fifthStackView: UIStackView!
    @IBOutlet var fifthButtons: [UIButton]!
    
    @IBOutlet var sixthStackView: UIStackView!
    @IBOutlet var sixthButtons: [UIButton]!
    
    @IBOutlet var seventhStackView: UIStackView!
    @IBOutlet var seventhButtons: [UIButton]!
    
    @IBOutlet var eighthStackView: UIStackView!
    @IBOutlet var eighthButtons: [UIButton]!
    
    @IBOutlet var ninthStackView: UIStackView!
    @IBOutlet var ninthButtons: [UIButton]!
    
    @IBOutlet var tenthStackView: UIStackView!
    @IBOutlet var tenthButtons: [UIButton]!
    
    // MARK: - Properties
    
    private let films = Movie.getALLMoview()
    private var selectedFilms: [MovieAnswer] = []
    private var indexNumberButton = 0
    private var currentFilmsAnswers: [MovieAnswer] {
        films[indexNumberButton].answers
    }
    
    // MARK: - Override funcs
    
    override func viewDidLoad() {
        super.viewDidLoad()
        update()
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard let resultCinemaVC = segue.destination as? ResultCinemaViewController else { return }
        resultCinemaVC.correctAnswers = selectedFilms
    }
    
    // MARK: - Private funcs
    
    private func update() {
        title = "Вопрос № \(indexNumberButton + 1) из \(films.count)."
        
        hideAllStackView()
        showCurrentStackView()
        
        for buttons in [firstButtons, secondButtons, thirdButtons, forthButtons,
                        fifthButtons, sixthButtons, seventhButtons, eighthButtons,
                        ninthButtons, tenthButtons] {
            showCurrentButtons(buttons ?? [])
            buttons?.forEach { button in
                button.layer.cornerRadius = 10
            }
        }
        movieImage.image = UIImage(named: films[indexNumberButton].title)
    }
    
    
    private func showCurrentButtons(_ buttons: [UIButton]) {
        for(filmName, buttonName) in zip(currentFilmsAnswers, buttons) {
            buttonName.setTitle(filmName.text, for: .normal)
        }
    }
    
    private func hideAllStackView() {
        for stackView in [
            firstStackView, secondStackView, thirdStackView,
            forthStackView, fifthStackView, sixthStackView,
            seventhStackView, eighthStackView, ninthStackView,
            tenthStackView
        ] {
            stackView?.isHidden = true
        }
    }
    
    private func showCurrentStackView() {
        switch indexNumberButton {
        case 0:
            firstStackView.isHidden = false
        case 1:
            firstStackView.isHidden = true
            secondStackView.isHidden = false
        case 2:
            secondStackView.isHidden = true
            thirdStackView.isHidden = false
        case 3:
            thirdStackView.isHidden = true
            forthStackView.isHidden = false
        case 4:
            forthStackView.isHidden = true
            fifthStackView.isHidden = false
        case 5:
            fifthStackView.isHidden = true
            sixthStackView.isHidden = false
        case 6:
            sixthStackView.isHidden = true
            seventhStackView.isHidden = false
        case 7:
            seventhStackView.isHidden = true
            eighthStackView.isHidden = false
        case 8:
            eighthStackView.isHidden = true
            ninthStackView.isHidden = false
        default:
            ninthStackView.isHidden = true
            tenthStackView.isHidden = false
        }
    }
    
    private func nextQuestion() {
        indexNumberButton += 1
        if indexNumberButton < films.count {
            update()
        } else {
            performSegue(withIdentifier: "resultSegue", sender: nil)
        }
    }
    
    // MARK: - IBActions
    
    @IBAction func pressedButton(_ sender: UIButton) {
        let answer = currentFilmsAnswers[sender.tag]
        if answer.isCorrect {
            selectedFilms.append(answer)
        }
        nextQuestion()
    }
}
