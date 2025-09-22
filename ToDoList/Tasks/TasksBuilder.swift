//
//  TasksBuilder.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

final class TasksBuilder {
    func buildModule() -> TasksViewController {
        let interactor = TasksInteractor()
        let router = TasksRouter()
        let presenter = TasksPresenter(interactor: interactor, router: router)
        
        let viewController = TasksViewController(presenter: presenter)
        
        presenter.viewController = viewController
        router.viewController = viewController
        
        return viewController
    }
}
