//
//  TasksBuilder.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import UIKit

protocol TasksBuilding {
    func buildModule(coreDataManager: CoreDataManaging, 
                    networkManager: NetworkManaging, 
                    userDefaults: UserDefaults) -> UIViewController
}

struct TasksBuilder: TasksBuilding {
    func buildModule(coreDataManager: CoreDataManaging = CoreDataManager.shared,
                    networkManager: NetworkManaging = NetworkManager.shared,
                    userDefaults: UserDefaults = .standard) -> UIViewController {
        let interactor = TasksInteractor(coreDataManager: coreDataManager,
                                         networkManager: networkManager,
                                         userDefaults: userDefaults)
        let router = TasksRouter()
        let presenter = TasksPresenter(interactor: interactor, router: router)
        
        let viewController = TasksViewController(presenter: presenter)
        
        presenter.viewController = viewController
        router.viewController = viewController
        
        return viewController
    }
}
