//
//  TasksRouter.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import UIKit

protocol TasksRoutingLogic: AnyObject {
    func routeToTaskDetails()
}

final class TasksRouter: TasksRoutingLogic {
    weak var viewController: UIViewController?
    
    func routeToTaskDetails() {
        let taskDetailsBuilder = TaskDetailsBuilder()
        let taskDetailsViewController = taskDetailsBuilder.buildModule()
        viewController?.navigationController?.pushViewController(taskDetailsViewController, animated: true)
    }
}
