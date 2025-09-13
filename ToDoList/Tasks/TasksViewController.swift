//
//  TasksViewController.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import UIKit

// Методы которые будет дергать презентер для отображения UI
protocol TasksDisplayLogic: AnyObject {
    func displayTasks(tasks: [String])
}

final class TasksViewController: UIViewController, TasksDisplayLogic {
    let contentView = TasksView()
    
    let presenter: TasksPresentationLogic
    
    init(presenter: TasksPresentationLogic) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func loadView() {
        view = contentView
    }
    
    override func viewDidLoad() {
        presenter.presentTasks()
    }
    
    func displayTasks(tasks: [String]) {
 
    }
    
    func buttonDidTap() {
        let task = "Task"
        presenter.navigateToDetails(task: task)
    }
}

