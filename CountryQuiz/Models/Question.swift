//
//  Question.swift
//  CountryQuiz
//
//  Created by Anton Akhmedzyanov on 05.04.2025.
//

import Foundation

struct Question {
    let title: String
    let answers: [Answer]
    
    static func getALLQuestions() -> [Question] {
        [
            Question(title: "Россия",
                     answers: [
                        Answer(title: "Россия", isCorrect: true),
                        Answer(title: "Словакия", isCorrect: false),
                        Answer(title: "Казахстан", isCorrect: false),
                        Answer(title: "Словения", isCorrect: false)
                     ]),
            Question(title: "Германия",
                     answers: [
                        Answer(title: "Португалия", isCorrect: false),
                        Answer(title: "Германия", isCorrect: true),
                        Answer(title: "Венгрия", isCorrect: false),
                        Answer(title: "Китай", isCorrect: false)
                     ]),
            Question(title: "Италия",
                     answers: [
                        Answer(title: "Норвегия", isCorrect: false),
                        Answer(title: "Франция", isCorrect: false),
                        Answer(title: "Голладия", isCorrect: false),
                        Answer(title: "Италия", isCorrect: true)
                     ]),
            Question(title: "Грузия",
                     answers: [
                        Answer(title: "Англия", isCorrect: false),
                        Answer(title: "Грузия", isCorrect: true),
                        Answer(title: "Армения", isCorrect: false),
                        Answer(title: "Алжир", isCorrect: false)
                     ]),
            Question(title: "Финляндия",
                     answers: [
                        Answer(title: "Швеция", isCorrect: false),
                        Answer(title: "Шотландия", isCorrect: false),
                        Answer(title: "Норвегия", isCorrect: false),
                        Answer(title: "Финляндия", isCorrect: true)
                     ]),
            Question(title: "Мексика",
                     answers: [
                        Answer(title: "Венесуэла", isCorrect: false),
                        Answer(title: "Италия", isCorrect: false),
                        Answer(title: "Чили", isCorrect: false),
                        Answer(title: "Мексика", isCorrect: true)
                     ]),
            Question(title: "Кот д'ивуар",
                     answers: [
                        Answer(title: "Кот д'ивуар", isCorrect: true),
                        Answer(title: "Исландия", isCorrect: false),
                        Answer(title: "Ирландия", isCorrect: false),
                        Answer(title: "Конго", isCorrect: false)
                     ]),
            Question(title: "Индия",
                     answers: [
                        Answer(title: "Пакистан", isCorrect: false),
                        Answer(title: "Бангладешь", isCorrect: false),
                        Answer(title: "Индия", isCorrect: true),
                        Answer(title: "Израиль", isCorrect: false)
                     ]),
            Question(title: "Танзания",
                     answers: [
                        Answer(title: "Танзания", isCorrect: true),
                        Answer(title: "Руанда", isCorrect: false),
                        Answer(title: "Тринидад и Тобаго", isCorrect: false),
                        Answer(title: "Судан", isCorrect: false)
                     ]),
            Question(title: "Аргентина",
                     answers: [
                        Answer(title: "Колумбия", isCorrect: false),
                        Answer(title: "Нигерия", isCorrect: false),
                        Answer(title: "Чили", isCorrect: false),
                        Answer(title: "Аргентина", isCorrect: true)
                     ])
        ]
    }
}
struct Answer {
    let title: String
    let isCorrect: Bool
}
