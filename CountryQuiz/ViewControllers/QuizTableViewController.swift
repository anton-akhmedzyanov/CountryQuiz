//
//  QuizTableViewController.swift
//  CountryQuiz
//
//  Created by Anton Akhmedzyanov on 05.04.2025.
//

import UIKit

final class QuizTableViewController: UITableViewController {
    
    private let quizesList = Quiz.getAllGames()
    
    // MARK: - Table view data source
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        quizesList.count
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        80
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "quizName", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = quizesList[indexPath.row].name.uppercased()
        content.secondaryText = quizesList[indexPath.row].description
        content.image = UIImage(named: quizesList[indexPath.row].name)
        
        cell.contentConfiguration = content
        return cell
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        <#code#>
    }
    
    @IBAction func unwindSegue(_ segue : UIStoryboardSegue) {
        
    }
}

