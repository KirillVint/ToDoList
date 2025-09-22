//
//  TaskDetailsBuilder.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//

import UIKit

final class TaskDetailsBuilder {
    func buildModule() -> UIViewController {
        let interactor = TaskDetailsInteractor()
        let router = TaskDetailsRouter()
        let presenter = TaskDetailPresenter(interactor: interactor, router: router)
        
        let viewController = TaskDetailsViewController(presenter: presenter)
        
        router.viewController = viewController
        presenter.viewController = viewController
        
        return viewController
    }
}
