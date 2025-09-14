//
//  TasksPresenter.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import Foundation
import UIKit

protocol TasksPresentationLogic: AnyObject {
    func presentTasks()
    func navigateToDetails(task: String)
}

final class TasksPresenter: TasksPresentationLogic {
    weak var viewController: TasksDisplayLogic?
    
    private let interactor: TasksBusinessLogic
    private let router: TasksRoutingLogic
    
    init(
        interactor: TasksBusinessLogic,
        router: TasksRoutingLogic
    ) {
        self.interactor = interactor
        self.router = router
    }
    
    func presentTasks() {
        interactor.fetchTasks { [weak self] todos in
            guard let self else { return }
            
            let viewModels = todos.map { todo in
                let textAttributes: [NSAttributedString.Key: Any] = todo.completed ? [
                    .strikethroughStyle: NSUnderlineStyle.single.rawValue,
                    .strikethroughColor: UIColor.gray
                ] : [:]
                
                return TodoViewModel(titleLabel: todo.todo,
                                     isCompleted: todo.completed,
                                     titleTextAttributes: textAttributes,
                                     titleTextColor: todo.completed ? .gray : .white,
                                     checkButtonColor: todo.completed ? .systemYellow : .systemGray,
                                     noteTextLabel: "",
                                     dateLabel: ""
                )
            }
            self.viewController?.displayTasks(viewModels: viewModels)
        }
    }
    
    func navigateToDetails(task: String) {
        router.routeToTaskDetails(task: task)
    }
}
