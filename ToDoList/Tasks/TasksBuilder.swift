//
//  TasksBuilder.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

final class TasksBuilder {
    func buildModule() -> TasksViewController {
        let networkManager = NetworkManager()
        let interaction = TasksInteractor(networkManager: networkManager)
        let router = TasksRouter()
        let presenter = TasksPresenter(interactor: interaction, router: router)
        
        let viewController = TasksViewController(presenter: presenter)
        
        presenter.viewController = viewController
        
        return viewController
    }
}
