//
//  Movie.swift
//  CountryQuiz
//
//  Created by Anton Akhmedzyanov on 12.04.2025.
//

import Foundation

struct Movie {
    let title: String
    let answers: [MovieAnswer]
    
    static func getALLMoview() -> [Movie] {
        [
            Movie (title: "Дом гучи",
                   answers: [MovieAnswer(text: "Храброе Сердце", isCorrect: false),
                             MovieAnswer(text: "Дом Гучи", isCorrect: true),
                             MovieAnswer(text: "Начало", isCorrect: false),
                             MovieAnswer(text: "Молчание ягнет", isCorrect: false)
                            ]),
            Movie(title: "Остров проклятых",
                   answers: [MovieAnswer(text: "Остров проклятых", isCorrect: true),
                             MovieAnswer(text: "Судьба человека", isCorrect: false),
                             MovieAnswer(text: "Престиж", isCorrect: false),
                             MovieAnswer(text: "Назад в будущее", isCorrect: false)
                                                      ]),
            Movie(title: "Изгой",
                  answers: [MovieAnswer(text: "Большой", isCorrect: false),
                            MovieAnswer(text: "Отступники", isCorrect: false),
                            MovieAnswer(text: "Час пик", isCorrect: false),
                            MovieAnswer(text: "Изгой", isCorrect: true)
                           ]),
            Movie(title: "Игра",
                  answers: [MovieAnswer(text: "Большой куш", isCorrect: false),
                            MovieAnswer(text: "Семь", isCorrect: false),
                            MovieAnswer(text: "Игра", isCorrect: true),
                            MovieAnswer(text: "Пианист", isCorrect: false)
                           ]),
            Movie(title: "В погоне за счастьем",
                  answers: [MovieAnswer(text: "Люди в черном", isCorrect: false),
                            MovieAnswer(text: "В погоне за счастьем", isCorrect: true),
                            MovieAnswer(text: "Зодиак", isCorrect: false),
                            MovieAnswer(text: "Крестный отец", isCorrect: false)
                           ]),
            Movie(title: "Леон",
                  answers: [MovieAnswer(text: "Леон", isCorrect: true),
                            MovieAnswer(text: "Богровые реки", isCorrect: false),
                            MovieAnswer(text: "Мстители", isCorrect: false),
                            MovieAnswer(text: "Адвокат дьявола", isCorrect: false)
                           ]),
            Movie(title: "Области тьмы",
                  answers: [MovieAnswer(text: "Остров", isCorrect: false),
                            MovieAnswer(text: "Семь жизней", isCorrect: false),
                            MovieAnswer(text: "Зеленая миля", isCorrect: false),
                            MovieAnswer(text: "Области тьмы", isCorrect: true)
                           ]),
            Movie(title: "Список Шиндлера",
                  answers: [MovieAnswer(text: "Список Шиндлера", isCorrect: true),
                            MovieAnswer(text: "Мальчик в полосатой пижаме", isCorrect: false),
                            MovieAnswer(text: "Офицеры", isCorrect: false),
                            MovieAnswer(text: "Поймай меня, если сможешь", isCorrect: false)
                           ]),
            Movie(title: "Побег из Шоушенка",
                  answers: [MovieAnswer(text: "1+1", isCorrect: false),
                            MovieAnswer(text: "Побег из Шоушенка", isCorrect: true),
                            MovieAnswer(text: "Бойцовский клуб", isCorrect: false),
                            MovieAnswer(text: "Достучаться до небес", isCorrect: false),
                           ]),
            Movie(title: "Законопослушный гражданин",
                  answers: [MovieAnswer(text: "Знакомьтесь, Джо Блэк", isCorrect: false),
                            MovieAnswer(text: "Офицер", isCorrect: false),
                            MovieAnswer(text: "Престиж", isCorrect: false),
                            MovieAnswer(text: "Законопослушный гражданин", isCorrect: true)
                           ])
        ]
    }
}

struct MovieAnswer {
    let text: String
    let isCorrect: Bool
}
