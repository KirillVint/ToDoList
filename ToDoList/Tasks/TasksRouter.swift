//
//  TasksRouter.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 13.09.2025.
//

import UIKit

protocol TasksRoutingLogic: AnyObject {
    func routeToTaskDetails(task: String)
}

final class TasksRouter: TasksRoutingLogic {
    weak var viewController: UIViewController?
    
    func routeToTaskDetails(task: String) {

    }
}
