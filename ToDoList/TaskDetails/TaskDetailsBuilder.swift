//
//  TaskDetailsBuilder.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//

import UIKit

struct TaskDetailsData {
    let id: UUID?
    let title: String
    let note: String
    let date: Date
    let isCompleted: Bool
}

protocol TaskDetailsBuilding {
    func buildModule(prefill: TaskDetailsData?, coreDataManager: CoreDataManager) -> UIViewController
}

struct TaskDetailsBuilder: TaskDetailsBuilding {
    func buildModule(prefill: TaskDetailsData?, coreDataManager: CoreDataManager = .shared) -> UIViewController {
        let interactor = TaskDetailsInteractor(coreDataManager: coreDataManager)
        let router = TaskDetailsRouter()
        let presenter = TaskDetailPresenter(interactor: interactor, router: router)
        
        let viewController = TaskDetailsViewController(presenter: presenter, prefill: prefill)
        
        router.viewController = viewController
        presenter.viewController = viewController
        
        return viewController
    }
}
