//
//  TasksPresenter.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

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
        interactor.fetchTasks { [weak self] tasks in
            guard let self else { return } 
            self.viewController?.displayTasks(tasks: tasks)
        }
    }
    
    func navigateToDetails(task: String) {
        router.routeToTaskDetails(task: task)
    }
}
