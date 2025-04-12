//
//  Model.swift
//  CountryQuiz
//
//  Created by Anton Akhmedzyanov on 05.04.2025.
//

import Foundation

struct Quiz {
    let name: String
    let description: String
}

extension Quiz {
    static func getAllGames() -> [Quiz] {
        [Quiz(name: "Страны и Флаги", description: "Угадай,какой стране соответсвует флаг."),
         Quiz(name: "Достопримечательности", description: "Отгадай, в каком городе находится достопримечательность."),
         Quiz(name: "Столицы стран", description: "Проверь себя на знания столиц стран мира."),
         Quiz(name: "Кино", description: "Отгадай название фильма по кадрам."),
         Quiz(name: "Актеры", description: "Отгадай актера.")
        ]
    }
}
